"
Declares the eligible attributes and hard maximums for one attribute slot.
"
Class {
	#name : 'CGAttributeSlotSpec',
	#superclass : 'CFObject',
	#instVars : [
		'pool',
		'maximums',
		'excludeMajor',
		'minimum',
		'presetValue',
		'minimums'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGAttributeSlotSpec class >> attribute: anAttributeName maximum: aMaximum [
	^ self
		pool: nil
		maximums: {anAttributeName -> aMaximum}
		excludingMajor: false
]

{ #category : 'instance creation' }
CGAttributeSlotSpec class >> attribute: anAttributeName minimum: aMinimum maximum: aMaximum [
	^ (self attribute: anAttributeName maximum: aMaximum)
		minimum: aMinimum;
		yourself
]

{ #category : 'instance creation' }
CGAttributeSlotSpec class >> pool: aPoolName bounds: attributeBounds [
	^ (self
		pool: aPoolName
		maximums: (attributeBounds
				collect: [ :entry | entry key -> entry value second ])
		excludingMajor: false)
		minimums: (attributeBounds collect: [ :entry | entry key -> entry value first ]);
		yourself
]

{ #category : 'instance creation' }
CGAttributeSlotSpec class >> pool: aPoolName maximums: attributeMaximums excludingMajor: aBoolean [
	^ self new
		initializePool: aPoolName
		maximums: attributeMaximums
		excludingMajor: aBoolean
]

{ #category : 'instance creation' }
CGAttributeSlotSpec class >> pool: aPoolName minimum: aMinimum maximums: attributeMaximums excludingMajor: aBoolean [
	^ (self
		pool: aPoolName
		maximums: attributeMaximums
		excludingMajor: aBoolean)
		minimum: aMinimum;
		yourself
]

{ #category : 'instance creation' }
CGAttributeSlotSpec class >> preset: anAttributeName magnitude: aMagnitude [
	^ self new initializePreset: anAttributeName magnitude: aMagnitude
]

{ #category : 'accessing' }
CGAttributeSlotSpec >> excludeMajor [
	^ excludeMajor
]

{ #category : 'initialization' }
CGAttributeSlotSpec >> initializePool: aPoolName maximums: attributeMaximums excludingMajor: aBoolean [
	pool := aPoolName.
	maximums := attributeMaximums asArray copy.
	excludeMajor := aBoolean.
	^ self
]

{ #category : 'initialization' }
CGAttributeSlotSpec >> initializePreset: anAttributeName magnitude: aMagnitude [
	presetValue := anAttributeName -> aMagnitude.
	maximums := #().
	excludeMajor := false.
	^ self
]

{ #category : 'accessing' }
CGAttributeSlotSpec >> maximums [
	^ maximums copy
]

{ #category : 'accessing' }
CGAttributeSlotSpec >> minimum [
	^ minimum
]

{ #category : 'private' }
CGAttributeSlotSpec >> minimum: aMagnitude [
	minimum := aMagnitude
]

{ #category : 'accessing' }
CGAttributeSlotSpec >> minimumFor: anAttributeName [
	^ minimums
		ifNil: [ minimum ]
		ifNotNil: [ minimums at: anAttributeName ifAbsent: [ minimum ] ]
]

{ #category : 'initialization' }
CGAttributeSlotSpec >> minimums: attributeMinimums [
	minimums := Dictionary newFrom: attributeMinimums
]

{ #category : 'accessing' }
CGAttributeSlotSpec >> pool [
	^ pool
]

{ #category : 'accessing' }
CGAttributeSlotSpec >> presetValue [
	^ presetValue
]
