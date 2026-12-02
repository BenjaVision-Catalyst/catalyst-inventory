"
Constrains a matching attribute value when fitting a modification.
"
Class {
	#name : 'CGSocketValueLimit',
	#superclass : 'CFObject',
	#instVars : [
		'attribute',
		'minimum',
		'maximum'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGSocketValueLimit class >> attribute: anAttribute minimum: aMinimum maximum: aMaximum [
	^ self new
		initializeAttribute: anAttribute
		minimum: aMinimum
		maximum: aMaximum
]

{ #category : 'testing' }
CGSocketValueLimit >> acceptsValue: anAttributeValue [
	anAttributeValue attribute ~~ attribute ifTrue: [ ^ true ].
	^ (minimum isNil or: [ anAttributeValue magnitude >= minimum ])
		and: [ maximum isNil or: [ anAttributeValue magnitude <= maximum ] ]
]

{ #category : 'accessing' }
CGSocketValueLimit >> attribute [
	^ attribute
]

{ #category : 'descriptions' }
CGSocketValueLimit >> attributeDescription [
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
CGSocketValueLimit >> catalogDependencies [
	^ {attribute}
]

{ #category : 'initialization' }
CGSocketValueLimit >> initializeAttribute: anAttribute minimum: aMinimum maximum: aMaximum [
	(anAttribute isKindOf: CGAttribute)
		ifFalse: [ self error: 'Expected an attribute for a socket value limit' ].
	aMinimum ifNotNil: [ CGAttributeValue validateMagnitude: aMinimum ].
	aMaximum ifNotNil: [ CGAttributeValue validateMagnitude: aMaximum ].
	(aMinimum notNil and: [ aMaximum notNil and: [ aMinimum > aMaximum ] ])
		ifTrue: [ self error: 'The socket minimum exceeds its maximum' ].
	attribute := anAttribute.
	minimum := aMinimum.
	maximum := aMaximum.
	^ self
]

{ #category : 'accessing' }
CGSocketValueLimit >> maximum [
	^ maximum
]

{ #category : 'descriptions' }
CGSocketValueLimit >> maximumDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #maximum;
		label: 'Maximum';
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGSocketValueLimit >> minimum [
	^ minimum
]

{ #category : 'descriptions' }
CGSocketValueLimit >> minimumDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #minimum;
		label: 'Minimum';
		priority: 20;
		beReadOnly;
		yourself
]
