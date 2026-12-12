Class {
	#name : 'CIInventoryService',
	#superclass : 'CRWorkerService',
	#instVars : [
		'readStore',
		'savedSetsLock'
	],
	#category : 'BVC-Inventory-Runtime',
	#package : 'BVC-Inventory-Runtime'
}

{ #category : 'configuration' }
CIInventoryService class >> configurationClass [
	^ CIInventoryConfiguration
]

{ #category : 'private' }
CIInventoryService >> applySavedSet: savedSet forOwner: identity outfit: isOutfit sets: ownerSets [
	| rows reply |
	rows := readStore
			rowsAfterEquipping: (savedSet at: 'slots')
			forOwner: identity
			outfit: isOutfit.
	reply := self
			encodeProfileReply: (self
					profileGraphFor: identity
					rows: rows
					savedSets: ownerSets).
	reply ifNotNil: [ readStore replaceRows: rows forOwner: identity ].
	^ reply
]

{ #category : '*BVC-Gear-Inventory' }
CIInventoryService >> beginGearEncounterForVerifiedUser: identity catalogServer: aCatalogServer slots: someSlots loadout: someAssignments confirmedAt: aTime [
	^ CGInventoryEncounter
		gearSet: (aCatalogServer beginEncounterWithSlots: someSlots)
		inventory: readStore
		forOwner: identity
		at: aTime
		loadout: someAssignments
]

{ #category : 'writing' }
CIInventoryService >> createSavedSetFor: identity outfit: isOutfit [
	^ savedSetsLock
		critical: [ self newSavedSetReplyFor: identity outfit: isOutfit ]
]

{ #category : 'writing' }
CIInventoryService >> deleteSavedSet: setIdentifier forVerifiedUser: identity [
	^ self
		withSavedSet: setIdentifier
		forVerifiedUser: identity
		do: [ :entry :section :sets |
			self
				replaceSavedSets: ((sets at: section) reject: [ :each | each == entry ])
				in: section
				of: sets
				forOwner: identity ]
]

{ #category : 'projection' }
CIInventoryService >> encodeOpeningProfileReply: graph [
	^ self encodeProfileReply: graph
]

{ #category : 'private' }
CIInventoryService >> encodeProfileReply: graph [
	^ CIInventoryProfileGraph encodeReply: graph
]

{ #category : 'projection' }
CIInventoryService >> encodedPageOf: rows kind: kind after: cursor orderedBy: ordering identifiedBy: id graph: graphClass [
	| remaining size reply page next |
	remaining := (rows select: [ :row | (ordering value: row) > cursor ])
			sorted: [ :left :right | (ordering value: left) < (ordering value: right) ].
	size := remaining size min: 24.
	[ page := remaining first: size.
	next := (size < remaining size and: [ size > 0 ])
			ifTrue: [ ordering value: page last ].
	reply := graphClass
			encodeReply: (graphClass
					pageFor: page
					kind: kind
					keyedBy: id
					details: false
					next: next)
			maximumGraphBytes: 131072
			maximumReplyBytes: 4080.
	reply notNil or: [ size <= 1 ] ] whileFalse: [ size := size // 2 max: 1 ].
	^ reply
]

{ #category : 'writing' }
CIInventoryService >> equipSavedSet: setIdentifier forVerifiedUser: identity [
	^ self
		withSavedSet: setIdentifier
		forVerifiedUser: identity
		do: [ :entry :section :sets |
			self
				applySavedSet: entry
				forOwner: identity
				outfit: section = 'apparel'
				sets: sets ]
]

{ #category : 'reading' }
CIInventoryService >> itemDetailsFor: itemId forVerifiedUser: identity [
	^ nil
]

{ #category : 'writing' }
CIInventoryService >> modStorageAllowance: allowance forVerifiedUser: identity [
	^ savedSetsLock
		critical: [ readStore modStorageAllowance: allowance forOwner: identity ]
]

{ #category : 'private' }
CIInventoryService >> newSavedSetReplyFor: identity outfit: isOutfit [
	| section ownerSets entries name prefix number entry reply |
	section := isOutfit ifTrue: [ 'apparel' ] ifFalse: [ 'gear' ].
	ownerSets := (readStore savedSetsForOwner: identity) copy.
	entries := ownerSets at: section ifAbsent: [ #() ].
	entries size >= 32 ifTrue: [ ^ nil ].
	prefix := isOutfit ifTrue: [ 'Outfit ' ] ifFalse: [ 'Gear Set ' ].
	number := 1.
	[ name := prefix , number asString.
	entries anySatisfy: [ :existing | (existing at: 'displayName') sameAs: name ] ]
		whileTrue: [ number := number + 1 ].
	entry := Dictionary new
			at: 'itemIdentifier' put: UUID new asString;
			at: 'displayName' put: name;
			at: 'slots'
				put: (readStore equippedSlotsForOwner: identity outfit: isOutfit);
			yourself.
	ownerSets at: section put: (entries copyWith: entry).
	reply := self
			encodeProfileReply: (self
					profileGraphFor: identity
					rows: (readStore allRowsForOwner: identity)
					savedSets: ownerSets).
	reply ifNotNil: [ readStore replaceSavedSets: ownerSets forOwner: identity ].
	^ reply
]

{ #category : 'projection' }
CIInventoryService >> openingGraphFor: identity rows: rows savedSets: sets [
	^ self
		profileGraphFor: identity
		rows: (rows reject: [ :row | row isKindOf: CIInventoryResourceStackSummary ])
		savedSets: sets
]

{ #category : 'reading' }
CIInventoryService >> openingReplyForVerifiedUser: identity [
	^ savedSetsLock
		critical: [ self
				encodeOpeningProfileReply: (self
						openingGraphFor: identity
						rows: (readStore allRowsForOwner: identity)
						savedSets: (readStore savedSetsForOwner: identity)) ]
]

{ #category : 'writing' }
CIInventoryService >> overwriteSavedSet: setIdentifier forVerifiedUser: identity [
	^ self
		withSavedSet: setIdentifier
		forVerifiedUser: identity
		do: [ :entry :section :sets |
			| entries |
			entries := (sets at: section) copy.
			entries
				at: (entries indexOf: entry)
				put: (entry copy
						at: 'slots'
							put: (readStore equippedSlotsForOwner: identity outfit: section = 'apparel');
						yourself).
			self
				replaceSavedSets: entries
				in: section
				of: sets
				forOwner: identity ]
]

{ #category : 'reading' }
CIInventoryService >> pageFor: scope after: cursor forVerifiedUser: identity [
	| rows key order id |
	scope = 'resources' ifFalse: [ ^ nil ].
	rows := savedSetsLock
			critical: [ (readStore allRowsForOwner: identity)
					select: [ :row | (row isKindOf: CIInventoryResourceStackSummary) and: [ row count > 0 ] ] ].
	order := CIInventoryProfileGraph resourceGroups collect: #first.
	key := [ :row |
		| index |
		index := order indexOf: (CIInventoryProfileGraph resourceGroupFor: row).
		(Character
			value: 65 + (index = 0 ifTrue: [ order size + 1 ] ifFalse: [ index ]))
			asString , ':' , row itemIdentifier ].
	id := [ :row |
		identity , ':inventory:resources:'
			, (CIInventoryProfileGraph resourceGroupFor: row) , ':' , row itemIdentifier ].
	^ self
		encodedPageOf: rows
		kind: 'resourceStack'
		after: cursor
		orderedBy: key
		identifiedBy: id
		graph: CIInventoryProfileGraph
]

{ #category : 'private' }
CIInventoryService >> profileGraphFor: identity rows: rows savedSets: sets [
	^ CIInventoryProfileGraph
		forVerifiedUser: identity
		rows: rows
		savedSets: sets
		modStorageAllowance: (readStore modStorageAllowanceForOwner: identity)
]

{ #category : 'accessing' }
CIInventoryService >> profileGraphForVerifiedUser: identity [
	^ savedSetsLock
		critical: [ self
				profileGraphFor: identity
				rows: (readStore allRowsForOwner: identity)
				savedSets: (readStore savedSetsForOwner: identity) ]
]

{ #category : 'writing' }
CIInventoryService >> renameSavedSet: setIdentifier to: proposedName forVerifiedUser: identity [
	| name units |
	name := proposedName trimBoth.
	units := name size + (name count: [ :character | character codePoint > 65535 ]).
	((units between: 1 and: 48)
		and: [ name noneSatisfy: [ :character | #(0 10 13) includes: character codePoint ] ])
		ifFalse: [ ^ nil ].
	^ self
		withSavedSet: setIdentifier
		forVerifiedUser: identity
		do: [ :entry :section :sets |
			| entries |
			entries := sets at: section.
			(entries
				anySatisfy: [ :each | each ~~ entry and: [ (each at: 'displayName') sameAs: name ] ])
				ifTrue: [ ^ nil ].
			entries := entries copy.
			entries
				at: (entries indexOf: entry)
				put: (entry copy
						at: 'displayName' put: name;
						yourself).
			self
				replaceSavedSets: entries
				in: section
				of: sets
				forOwner: identity ]
]

{ #category : 'reading' }
CIInventoryService >> replaceReadRows: rows forOwner: identity [
	savedSetsLock critical: [ readStore replaceRows: rows forOwner: identity ]
]

{ #category : 'private' }
CIInventoryService >> replaceSavedSets: entries in: section of: sets forOwner: identity [
	| updated reply |
	updated := sets copy
			at: section put: entries;
			yourself.
	reply := self
			encodeProfileReply: (self
					profileGraphFor: identity
					rows: (readStore allRowsForOwner: identity)
					savedSets: updated).
	reply ifNotNil: [ readStore replaceSavedSets: updated forOwner: identity ].
	^ reply
]

{ #category : 'reading' }
CIInventoryService >> rowsForVerifiedUser: anIdentifier offset: anOffset limit: aLimit [
	^ savedSetsLock
		critical: [ readStore
				rowsForOwner: anIdentifier
				offset: anOffset
				limit: aLimit ]
]

{ #category : 'writing' }
CIInventoryService >> spendBuildingStack: stack expectedCount: expected forPlacement: placement forVerifiedUser: identity [
	^ savedSetsLock
		critical: [ | rows item updated |
			rows := readStore allRowsForOwner: identity.
			item := rows detect: [ :row | row itemIdentifier = stack ] ifNone: [ ^ nil ].
			(item isKindOf: CIInventoryBuildingStackSummary) ifFalse: [ ^ nil ].
			item lastPlacementIdentifier = placement ifTrue: [ ^ item count ].
			(item count = expected and: [ item count > 0 ]) ifFalse: [ ^ nil ].
			updated := item spendForPlacement: placement.
			readStore
				replaceRows: (rows collect: [ :row | row == item ifTrue: [ updated ] ifFalse: [ row ] ])
				forOwner: identity.
			updated count ]
]

{ #category : 'lifecycle' }
CIInventoryService >> start [
	| snapshotPath |
	snapshotPath := self configuration
			ifNotNil: [ :settings | settings inventorySnapshotPath ].
	readStore := snapshotPath
			ifNil: [ CIInventoryReadStore new ]
			ifNotNil: [ CIInventorySnapshotStore at: snapshotPath ].
	savedSetsLock := Semaphore forMutualExclusion.
	super start
]

{ #category : 'private' }
CIInventoryService >> starterBuildingStacks [
	^ {CIInventoryBuildingStackSummary
			stack: 'architect-starter-sandstone'
			definition: 'SandstoneBlock'
			name: 'Sandstone Block'
			count: 1000.
		CIInventoryBuildingStackSummary
			stack: 'architect-starter-granite'
			definition: 'GraniteBlock'
			name: 'Granite Block'
			count: 100}
]

{ #category : 'reading' }
CIInventoryService >> starterBuildingStockForVerifiedUser: identity [
	^ savedSetsLock
		critical: [ | rows starters added |
			rows := readStore allRowsForOwner: identity.
			starters := self starterBuildingStacks.
			added := starters
					reject: [ :starter | rows anySatisfy: [ :row | row itemIdentifier = starter itemIdentifier ] ].
			added isEmpty
				ifFalse: [ rows := rows , added.
					readStore replaceRows: rows forOwner: identity ].
			(STONJSON
				toString: ((rows select: [ :row | row isKindOf: CIInventoryBuildingStackSummary ])
						collect: [ :row |
							{row itemIdentifier.
								row definitionIdentifier.
								row displayName.
								row count} ])) utf8Encoded ]
]

{ #category : 'lifecycle' }
CIInventoryService >> stop [
	savedSetsLock := nil.
	readStore := nil.
	super stop
]

{ #category : 'private' }
CIInventoryService >> withSavedSet: setIdentifier forVerifiedUser: identity do: action [
	^ savedSetsLock
		critical: [ | sets |
			sets := readStore savedSetsForOwner: identity.
			#('gear' 'apparel')
				do: [ :section |
					| entry |
					entry := (sets at: section ifAbsent: [ #() ])
							detect: [ :each | (each at: 'itemIdentifier') = setIdentifier ]
							ifNone: [ nil ].
					entry
						ifNotNil: [ ^ action
								value: entry
								value: section
								value: sets ] ].
			nil ]
]
