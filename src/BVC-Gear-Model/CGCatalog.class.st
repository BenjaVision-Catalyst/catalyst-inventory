"
Holds the authoritative item definitions, item types, and reusable pools for a Gear catalog.
"
Class {
	#name : 'CGCatalog',
	#superclass : 'CFObject',
	#instVars : [
		'itemTypes',
		'items',
		'pools',
		'attributes',
		'talents',
		'itemSets',
		'specializations'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'accessing' }
CGCatalog >> attributes [
	^ attributes ifNil: [ #() ] ifNotNil: [ attributes copy ]
]

{ #category : 'descriptions' }
CGCatalog >> attributesDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #attributes;
		label: 'Attributes';
		classes: {CGAttribute};
		priority: 40;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGCatalog >> brandSets [
	^ self itemSets select: [ :itemSet | itemSet isKindOf: CGBrandSet ]
]

{ #category : 'descriptions' }
CGCatalog >> brandSetsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #brandSets;
		label: 'Brand sets';
		classes: {CGBrandSet};
		priority: 80;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGCatalog >> classifiedSets [
	^ self itemSets select: [ :itemSet | itemSet isKindOf: CGClassifiedSet ]
]

{ #category : 'descriptions' }
CGCatalog >> classifiedSetsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #classifiedSets;
		label: 'Classified sets';
		classes: {CGClassifiedSet};
		priority: 90;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CGCatalog >> initialize [
	super initialize.
	itemTypes := OrderedCollection new.
	items := OrderedCollection new.
	pools := OrderedCollection new
]

{ #category : 'accessing' }
CGCatalog >> itemSets [
	^ itemSets ifNil: [ #() ] ifNotNil: [ itemSets copy ]
]

{ #category : 'accessing' }
CGCatalog >> itemTiers [
	^ CGItemTier all
]

{ #category : 'descriptions' }
CGCatalog >> itemTiersDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #itemTiers;
		label: 'Item tiers';
		classes: {CGItemTier};
		beReadOnly;
		yourself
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
CGCatalog >> modificationTypes [
	^ self itemTypes select: [ :type | type isKindOf: CGModificationType ]
]

{ #category : 'descriptions' }
CGCatalog >> modificationTypesDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #modificationTypes;
		label: 'Modification types';
		classes: {CGModificationType};
		priority: 70;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGCatalog >> modifications [
	^ self items select: [ :item | item isKindOf: CGMod ]
]

{ #category : 'descriptions' }
CGCatalog >> modificationsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #modifications;
		label: 'Modifications';
		classes: {CGMod};
		priority: 60;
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
CGCatalog >> registerAttribute: anAttribute [
	| definitions |
	(anAttribute isKindOf: CGAttribute)
		ifFalse: [ self error: 'Expected a Gear attribute' ].
	definitions := attributes ifNil: [ attributes := OrderedCollection new ].
	(definitions anySatisfy: [ :each | each == anAttribute ])
		ifFalse: [ definitions add: anAttribute ].
	^ anAttribute
]

{ #category : 'registration' }
CGCatalog >> registerItem: anItem [
	(anItem isKindOf: CGItem) ifFalse: [ self error: 'Expected a Gear item' ].
	self
		registerItemType: (anItem type
				ifNil: [ self error: 'Assign an item type before registering an item' ]).
	anItem setMembership ifNotNil: [ :itemSet | self registerItemSet: itemSet ].
	(items anySatisfy: [ :each | each == anItem ]) ifFalse: [ items add: anItem ].
	^ anItem
]

{ #category : 'registration' }
CGCatalog >> registerItemSet: anItemSet [
	| definitions |
	(CGItemSet isMembership: anItemSet)
		ifFalse: [ self error: 'Expected a brand set or a classified set' ].
	definitions := itemSets ifNil: [ itemSets := OrderedCollection new ].
	(definitions anySatisfy: [ :each | each == anItemSet ])
		ifFalse: [ definitions add: anItemSet ].
	^ anItemSet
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

{ #category : 'registration' }
CGCatalog >> registerSpecialization: aSpecialization [
	| definitions |
	CGSpecialization validateReference: aSpecialization.
	definitions := specializations
			ifNil: [ specializations := OrderedCollection new ].
	(definitions anySatisfy: [ :each | each == aSpecialization ])
		ifFalse: [ definitions add: aSpecialization ].
	^ aSpecialization
]

{ #category : 'registration' }
CGCatalog >> registerTalent: aTalent [
	| definitions |
	(aTalent isKindOf: CGTalent) ifFalse: [ self error: 'Expected a Gear talent' ].
	definitions := talents ifNil: [ talents := OrderedCollection new ].
	(definitions anySatisfy: [ :each | each == aTalent ])
		ifFalse: [ definitions add: aTalent ].
	^ aTalent
]

{ #category : 'accessing' }
CGCatalog >> specializations [
	^ specializations ifNil: [ #() ] ifNotNil: [ specializations copy ]
]

{ #category : 'descriptions' }
CGCatalog >> specializationsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #specializations;
		label: 'Specializations';
		classes: {CGSpecialization};
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGCatalog >> talents [
	^ talents ifNil: [ #() ] ifNotNil: [ talents copy ]
]

{ #category : 'descriptions' }
CGCatalog >> talentsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #talents;
		label: 'Talents';
		classes: {CGTalent};
		priority: 50;
		beReadOnly;
		yourself
]
