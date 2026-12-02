"
Holds the authoritative item definitions, item types, and reusable pools for a Gear catalog.
"
Class {
	#name : 'CGCatalog',
	#superclass : 'CFObject',
	#instVars : [
		'itemTypes',
		'items',
		'pools'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'initialization' }
CGCatalog >> initialize [
	super initialize.
	itemTypes := OrderedCollection new.
	items := OrderedCollection new.
	pools := OrderedCollection new
]

{ #category : 'accessing' }
CGCatalog >> itemTypes [
	^ itemTypes copy
]

{ #category : 'descriptions' }
CGCatalog >> itemTypesDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #itemTypes;
		label: 'Item types';
		classes: {CGItemType};
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGCatalog >> items [
	^ items copy
]

{ #category : 'descriptions' }
CGCatalog >> itemsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #items;
		label: 'Items';
		classes: {CGItem};
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGCatalog >> pools [
	^ pools copy
]

{ #category : 'descriptions' }
CGCatalog >> poolsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #pools;
		label: 'Pools';
		classes: {CGPool};
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'registration' }
CGCatalog >> registerItem: anItem [
	(anItem isKindOf: CGItem) ifFalse: [ self error: 'Expected a Gear item' ].
	self
		registerItemType: (anItem type
				ifNil: [ self error: 'Assign an item type before registering an item' ]).
	(items anySatisfy: [ :each | each == anItem ]) ifFalse: [ items add: anItem ].
	^ anItem
]

{ #category : 'registration' }
CGCatalog >> registerItemType: anItemType [
	(anItemType isKindOf: CGItemType)
		ifFalse: [ self error: 'Expected a Gear item type' ].
	(itemTypes anySatisfy: [ :each | each == anItemType ])
		ifFalse: [ itemTypes add: anItemType ].
	^ anItemType
]

{ #category : 'registration' }
CGCatalog >> registerPool: aPool [
	(aPool isKindOf: CGPool) ifFalse: [ self error: 'Expected a Gear pool' ].
	(pools anySatisfy: [ :each | each == aPool ]) ifFalse: [ pools add: aPool ].
	^ aPool
]
