"
Defines a hard maximum for one attribute in an item slot.
"
Class {
	#name : 'CGAttributeRollRule',
	#superclass : 'CFObject',
	#instVars : [
		'attribute',
		'maximum',
		'minimum'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGAttributeRollRule class >> attribute: anAttribute maximum: aMaximum [
	^ self new initializeAttribute: anAttribute maximum: aMaximum
]

{ #category : 'instance creation' }
CGAttributeRollRule class >> attribute: anAttribute minimum: aMinimum maximum: aMaximum [
	^ self new
		initializeAttribute: anAttribute
		minimum: aMinimum
		maximum: aMaximum
]

{ #category : 'accessing' }
CGAttributeRollRule >> attribute [
	^ attribute
]

{ #category : 'descriptions' }
CGAttributeRollRule >> attributeDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #attribute;
		label: 'Attribute';
		classes: {CGAttribute};
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'rolling' }
CGAttributeRollRule >> boundsFor: aRequest [
	| lower upper |
	lower := (aRequest ifNotNil: [ :presentValue | presentValue minimum ])
			ifNil: [ minimum ifNil: [ 0 min: maximum ] ].
	upper := (aRequest ifNotNil: [ :presentValue | presentValue maximum ])
			ifNil: [ maximum ].
	(upper > maximum
		or: [ lower > upper or: [ minimum notNil and: [ lower < minimum ] ] ])
		ifTrue: [ ^ nil ].
	^ {lower.
		upper}
]

{ #category : 'rolling' }
CGAttributeRollRule >> boundsFor: aRequest atNormalizedLevel: aLevel [
	| authored requested lower upper |
	requested := self boundsFor: aRequest.
	(requested isNil or: [ aLevel isNil ]) ifTrue: [ ^ requested ].
	authored := self generationBoundsAt: aLevel.
	lower := requested first max: authored first.
	upper := requested second min: authored second.
	^ lower <= upper
		ifTrue: [ {lower.
				upper} ]
		ifFalse: [ nil ]
]

{ #category : 'publishing' }
CGAttributeRollRule >> catalogDependencies [
	^ {attribute}
]

{ #category : 'rolling' }
CGAttributeRollRule >> generationBoundsAt: aLevel [
	| original lower span |
	original := self boundsFor: nil.
	aLevel ifNil: [ ^ original ].
	CGWearableProgression validateLevel: aLevel.
	lower := original first.
	span := original second - lower.
	^ {lower + (span * (3 / 5) * aLevel).
		aLevel = 1
			ifTrue: [ original second ]
			ifFalse: [ lower + (span * (2 / 5 + (3 / 5 * aLevel))) ]}
]

{ #category : 'initialization' }
CGAttributeRollRule >> initializeAttribute: anAttribute maximum: aMaximum [
	^ self
		initializeAttribute: anAttribute
		minimum: nil
		maximum: aMaximum
]

{ #category : 'initialization' }
CGAttributeRollRule >> initializeAttribute: anAttribute minimum: aMinimum maximum: aMaximum [
	(anAttribute isKindOf: CGAttribute)
		ifFalse: [ self error: 'Expected a Gear attribute' ].
	CGAttributeValue validateMagnitude: aMaximum.
	aMinimum
		ifNotNil: [ CGAttributeValue validateMagnitude: aMinimum.
			aMinimum > aMaximum
				ifTrue: [ self error: 'The slot minimum exceeds its maximum' ] ].
	attribute := anAttribute.
	minimum := aMinimum.
	maximum := aMaximum.
	^ self
]

{ #category : 'accessing' }
CGAttributeRollRule >> maximum [
	^ maximum
]

{ #category : 'descriptions' }
CGAttributeRollRule >> maximumDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #maximum;
		label: 'Hard maximum';
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGAttributeRollRule >> minimum [
	^ minimum
]

{ #category : 'descriptions' }
CGAttributeRollRule >> minimumDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #minimum;
		label: 'Hard minimum';
		priority: 15;
		beReadOnly;
		yourself
]

{ #category : 'rolling' }
CGAttributeRollRule >> rollIn: aRange using: aRandom [
	| lower upper fraction magnitude |
	lower := aRange first.
	upper := aRange second.
	lower = upper
		ifTrue: [ ^ CGAttributeValue attribute: attribute magnitude: lower ].
	fraction := aRandom next.
	(fraction between: 0 and: 1)
		ifFalse: [ self error: 'The roll sample must be between zero and one' ].
	magnitude := lower * (1 - fraction) + (upper * fraction).
	^ CGAttributeValue
		attribute: attribute
		magnitude: ((magnitude max: lower) min: upper)
]
