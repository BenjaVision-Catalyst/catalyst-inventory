"
An equipped build that resolves the active bonuses of its catalog sets.
"
Class {
	#name : 'CGGearSet',
	#superclass : 'CFObject',
	#instVars : [
		'equippedItems'
	],
	#category : 'BVC-Gear-Runtime',
	#package : 'BVC-Gear-Runtime'
}

{ #category : 'instance creation' }
CGGearSet class >> equippedItems: someItems [
	^ self new
		equippedItems: someItems;
		yourself
]

{ #category : 'sets' }
CGGearSet >> activationFor: anItemSet [
	| pieces |
	(CGItemSet isMembership: anItemSet)
		ifFalse: [ self error: 'Expected a brand set or a classified set' ].
	pieces := self equippedItems
			select: [ :each | each setMembership == anItemSet ].
	^ CGSetActivation itemSet: anItemSet equippedPieces: pieces
]

{ #category : 'sets' }
CGGearSet >> activeSetBonuses [
	^ self setActivations flatCollect: #activeBonuses
]

{ #category : 'accessing' }
CGGearSet >> equippedItems [
	^ equippedItems ifNil: [ #() ] ifNotNil: [ equippedItems copy ]
]

{ #category : 'accessing' }
CGGearSet >> equippedItems: someItems [
	(someItems
		allSatisfy: [ :each | (each isKindOf: CGItemInstance) and: [ each item notNil ] ])
		ifFalse: [ self error: 'Expected equipped item instances' ].
	(IdentitySet withAll: someItems) size = someItems size
		ifFalse: [ self error: 'An item instance can be equipped only once' ].
	equippedItems := someItems asArray copy
]

{ #category : 'descriptions' }
CGGearSet >> equippedItemsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #equippedItems;
		label: 'Equipped items';
		classes: {CGItemInstance};
		priority: 10;
		yourself
]

{ #category : 'sets' }
CGGearSet >> includeMembershipOf: anItem in: sets [
	| membership |
	membership := anItem setMembership.
	membership ifNil: [ ^ self ].
	(sets anySatisfy: [ :each | each == membership ])
		ifFalse: [ sets add: membership ]
]

{ #category : 'sets' }
CGGearSet >> setActivations [
	| sets |
	sets := OrderedCollection new.
	self equippedItems do: [ :each | self includeMembershipOf: each in: sets ].
	^ sets collect: [ :each | self activationFor: each ]
]

{ #category : 'descriptions' }
CGGearSet >> setActivationsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #setActivations;
		label: 'Set activations';
		classes: {CGSetActivation};
		priority: 20;
		beReadOnly;
		yourself
]
