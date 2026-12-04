"
A reusable collection of catalog objects with requested and random draws.
"
Class {
	#name : 'CGPool',
	#superclass : 'CGLabelledCatalogDefinition',
	#instVars : [
		'members'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'drawing' }
CGPool class >> randomIndexFor: aSize using: aRandom [
	| sample |
	aSize > 0
		ifFalse: [ self error: 'The selection must contain at least one member' ].
	sample := aRandom next.
	(sample >= 0 and: [ sample < 1 ])
		ifFalse: [ self error: 'The selection sample must be at least zero and less than one' ].
	^ (sample * aSize) truncated + 1
]

{ #category : 'membership' }
CGPool >> add: aMember [
	self requireCatalogDraft.
	(aMember isNil or: [ (aMember isKindOf: self memberClass) not ])
		ifTrue: [ self error: 'Expected a pool member of kind ' , self memberClass name ].
	(self includes: aMember) ifFalse: [ members add: aMember ].
	^ aMember
]

{ #category : 'publishing' }
CGPool >> catalogDependencies [
	^ self members
]

{ #category : 'catalog validation' }
CGPool >> catalogValidationErrors [
	^ self members
		ifEmpty: [ {'Pool has no members: ' , self label asString} ]
		ifNotEmpty: [ #() ]
]

{ #category : 'drawing' }
CGPool >> draw: aMember [
	^ self resultFor: (self requestedMember: aMember)
]

{ #category : 'drawing' }
CGPool >> drawUsing: anIndexSampler [
	^ self resultFor: (self memberUsing: anIndexSampler)
]

{ #category : 'membership' }
CGPool >> includes: aMember [
	^ members anySatisfy: [ :each | each == aMember ]
]

{ #category : 'initialization' }
CGPool >> initialize [
	self requireCatalogDraft.
	super initialize.
	members := OrderedCollection new
]

{ #category : 'testing' }
CGPool >> isLootPool [
	^ false
]

{ #category : 'accessing' }
CGPool >> memberClass [
	^ Object
]

{ #category : 'drawing' }
CGPool >> memberUsing: anIndexSampler [
	| candidates |
	candidates := self membersForDraw.
	candidates isEmpty ifTrue: [ self error: 'This pool has no eligible members' ].
	^ candidates at: (anIndexSampler value: candidates size)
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
CGPool >> membersForDraw [
	^ self members
]

{ #category : 'copying' }
CGPool >> postCopy [
	super postCopy.
	members := members copy
]

{ #category : 'catalog authoring' }
CGPool >> registerInCatalog: aCatalog [
	^ aCatalog registerPool: self
]

{ #category : 'drawing' }
CGPool >> requestedMember: aMember [
	(self membersForDraw identityIncludes: aMember)
		ifFalse: [ self error: 'The requested object is ineligible for this pool' ].
	^ aMember
]

{ #category : 'drawing' }
CGPool >> resultFor: aMember [
	^ aMember
]
