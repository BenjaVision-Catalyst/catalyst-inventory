"
Compares one confirmed event fact with an authored value.
"
Class {
	#name : 'CGEventCondition',
	#superclass : 'CFObject',
	#instVars : [
		'fact',
		'relation',
		'value'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGEventCondition class >> fact: aName atMost: aMaximum [
	CGAttributeValue validateMagnitude: aMaximum.
	^ self new
		initializeFact: aName
		relation: #atMost
		value: aMaximum
]

{ #category : 'instance creation' }
CGEventCondition class >> fact: aName equals: aValue [
	^ self new
		initializeFact: aName
		relation: #equals
		value: aValue
]

{ #category : 'initialization' }
CGEventCondition >> initializeFact: aName relation: aRelation value: aValue [
	(fact notNil or: [ aName isSymbol not or: [ aValue isNil ] ])
		ifTrue: [ self error: 'An event condition needs a name and a value' ].
	fact := aName.
	relation := aRelation.
	value := aValue.
	^ self
]

{ #category : 'matching' }
CGEventCondition >> matches: anEvent [
	| actual |
	actual := anEvent factAt: fact.
	actual ifNil: [ ^ false ].
	^ relation == #equals
		ifTrue: [ actual = value ]
		ifFalse: [ actual isNumber and: [ actual <= value ] ]
]
