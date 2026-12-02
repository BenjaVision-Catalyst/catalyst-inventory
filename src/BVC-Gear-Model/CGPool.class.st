"
A reusable collection of catalog objects with requested and random draws.
"
Class {
	#name : 'CGPool',
	#superclass : 'CFLabelledObject',
	#instVars : [
		'members'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'membership' }
CGPool >> add: aMember [
	(aMember isNil or: [ (aMember isKindOf: self memberClass) not ])
		ifTrue: [ self error: 'Expected a pool member of kind ' , self memberClass name ].
	(self includes: aMember) ifFalse: [ members add: aMember ].
	^ aMember
]

{ #category : 'drawing' }
CGPool >> draw: aMember [
	(self includes: aMember)
		ifFalse: [ self error: 'The requested object is not a member of this pool' ].
	^ self resultFor: aMember
]

{ #category : 'drawing' }
CGPool >> drawUsing: anIndexSampler [
	"The sampler receives the number of members and answers a one-based index."

	members isEmpty ifTrue: [ self error: 'Cannot draw from an empty pool' ].
	^ self resultFor: (members at: (anIndexSampler value: members size))
]

{ #category : 'membership' }
CGPool >> includes: aMember [
	^ members anySatisfy: [ :each | each == aMember ]
]

{ #category : 'initialization' }
CGPool >> initialize [
	super initialize.
	members := OrderedCollection new
]

{ #category : 'accessing' }
CGPool >> memberClass [
	^ Object
]

{ #category : 'accessing' }
CGPool >> members [
	^ members copy
]

{ #category : 'descriptions' }
CGPool >> membersDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #members;
		label: 'Members';
		classes: {self memberClass};
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'drawing' }
CGPool >> resultFor: aMember [
	^ aMember
]
