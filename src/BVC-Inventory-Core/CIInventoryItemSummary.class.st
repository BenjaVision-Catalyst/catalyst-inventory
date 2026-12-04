"
A detached, read-only Inventory row. An instance identifier addresses an owned item. A definition identifier identifies its catalogue entry.
"
Class {
	#name : 'CIInventoryItemSummary',
	#superclass : 'Object',
	#instVars : [
		'itemIdentifier',
		'definitionIdentifier',
		'displayName',
		'tierId',
		'availableEquipmentSlotIdentifiers',
		'lootPoolIdentifier',
		'carriedObject'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIInventoryItemSummary class >> item: anItemIdentifier definition: aDefinitionIdentifier name: aName [
	^ self new
		initializeItem: anItemIdentifier
		definition: aDefinitionIdentifier
		name: aName
]

{ #category : 'instance creation' }
CIInventoryItemSummary class >> item: anItemIdentifier fromDefinition: aDefinition [
	^ (self
		item: anItemIdentifier
		definition: aDefinition id
		name: aDefinition displayName) initializeTierFrom: aDefinition
]

{ #category : 'accessing' }
CIInventoryItemSummary >> availableEquipmentSlotIdentifiers: slots [
	(slots
		allSatisfy: [ :slot | slot isString and: [ slot size between: 1 and: 128 ] ])
		ifFalse: [ self error: 'Invalid available equipment slot' ].
	availableEquipmentSlotIdentifiers := slots collect: #copy as: Set
]

{ #category : 'accessing' }
CIInventoryItemSummary >> carriedObject [
	^ carriedObject
]

{ #category : 'accessing' }
CIInventoryItemSummary >> definitionIdentifier [
	^ definitionIdentifier copy
]

{ #category : 'descriptions' }
CIInventoryItemSummary >> definitionIdentifierDescription [
	<magritteDescription>
	^ (self readOnlyField: #definitionIdentifier label: 'Definition identifier')
		priority: 20;
		yourself
]

{ #category : 'accessing' }
CIInventoryItemSummary >> displayName [
	^ displayName copy
]

{ #category : 'descriptions' }
CIInventoryItemSummary >> displayNameDescription [
	<magritteDescription>
	^ (self readOnlyField: #displayName label: 'Name')
		priority: 30;
		yourself
]

{ #category : 'initialization' }
CIInventoryItemSummary >> initializeCarriedObject: anObject [
	carriedObject := anObject.
	^ self
]

{ #category : 'initialization' }
CIInventoryItemSummary >> initializeItem: anItemIdentifier definition: aDefinitionIdentifier name: aName [
	itemIdentifier := anItemIdentifier copy.
	definitionIdentifier := aDefinitionIdentifier copy.
	displayName := aName copy
]

{ #category : 'initialization' }
CIInventoryItemSummary >> initializeTierFrom: aDefinition [
	tierId := aDefinition tierId.
	^ self
]

{ #category : 'testing' }
CIInventoryItemSummary >> isEquippedEquipment [
	^ false
]

{ #category : 'testing' }
CIInventoryItemSummary >> isModItem [
	^ false
]

{ #category : 'accessing' }
CIInventoryItemSummary >> itemIdentifier [
	^ itemIdentifier copy
]

{ #category : 'descriptions' }
CIInventoryItemSummary >> itemIdentifierDescription [
	<magritteDescription>
	^ (self readOnlyField: #itemIdentifier label: 'Item identifier')
		priority: 10;
		yourself
]

{ #category : 'accessing' }
CIInventoryItemSummary >> lootPoolIdentifier [
	^ lootPoolIdentifier ifNotNil: [ :presentValue | presentValue copy ]
]

{ #category : 'initialization' }
CIInventoryItemSummary >> lootPoolIdentifier: identifier [
	lootPoolIdentifier := identifier
			ifNotNil: [ :presentValue | presentValue copy ]
]

{ #category : 'testing' }
CIInventoryItemSummary >> permitsCapturedEquipmentSlot: slot [
	^ availableEquipmentSlotIdentifiers isNil
		or: [ availableEquipmentSlotIdentifiers includes: slot ]
]

{ #category : 'descriptions' }
CIInventoryItemSummary >> readOnlyField: aSelector label: aLabel [
	| description |
	description := MAStringDescription new
			accessor: aSelector;
			label: aLabel;
			beRequired;
			yourself.
	(description respondsTo: #readOnly:)
		ifTrue: [ description readOnly: true ]
		ifFalse: [ description readonly: true ].
	^ description
]

{ #category : 'accessing' }
CIInventoryItemSummary >> tierId [
	^ tierId ifNil: [ 1 ]
]

{ #category : 'descriptions' }
CIInventoryItemSummary >> tierIdDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #tierId;
		label: 'Tier';
		min: 1;
		max: 6;
		beRequired;
		beReadOnly;
		priority: 40;
		yourself
]

{ #category : 'copying' }
CIInventoryItemSummary >> withCarriedObject: anObject [
	^ self copy initializeCarriedObject: anObject
]
