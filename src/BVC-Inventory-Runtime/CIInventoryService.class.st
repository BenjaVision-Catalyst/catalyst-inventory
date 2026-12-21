Class {
	#name : 'CIInventoryService',
	#superclass : 'CRWorkerService',
	#instVars : [
		'readStore',
		'savedSetsLock',
		'storageLeases',
		'storageTickets'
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

{ #category : 'resources' }
CIInventoryService >> editStack: stack expected: expected quantity: amount destinations: destinations forVerifiedUser: owner [
	"Only commit a complete, checked plan. Empty destinations requests a split."

	^ savedSetsLock
		critical: [ | rows source next changes moved remaining |
			rows := readStore allRowsForOwner: owner.
			source := rows
					detect: [ :row | row itemIdentifier = stack ]
					ifNone: [ ^ nil ].
			((source isKindOf: CIInventoryResourceStackSummary)
				and: [ source count = expected
						and: [ source stackLimit > 1 and: [ amount between: 1 and: expected ] ] ])
				ifFalse: [ ^ nil ].
			next := rows asOrderedCollection.
			changes := OrderedCollection new.
			moved := 0.
			destinations isEmpty
				ifTrue: [ | newId |
					(amount >= expected or: [ amount > source stackLimit ]) ifTrue: [ ^ nil ].
					newId := UUID new asString.
					next
						add: (source class
								stack: newId
								definition: source definitionIdentifier
								name: source displayName
								count: amount)
						after: source.
					changes
						add: {newId.
								0.
								amount}.
					moved := amount ]
				ifFalse: [ | seen |
					seen := Set with: stack.
					destinations
						do: [ :entry |
							| target units |
							(seen includes: entry first) ifTrue: [ ^ nil ].
							seen add: entry first.
							target := rows
									detect: [ :row | row itemIdentifier = entry first ]
									ifNone: [ ^ nil ].
							(target class = source class
								and: [ target definitionIdentifier = source definitionIdentifier
										and: [ target count = entry second and: [ target count > 0 ] ] ])
								ifFalse: [ ^ nil ].
							units := amount - moved min: source stackLimit - target count.
							units > 0 ifFalse: [ ^ nil ].
							next
								at: (next indexOf: target)
								put: (target copy initializeCount: target count + units).
							changes
								add: {target itemIdentifier.
										target count.
										units}.
							moved := moved + units ] ].
			remaining := expected - moved.
			(remaining = 0
				and: [ (source isKindOf: CIInventoryBuildingStackSummary) not ])
				ifTrue: [ next remove: source ]
				ifFalse: [ next at: (next indexOf: source) put: (source copy initializeCount: remaining) ].
			readStore replaceRows: next asArray forOwner: owner.
			(STONJSON toString: changes asArray) utf8Encoded ]
]

{ #category : 'private' }
CIInventoryService >> encodeProfileReply: graph [
	^ CIInventoryProfileGraph encodeReply: graph
]

{ #category : 'projection' }
CIInventoryService >> encodedPageOf: rows kind: kind after: cursor orderedBy: ordering identifiedBy: id graph: graphClass [
	| remaining page next |
	remaining := (rows select: [ :row | (ordering value: row) > cursor ])
			sorted: [ :left :right | (ordering value: left) < (ordering value: right) ].
	page := remaining first: (remaining size min: 24).
	next := page size < remaining size ifTrue: [ ordering value: page last ].
	^ graphClass
			encodeReply: (graphClass
					pageFor: page
					kind: kind
					keyedBy: id
					details: false
					next: next)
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
				encodeProfileReply: (self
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
	storageLeases := Dictionary new.
	storageTickets := Dictionary new.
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

{ #category : 'storage' }
CIInventoryService >> storageReply: operation fields: fields forVerifiedUser: owner [
	"Only the authenticated host can read or replace its own world. A guest can issue a short-lived single-use ticket for that host."

	^ savedSetsLock
		critical: [ | device key token record now revision |
			(readStore isKindOf: CIInventorySnapshotStore)
				ifFalse: [ ^ {#[].
						503} ].
			storageTickets ifNil: [ storageTickets := Dictionary new ].
			storageLeases ifNil: [ storageLeases := Dictionary new ].
			now := DateAndTime now asSeconds.
			storageTickets keys copy
				do: [ :k | (storageTickets at: k) third <= now ifTrue: [ storageTickets removeKey: k ] ].
			device := fields first.
			key := {owner.
					device}.
			operation = 120
				ifTrue: [ storageTickets size >= 512
						ifTrue: [ ^ {#[].
								429} ].
					token := UUID new asString.
					storageTickets
						at: token
						put: {owner.
								device.
								now + 60}.
					^ {token utf8Encoded.
						0} ].
			operation = 121
				ifTrue: [ record := storageTickets
							at: device
							ifAbsent: [ ^ {#[].
									403} ].
					record second = owner
						ifFalse: [ ^ {#[].
								403} ].
					storageTickets removeKey: device.
					^ {record first utf8Encoded.
						0} ].
			operation = 118
				ifTrue: [ record := readStore storageFor: device ownedBy: owner.
					token := UUID new asString.
					storageLeases at: key put: token.
					^ {(STONJSON
							toString: {record first.
									record second.
									token}) utf8Encoded.
						0} ].
			(storageLeases at: key ifAbsent: [ nil ]) = fields second
				ifFalse: [ ^ {#[].
						409} ].
			revision := readStore
					saveStorage: fields fifth
					for: device
					ownedBy: owner
					expected: fields third
					request: fields fourth.
			revision
				ifNil: [ ^ {#[].
						409} ].
			{revision printString utf8Encoded.
				0} ]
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
