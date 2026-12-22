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

{ #category : 'storage' }
CIInventoryService >> chestReply: fields forVerifiedUser: owner [
	"Both the connected player and the current authoritative host must approve a move. Never accept a client-supplied item object."
	^ savedSetsLock critical: [
		| now token checkpoint root placement key player request rights rows bad |
		bad := {#[]. 400}.
		(readStore isKindOf: CIInventorySnapshotStore) ifFalse: [ ^ {#[]. 503} ].
		(fields isArray and: [fields size = 2 and: [fields first = 'machineDefinition']]) ifTrue: [
			| machine |
			machine := CIManufacturingCatalog machineNamed: fields second.
			machine ifNil: [ ^ bad ].
			^ {(STONJSON toString: machine) utf8Encoded. 0} ].
		fields = #('recipeProgress') ifTrue: [
			^ {(STONJSON toString: (readStore recipeProgressFor: owner)) utf8Encoded. 0} ].
		(fields isArray and: [ fields size = 6 or: [ fields size = 4 ] ]) ifFalse: [ ^ bad ].
		now := DateAndTime now asSeconds.
		storageTickets keys copy do: [ :k | (storageTickets at: k) third <= now ifTrue: [ storageTickets removeKey: k ] ].
		(#('intent' 'drop' 'activate') includes: fields first) ifTrue: [
			(fields size = 6 and: [ fields second isString and: [ fields third isString and: [
				(fields third size between: 1 and: 256) and: [ fields fourth isInteger and: [
					fields fifth isInteger and: [ fields sixth == true or: [ fields sixth == false ] ] ] ] ] ] ]) ifFalse: [ ^ bad ].
			storageTickets size >= 512 ifTrue: [ ^ {#[]. 429} ].
			token := UUID new asString.
			storageTickets at: {#move. token} put: {owner. fields. now + 30}.
			^ {token utf8Encoded. 0} ].
		fields first = 'harvest' ifTrue: [
			(fields size = 6 and: [ (fields first: 4) allSatisfy: [ :f | f isString and: [f size between: 1 and: 256] ] ]) ifFalse: [ ^ bad ].
			(fields fifth isInteger and: [ fields sixth isArray and: [ (fields sixth size between: 1 and: 1000) and: [
				fields sixth allSatisfy: [:id | id isString and: [id size = 32]] ] ] ]) ifFalse: [ ^ bad ].
			(storageLeases at: {owner. fields second} ifAbsent: [nil]) = fields third ifFalse: [ ^ {#[]. 409} ].
			rows := readStore collectMiningDrops: fields sixth for: fields fourth device: fields second ownedBy: owner expected: fields fifth.
			^ rows ifNil: [{#[]. 409}] ifNotNil: [{rows asString utf8Encoded. 0}] ].
		(fields allSatisfy: [ :f | f isString and: [ f size between: 1 and: 256 ] ]) ifFalse: [ ^ bad ].
		(storageLeases at: {owner. fields second} ifAbsent: [nil]) = fields third ifFalse: [ ^ {#[]. 409} ].
		(fields first = 'handhelds' and: [ fields size = 4 ]) ifTrue: [
			"Only project equipped gear for the player who issued this fresh host-bound ticket."
			token := storageTickets at: fields fourth ifAbsent: [ ^ {#[]. 403} ].
			token second = owner ifFalse: [ ^ {#[]. 403} ].
			storageTickets removeKey: fields fourth.
			player := token first.
			rows := (readStore allRowsForOwner: player) select: #isEquippedEquipment.
			^ {self encodeProfileReply: (self openingGraphFor: player rows: rows savedSets: Dictionary new). 0} ].
		checkpoint := readStore storageFor: fields second ownedBy: owner.
		"Index placement metadata once per world revision. Item moves retain the placement revision."
		key := {#devices. owner. fields second}.
		root := storageLeases at: key ifAbsent: [nil].
		(root isNil or: [root first ~= checkpoint first]) ifTrue: [
			root := {checkpoint first. (STONJSON fromString: checkpoint second) at: 'devices'}.
			storageLeases at: key put: root ].
		placement := root second at: fields fourth ifAbsent: [ ^ {#[]. 404} ].
		key := {owner. fields second. fields fourth}.
		(fields first = 'collect' and: [fields size = 6]) ifTrue: [
			| pickup stack |
			pickup := key copyWith: fields sixth.
			stack := (readStore chestRowsAt: pickup) ifEmpty: [ ^ {#[]. 409} ] ifNotEmpty: [:items | items first].
			rows := readStore moveChestItem: stack itemIdentifier expected: stack count amount: stack count
				depositing: false player: fields fifth key: pickup capacity: 1.
			^ rows ifNil: [{#[]. 409}] ifNotNil: [{#[]. 0}] ].
		fields first = 'list' ifTrue: [
			(placement at: 'definition' ifAbsent: ['']) = 'Finisher' ifTrue: [
				^ self finisherReplyFor: (readStore finisherAt: key time: now) at: key ].
			^ self chestSummaryFor: (readStore chestRowsAt: key) ].
		(((#('move' 'start') includes: fields first) or: [fields first beginsWith: 'drop:']) and: [fields size = 6]) ifFalse: [ ^ bad ].
		player := fields fifth.
		token := storageTickets removeKey: {#move. fields sixth} ifAbsent: [ ^ {#[]. 403} ].
		request := token second.
		(token first = player and: [ request second = key third ]) ifFalse: [ ^ {#[]. 403} ].
		rights := (placement at: 'owner') = player ifTrue: [ 3 ] ifFalse: [
			(placement at: 'grants') at: player ifAbsent: [ placement at: 'globalAccess' ] ].
		(rights = 3 or: [rights = 1 and: [request sixth]]) ifFalse: [ ^ {#[]. 403} ].
		(placement at: 'definition' ifAbsent: ['']) = 'Finisher' ifTrue: [
			fields first = (request first = 'activate' ifTrue: ['start'] ifFalse: ['move']) ifFalse: [ ^ bad ].
			^ self finisherReplyFor: (readStore finisherAt: key request: request player: player time: now) at: key ].
		(request first = 'activate' or: [fields first = 'start']) ifTrue: [ ^ bad ].
		(request sixth and: [placement at: 'blocksOnly' ifAbsent: [false]]) ifTrue: [
			((readStore allRowsForOwner: player) anySatisfy: [:row |
				row itemIdentifier = request third and: [row isKindOf: CIInventoryBuildingStackSummary]])
				ifFalse: [ ^ {#[]. 403} ] ].
		fields first = (request first = 'drop'
			ifTrue: [ 'drop:' , request third , ':' , request fifth asString ]
			ifFalse: [ 'move' ]) ifFalse: [ ^ bad ].
		(request first = 'drop') ifTrue: [
			(request sixth or: [ ((readStore chestRowsAt: key) anySatisfy: [:row |
				row itemIdentifier = request third and: [ row isKindOf: CIInventoryResourceStackSummary ] ]) not ]) ifTrue: [ ^ bad ].
			player := key copyWith: fields sixth ].
		rows := readStore moveChestItem: request third expected: request fourth amount: request fifth
			depositing: request sixth player: player key: key capacity: (placement at: 'capacity').
		rows ifNil: [ ^ {#[]. 409} ].
		self chestSummaryFor: rows ]
]

{ #category : 'storage' }
CIInventoryService >> chestSummaryFor: rows [
	^ { (STONJSON toString: (rows collect: [ :row |
		| kind count |
		kind := 'Gear'.
		count := 1.
		(row isKindOf: CIInventoryApparelItemSummary) ifTrue: [ kind := 'Apparel' ].
		(row isKindOf: CIInventoryResourceStackSummary) ifTrue: [
			kind := 'Resources'.
			count := row count ].
		{row itemIdentifier. row definitionIdentifier. row displayName. count. kind} ])) utf8Encoded. 0 }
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

{ #category : 'storage' }
CIInventoryService >> finisherReplyFor: state at: key [
	^ self finisherSummaryFor: ((state isNil or: [state isEmpty])
		ifTrue: [state]
		ifFalse: [state copyWith: (readStore finisherDetailsAt: key)])
]

{ #category : 'manufacturing' }
CIInventoryService >> finisherSummaryFor: state [
	| item |
	state ifNil: [ ^ {#[]. 409} ].
	state isEmpty ifTrue: [ ^ self chestSummaryFor: #() ].
	item := state first.
	^ {(STONJSON toString: {{item itemIdentifier. item definitionIdentifier. item displayName. item count.
		'Resources'. state second. state third. state fourth. state fifth. state sixth}}) utf8Encoded. 0}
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
				ifTrue: [ record := readStore worldFor: device ownedBy: owner.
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
