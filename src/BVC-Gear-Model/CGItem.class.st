"
An authored Catalyst Gear item definition with a direct reference to its item type.
"
Class {
	#name : 'CGItem',
	#superclass : 'CFLabelledObject',
	#instVars : [
		'type',
		'attributeLayout'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'accessing' }
CGItem class >> itemTypeClass [
	^ CGItemType
]

{ #category : 'accessing' }
CGItem >> attributeLayout [
	^ attributeLayout ifNil: [ self type ifNotNil: #attributeLayout ]
]

{ #category : 'accessing' }
CGItem >> attributeLayout: aLayout [
	(aLayout isNil or: [ aLayout isKindOf: CGAttributeLayout ])
		ifFalse: [ self error: 'Expected an attribute layout' ].
	attributeLayout := aLayout
]

{ #category : 'descriptions' }
CGItem >> attributeLayoutDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #attributeLayout;
		label: 'Attribute layout';
		classes: {CGAttributeLayout};
		priority: 40;
		yourself
]

{ #category : 'testing' }
CGItem >> canRollAttributesFor: someRequests [
	^ self attributeLayout
		ifNil: [ false ]
		ifNotNil: [ :layout | layout canSatisfyRequests: someRequests ]
]

{ #category : 'instance creation' }
CGItem >> newInstance [
	^ CGItemInstance for: self
]

{ #category : 'instance creation' }
CGItem >> newInstanceUsing: aRandom requests: someRequests [
	^ CGItemInstance
		for: self
		using: aRandom
		requests: someRequests
]

{ #category : 'accessing' }
CGItem >> type [
	^ type
]

{ #category : 'accessing' }
CGItem >> type: anItemType [
	(anItemType isNil or: [ anItemType isKindOf: self class itemTypeClass ])
		ifFalse: [ self error: 'Expected an item type of kind ' , self class itemTypeClass name ].
	type := anItemType
]

{ #category : 'descriptions' }
CGItem >> typeDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #type;
		label: 'Item type';
		classes: {self class itemTypeClass};
		priority: 30;
		beRequired;
		yourself
]
