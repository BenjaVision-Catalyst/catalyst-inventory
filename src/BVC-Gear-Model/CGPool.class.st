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

{ #category : 'accessing' }
CGPool >> memberClass [
	^ Object
]

{ #category : 'drawing' }
CGPool >> memberUsing: anIndexSampler [
	"The sampler receives the number of members and answers a one-based index."

	members isEmpty ifTrue: [ self error: 'Cannot draw from an empty pool' ].
	^ members at: (anIndexSampler value: members size)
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
	(self includes: aMember)
		ifFalse: [ self error: 'The requested object is not a member of this pool' ].
	^ aMember
]

{ #category : 'drawing' }
CGPool >> resultFor: aMember [
	^ aMember
]
