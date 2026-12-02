"
A realized copy that references its authored item definition.
"
Class {
	#name : 'CGItemInstance',
	#superclass : 'CFObject',
	#instVars : [
		'item',
		'majorAttributeRolls',
		'minorAttributeRolls',
		'talents'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGItemInstance class >> for: anItem [
	^ self new initializeFor: anItem
]

{ #category : 'instance creation' }
CGItemInstance class >> for: anItem using: aRandom requests: someRequests [
	^ self new
		initializeFor: anItem
		using: aRandom
		requests: someRequests
]

{ #category : 'accessing' }
CGItemInstance >> fixedAttributes [
	^ self item attributeLayout fixedValues
]

{ #category : 'descriptions' }
CGItemInstance >> fixedAttributesDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #fixedAttributes;
		label: 'Fixed attributes';
		classes: {CGAttributeValue};
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CGItemInstance >> initializeFor: anItem [
	^ self
		initializeFor: anItem
		using: Random new
		requests: #()
]

{ #category : 'initialization' }
CGItemInstance >> initializeFor: anItem using: aRandom requests: someRequests [
	| layout requests attributeRequests talentRequests |
	(anItem isKindOf: CGItem)
		ifFalse: [ self error: 'Expected a Gear item definition' ].
	anItem type
		ifNil: [ self error: 'An item definition needs a type before it can be realized' ].
	layout := anItem attributeLayout.
	requests := anItem partitionGenerationRequests: someRequests.
	attributeRequests := layout indexRequests: requests first.
	talentRequests := anItem indexTalentRequests: requests second.
	majorAttributeRolls := layout majorSlots
			collect: [ :slot | slot rollFor: (attributeRequests at: slot ifAbsent: [ nil ]) using: aRandom ].
	minorAttributeRolls := layout minorSlots
			collect: [ :slot | slot rollFor: (attributeRequests at: slot ifAbsent: [ nil ]) using: aRandom ].
	talents := anItem selectTalentsUsing: aRandom indexedRequests: talentRequests.
	item := anItem.
	^ self
]

{ #category : 'accessing' }
CGItemInstance >> item [
	^ item
]

{ #category : 'descriptions' }
CGItemInstance >> itemDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #item;
		label: 'Item definition';
		classes: {CGItem};
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGItemInstance >> majorAttributeRolls [
	^ majorAttributeRolls ifNil: [ #() ] ifNotNil: [ majorAttributeRolls copy ]
]

{ #category : 'descriptions' }
CGItemInstance >> majorAttributeRollsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #majorAttributeRolls;
		label: 'Major attributes';
		classes: {CGAttributeRoll};
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGItemInstance >> minorAttributeRolls [
	^ minorAttributeRolls ifNil: [ #() ] ifNotNil: [ minorAttributeRolls copy ]
]

{ #category : 'descriptions' }
CGItemInstance >> minorAttributeRollsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #minorAttributeRolls;
		label: 'Minor attributes';
		classes: {CGAttributeRoll};
		priority: 40;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGItemInstance >> talents [
	^ talents ifNil: [ #() ] ifNotNil: [ talents copy ]
]

{ #category : 'descriptions' }
CGItemInstance >> talentsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #talents;
		label: 'Talents';
		classes: {CGTalent};
		priority: 50;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGItemInstance >> type [
	^ self item type
]
