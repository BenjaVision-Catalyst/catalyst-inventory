Class {
	#name : 'CIInventorySnapshotStore',
	#superclass : 'CIInventoryReadStore',
	#instVars : [
		'snapshotFile',
		'storageByOwner'
	],
	#category : 'BVC-Inventory-Runtime',
	#package : 'BVC-Inventory-Runtime'
}

{ #category : 'instance creation' }
CIInventorySnapshotStore class >> at: aPath [
	^ self new openSnapshotAt: aPath
]

{ #category : 'storage' }
CIInventorySnapshotStore >> addChestStack: stack to: rows capacity: capacity [
	"Use the same order as the destination grid. Only mutate the candidate collection."
	| indexes remaining limit |
	remaining := stack count.
	limit := stack stackLimit.
	limit > 0 ifFalse: [ ^ false ].
	indexes := (1 to: rows size) asArray.
	capacity ifNil: [
		indexes sort: [:a :b | (rows at: a) itemIdentifier < (rows at: b) itemIdentifier ] ].
	indexes do: [ :i |
		| target units |
		target := rows at: i.
		(target class = stack class and: [ target definitionIdentifier = stack definitionIdentifier ]) ifTrue: [
			units := remaining min: limit - target count.
			units > 0 ifTrue: [
				rows at: i put: (target copy initializeCount: target count + units).
				remaining := remaining - units.
				remaining = 0 ifTrue: [ ^ true ] ] ] ].
	[ remaining > 0 ] whileTrue: [
		| next units |
		(capacity notNil and: [ rows size >= capacity ]) ifTrue: [ ^ false ].
		units := remaining min: limit.
		next := remaining = stack count
			ifTrue: [ stack copy initializeCount: units ]
			ifFalse: [ stack class stack: UUID new asString definition: stack definitionIdentifier name: stack displayName count: units ].
		rows add: next.
		remaining := remaining - units ].
	^ true
]

{ #category : 'storage' }
CIInventorySnapshotStore >> chestRowsAt: key [
	"Device contents share the same atomic snapshot as player rows. Three-part keys are distinct from world checkpoints."
	^ storageByOwner ifNil: [ #() ] ifNotNil: [ (storageByOwner at: key ifAbsent: [ #() ]) copy ]
]

{ #category : 'writing' }
CIInventorySnapshotStore >> modStorageAllowance: allowance forOwner: identity [
	^ self saveAfter: [ super modStorageAllowance: allowance forOwner: identity ]
]

{ #category : 'storage' }
CIInventorySnapshotStore >> moveChestItem: identifier expected: expected amount: requested depositing: deposit player: player key: key capacity: capacity [
	"Called under the inventory service lock. Preserve whole instances and create a fresh identity only for a split."
	| pack bin from to item stack count moved next existing amount |
	amount := requested.
	pack := (self allRowsForOwner: player) asOrderedCollection.
	bin := (self chestRowsAt: key) asOrderedCollection.
	from := deposit ifTrue: [ pack ] ifFalse: [ bin ].
	to := deposit ifTrue: [ bin ] ifFalse: [ pack ].
	item := from detect: [ :row | row itemIdentifier = identifier ] ifNone: [ ^ nil ].
	stack := item isKindOf: CIInventoryResourceStackSummary.
	count := stack ifTrue: [ item count ] ifFalse: [ 1 ].
	(count = expected and: [ amount isInteger and: [ amount between: 1 and: count ] ]) ifFalse: [ ^ nil ].
	(deposit and: [ stack not and: [ bin size >= capacity ] ]) ifTrue: [ ^ nil ].
	(deposit and: [ stack ]) ifTrue: [
		| room |
		room := (capacity - bin size) * item stackLimit.
		bin do: [ :row |
			(row class = item class and: [ row definitionIdentifier = item definitionIdentifier ])
				ifTrue: [room := room + ((row stackLimit - row count) max: 0)] ].
		amount := amount min: room.
		amount <= 0 ifTrue: [ ^ nil ] ].
	moved := item.
	(amount < count or: [ deposit and: [ item isKindOf: CIInventoryBuildingStackSummary ] ])
		ifTrue: [
			from at: (from indexOf: item) put: (item copy initializeCount: count - amount).
			moved := item class stack: UUID new asString definition: item definitionIdentifier name: item displayName count: amount ]
		ifFalse: [ from remove: item ].
	(deposit and: [ item isKindOf: CIInventoryEquipmentSummary ])
		ifTrue: [ moved := self copyRow: item inSlot: nil outfit: false ].
	(deposit and: [ item isKindOf: CIInventoryApparelItemSummary ])
		ifTrue: [ moved := self copyRow: item inSlot: nil outfit: true ].
	existing := to detect: [ :row | row itemIdentifier = moved itemIdentifier ] ifNone: [ nil ].
	existing ifNotNil: [ ^ nil ].
	stack
		ifTrue: [ (self addChestStack: moved to: to capacity: (deposit ifTrue: [ capacity ] ifFalse: [ nil ])) ifFalse: [ ^ nil ] ]
		ifFalse: [ to add: moved ].
	next := bin asArray.
	self saveAfter: [
		super replaceRows: pack asArray forOwner: player.
		storageByOwner ifNil: [ storageByOwner := Dictionary new ].
		storageByOwner at: key copy put: next ].
	^ next
]

{ #category : 'initialization' }
CIInventorySnapshotStore >> openSnapshotAt: aPath [
	| snapshot validVersion |
	snapshotFile := aPath asFileReference asAbsolute.
	snapshotFile exists ifFalse: [ ^ self ].
	snapshot := STON fromString: snapshotFile contents.
	validVersion := snapshot isArray
			and: [ (snapshot size = 3 and: [ snapshot first = 1 ])
					or: [ (snapshot size = 4 and: [ snapshot first = 2 ])
							or: [ snapshot size = 5
									and: [ snapshot first = 3 and: [ snapshot fifth isDictionary ] ] ] ] ].
	validVersion := validVersion
			or: [ snapshot isArray
					and: [ snapshot size = 6
							and: [ snapshot first = 4
									and: [ snapshot fifth isDictionary and: [ snapshot sixth isDictionary ] ] ] ] ].
	(validVersion and: [ snapshot second isDictionary ])
		ifFalse: [ self error: 'Invalid inventory snapshot' ].
	(snapshot size >= 4
		and: [ snapshot fourth notNil and: [ snapshot fourth isEmpty not ] ])
		ifTrue: [ self
				error: 'The inventory snapshot contains selection data that requires migration' ].
	snapshot second
		keysAndValuesDo: [ :owner :rows | super replaceRows: rows forOwner: owner ].
	snapshot third
		ifNotNil: [ :allowances |
			allowances
				keysAndValuesDo: [ :owner :allowance | super modStorageAllowance: allowance forOwner: owner ] ].
	snapshot size = 6 ifTrue: [ storageByOwner := snapshot sixth ].
	snapshot size >= 5
		ifTrue: [ snapshot fifth
				keysAndValuesDo: [ :owner :sets | super replaceSavedSets: sets forOwner: owner ] ].
	^ self
]

{ #category : 'writing' }
CIInventorySnapshotStore >> replaceRows: aCollection forOwner: identity [
	^ self saveAfter: [ super replaceRows: aCollection forOwner: identity ]
]

{ #category : 'writing' }
CIInventorySnapshotStore >> replaceSavedSets: sets forOwner: identity [
	^ self saveAfter: [ super replaceSavedSets: sets forOwner: identity ]
]

{ #category : 'private' }
CIInventorySnapshotStore >> saveAfter: mutation [
	| previousRows previousAllowances previousSets previousStorage result |
	previousStorage := storageByOwner.
	storageByOwner := previousStorage ifNotNil: #copy.
	previousRows := rowsByOwner.
	previousAllowances := modStorageAllowancesByOwner.
	previousSets := savedSetsByOwner.
	rowsByOwner := previousRows copy.
	modStorageAllowancesByOwner := previousAllowances ifNotNil: #copy.
	savedSetsByOwner := previousSets ifNotNil: #copy.
	[ result := mutation value.
	self writeSnapshot ]
		ifCurtailed: [ storageByOwner := previousStorage.
			rowsByOwner := previousRows.
			modStorageAllowancesByOwner := previousAllowances.
			savedSetsByOwner := previousSets ].
	^ result
]

{ #category : 'storage' }
CIInventorySnapshotStore >> saveStorage: payload for: device ownedBy: owner expected: version request: request [
	"The host commits the complete device and participant checkpoint in one file replacement."

	| current |
	current := self storageFor: device ownedBy: owner.
	current third = request
		ifTrue: [ ^ (current second = payload and: [ current first = (version + 1) ])
				ifTrue: [ current first ]
				ifFalse: [ nil ] ].
	current first = version ifFalse: [ ^ nil ].
	self
		saveAfter: [ storageByOwner ifNil: [ storageByOwner := Dictionary new ].
			storageByOwner
				at: {owner copy.
						device copy}
				put: {version + 1.
						payload copy.
						request copy} ].
	^ version + 1
]

{ #category : 'storage' }
CIInventorySnapshotStore >> storageFor: device ownedBy: owner [
	^ (storageByOwner
		ifNil: [ ^ {0.
				''.
				''} ])
		at: {owner.
				device}
		ifAbsent: [ {0.
				''.
				''} ]
]

{ #category : 'private' }
CIInventorySnapshotStore >> writeSnapshot [
	| temporary data |
	snapshotFile parent ensureCreateDirectory.
	temporary := snapshotFile parent
			/ (snapshotFile basename , '.' , UUID new asString , '.tmp').
	[ temporary
		writeStreamDo: [ :stream |
			data := {3.
					rowsByOwner.
					modStorageAllowancesByOwner.
					nil.
					savedSetsByOwner ifNil: [ Dictionary new ]}.
			storageByOwner
				ifNotNil: [ data at: 1 put: 4.
					data := data copyWith: storageByOwner ].
			STON put: data onStream: stream ].
	File
		rename: (File encodePathString: temporary pathString)
		to: (File encodePathString: snapshotFile pathString) ]
		ensure: [ temporary ensureDelete ]
]
