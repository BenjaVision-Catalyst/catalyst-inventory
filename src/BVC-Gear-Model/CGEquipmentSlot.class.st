"
An equipment position with item type eligibility and, for handheld items, a Primary, Secondary or Auxiliary role.
"
Class {
	#name : 'CGEquipmentSlot',
	#superclass : 'CFLabelledObject',
	#instVars : [
		'role',
		'itemTypeClass',
		'allowedTypes'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGEquipmentSlot class >> accepting: anItemTypeClass [
	^ self accepting: anItemTypeClass allowedTypes: nil
]

{ #category : 'instance creation' }
CGEquipmentSlot class >> accepting: anItemTypeClass allowedTypes: someTypes [
	^ self new
		initializeRole: nil
		itemTypeClass: anItemTypeClass
		allowedTypes: someTypes
]

{ #category : 'instance creation' }
CGEquipmentSlot class >> auxiliary [
	^ self handheldRole: #auxiliary label: 'Auxiliary'
]

{ #category : 'instance creation' }
CGEquipmentSlot class >> handheldRole: aRole label: aLabel [
	(#(primary secondary auxiliary) includes: aRole)
		ifFalse: [ self error: 'Unknown handheld equipment role' ].
	^ (self new
		initializeRole: aRole
		itemTypeClass: CGToolType
		allowedTypes: nil)
		label: aLabel;
		yourself
]

{ #category : 'instance creation' }
CGEquipmentSlot class >> primary [
	^ self handheldRole: #primary label: 'Primary'
]

{ #category : 'instance creation' }
CGEquipmentSlot class >> secondary [
	^ self handheldRole: #secondary label: 'Secondary'
]

{ #category : 'instance creation' }
CGEquipmentSlot class >> signature [
	^ (self new
		initializeRole: #signature
		itemTypeClass: CGSignatureWeaponType
		allowedTypes: nil)
		label: 'Signature';
		yourself
]

{ #category : 'testing' }
CGEquipmentSlot >> acceptsItem: anItem [
	| type |
	((anItem isKindOf: CGItemInstance) and: [ anItem item notNil ])
		ifFalse: [ ^ false ].
	type := anItem type.
	(itemTypeClass notNil and: [ type isKindOf: itemTypeClass ])
		ifFalse: [ ^ false ].
	(allowedTypes isNil or: [ allowedTypes anySatisfy: [ :each | each == type ] ])
		ifFalse: [ ^ false ].
	self isHandheld ifTrue: [ ^ type acceptsEquipmentRole: role ].
	^ (type isKindOf: CGToolType) not
]

{ #category : 'accessing' }
CGEquipmentSlot >> allowedTypes [
	^ allowedTypes ifNotNil: [ :presentValue | presentValue copy ]
]

{ #category : 'descriptions' }
CGEquipmentSlot >> allowedTypesDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #allowedTypes;
		label: 'Allowed types';
		classes: {CGItemType};
		priority: 40;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CGEquipmentSlot >> initializeRole: aRole itemTypeClass: anItemTypeClass allowedTypes: someTypes [
	(anItemTypeClass isClass
		and: [ anItemTypeClass == CGItemType or: [ anItemTypeClass inheritsFrom: CGItemType ] ])
		ifFalse: [ self error: 'Expected a Gear item type class' ].
	(someTypes isNil
		or: [ someTypes allSatisfy: [ :each | each isKindOf: anItemTypeClass ] ])
		ifFalse: [ self error: 'Expected allowed item types of the slot class' ].
	role := aRole.
	itemTypeClass := anItemTypeClass.
	allowedTypes := someTypes ifNotNil: [ someTypes asArray copy ].
	^ self
]

{ #category : 'testing' }
CGEquipmentSlot >> isHandheld [
	^ role notNil
]

{ #category : 'accessing' }
CGEquipmentSlot >> itemTypeClass [
	^ itemTypeClass
]

{ #category : 'accessing' }
CGEquipmentSlot >> role [
	^ role
]

{ #category : 'descriptions' }
CGEquipmentSlot >> roleDescription [
	<magritteDescription>
	^ MASymbolDescription new
		accessor: #role;
		label: 'Handheld role';
		priority: 30;
		beReadOnly;
		yourself
]
