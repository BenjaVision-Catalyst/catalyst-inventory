"
An attribute and its magnitude in the attribute's unit.
"
Class {
	#name : 'CGAttributeValue',
	#superclass : 'CFObject',
	#instVars : [
		'attribute',
		'magnitude'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGAttributeValue class >> attribute: anAttribute magnitude: aMagnitude [
	^ self new initializeAttribute: anAttribute magnitude: aMagnitude
]

{ #category : 'validation' }
CGAttributeValue class >> validateMagnitude: aMagnitude [
	(aMagnitude isNumber
		and: [ aMagnitude isFloat not
				or: [ aMagnitude isNaN not and: [ aMagnitude isInfinite not ] ] ])
		ifFalse: [ self error: 'An attribute magnitude must be a finite number' ]
]

{ #category : 'accessing' }
CGAttributeValue >> attribute [
	^ attribute
]

{ #category : 'descriptions' }
CGAttributeValue >> attributeDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #attribute;
		label: 'Attribute';
		classes: {CGAttribute};
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'publishing' }
CGAttributeValue >> catalogDependencies [
	^ {attribute}
]

{ #category : 'initialization' }
CGAttributeValue >> initializeAttribute: anAttribute magnitude: aMagnitude [
	(anAttribute isKindOf: CGAttribute)
		ifFalse: [ self error: 'Expected a Gear attribute' ].
	self class validateMagnitude: aMagnitude.
	attribute := anAttribute.
	magnitude := aMagnitude.
	^ self
]

{ #category : 'accessing' }
CGAttributeValue >> magnitude [
	^ magnitude
]

{ #category : 'descriptions' }
CGAttributeValue >> magnitudeDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #magnitude;
		label: 'Magnitude';
		priority: 20;
		beReadOnly;
		yourself
]
