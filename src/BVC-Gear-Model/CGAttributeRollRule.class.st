"
Defines a hard maximum for one attribute in an item slot.
"
Class {
	#name : 'CGAttributeRollRule',
	#superclass : 'CFObject',
	#instVars : [
		'attribute',
		'maximum'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGAttributeRollRule class >> attribute: anAttribute maximum: aMaximum [
	^ self new initializeAttribute: anAttribute maximum: aMaximum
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
	| lower upper requestedMaximum |
	lower := (aRequest ifNotNil: #minimum) ifNil: [ 0 min: maximum ].
	requestedMaximum := aRequest ifNotNil: #maximum.
	upper := requestedMaximum
			ifNil: [ maximum ]
			ifNotNil: [ maximum min: requestedMaximum ].
	^ lower <= upper
		ifTrue: [ {lower.
				upper} ]
		ifFalse: [ nil ]
]

{ #category : 'initialization' }
CGAttributeRollRule >> initializeAttribute: anAttribute maximum: aMaximum [
	(anAttribute isKindOf: CGAttribute)
		ifFalse: [ self error: 'Expected a Gear attribute' ].
	CGAttributeValue validateMagnitude: aMaximum.
	attribute := anAttribute.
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
