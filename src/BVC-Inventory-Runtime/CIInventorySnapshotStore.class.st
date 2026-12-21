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

{ #category : 'writing' }
CIInventorySnapshotStore >> modStorageAllowance: allowance forOwner: identity [
	^ self saveAfter: [ super modStorageAllowance: allowance forOwner: identity ]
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
