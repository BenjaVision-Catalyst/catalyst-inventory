"
Optional attribute choice and roll bounds for one slot in a factory request.
"
Class {
	#name : 'CGAttributeRollRequest',
	#superclass : 'CFObject',
	#instVars : [
		'slot',
		'attribute',
		'minimum',
		'maximum'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGAttributeRollRequest class >> slot: aSlot attribute: anAttribute minimum: aMinimum maximum: aMaximum [
	^ self new
		initializeSlot: aSlot
		attribute: anAttribute
		minimum: aMinimum
		maximum: aMaximum
]

{ #category : 'instance creation' }
CGAttributeRollRequest class >> slot: aSlot minimum: aMinimum maximum: aMaximum [
	^ self
		slot: aSlot
		attribute: nil
		minimum: aMinimum
		maximum: aMaximum
]

{ #category : 'testing' }
CGAttributeRollRequest >> acceptsAttribute: anAttribute [
	^ attribute isNil or: [ attribute == anAttribute ]
]

{ #category : 'testing' }
CGAttributeRollRequest >> acceptsValue: anAttributeValue [
	^ (self acceptsAttribute: anAttributeValue attribute)
		and: [ (minimum isNil or: [ anAttributeValue magnitude >= minimum ])
				and: [ maximum isNil or: [ anAttributeValue magnitude <= maximum ] ] ]
]

{ #category : 'accessing' }
CGAttributeRollRequest >> attribute [
	^ attribute
]

{ #category : 'initialization' }
CGAttributeRollRequest >> initializeSlot: aSlot attribute: anAttribute minimum: aMinimum maximum: aMaximum [
	(aSlot isKindOf: CGAttributeSlot)
		ifFalse: [ self error: 'Expected an attribute slot' ].
	(anAttribute isNil or: [ anAttribute isKindOf: CGAttribute ])
		ifFalse: [ self error: 'Expected a Gear attribute' ].
	aMinimum ifNotNil: [ CGAttributeValue validateMagnitude: aMinimum ].
	aMaximum ifNotNil: [ CGAttributeValue validateMagnitude: aMaximum ].
	(aMinimum notNil and: [ aMaximum notNil and: [ aMinimum > aMaximum ] ])
		ifTrue: [ self error: 'The requested minimum exceeds the requested maximum' ].
	slot := aSlot.
	attribute := anAttribute.
	minimum := aMinimum.
	maximum := aMaximum.
	^ self
]

{ #category : 'accessing' }
CGAttributeRollRequest >> maximum [
	^ maximum
]

{ #category : 'accessing' }
CGAttributeRollRequest >> minimum [
	^ minimum
]

{ #category : 'accessing' }
CGAttributeRollRequest >> slot [
	^ slot
]
