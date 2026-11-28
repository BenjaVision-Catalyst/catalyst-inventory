"
An ordered equipment socket. Nil equipped mod indicates an empty socket.
"
Class {
	#name : 'CIInventoryModSlotSummary',
	#superclass : 'Object',
	#instVars : [
		'slotIdentifier',
		'equippedModIdentifier',
		'locked'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIInventoryModSlotSummary class >> slot: aSlotIdentifier equippedMod: aModIdentifier [
	^ self new initializeSlot: aSlotIdentifier equippedMod: aModIdentifier
]

{ #category : 'instance creation' }
CIInventoryModSlotSummary class >> slot: identifier factoryMod: modId [
	^ (self slot: identifier equippedMod: modId) lock
]

{ #category : 'descriptions' }
CIInventoryModSlotSummary >> descriptionContainerCompactIdentity: container [
	<magritteContainer>
	(container respondsTo: #compactIdentityReference:)
		ifTrue: [ container compactIdentityReference: self slotIdentifierDescription asContainer ].
	^ container
]

{ #category : 'accessing' }
CIInventoryModSlotSummary >> equippedModIdentifier [
	^ equippedModIdentifier copy
]

{ #category : 'descriptions' }
CIInventoryModSlotSummary >> equippedModIdentifierDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #equippedModIdentifier;
		label: 'Equipped mod';
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CIInventoryModSlotSummary >> initializeSlot: aSlotIdentifier equippedMod: aModIdentifier [
	(aSlotIdentifier isString and: [ aSlotIdentifier size between: 1 and: 128 ])
		ifFalse: [ self error: 'Invalid mod slot identifier' ].
	(aModIdentifier isNil
		or: [ aModIdentifier isString and: [ aModIdentifier size between: 1 and: 128 ] ])
		ifFalse: [ self error: 'Invalid equipped mod identifier' ].
	slotIdentifier := aSlotIdentifier copy.
	equippedModIdentifier := aModIdentifier copy.
	^ self
]

{ #category : 'accessing' }
CIInventoryModSlotSummary >> isLocked [
	^ locked == true
]

{ #category : 'initialization' }
CIInventoryModSlotSummary >> lock [
	locked := true.
	^ self
]

{ #category : 'accessing' }
CIInventoryModSlotSummary >> slotIdentifier [
	^ slotIdentifier copy
]

{ #category : 'descriptions' }
CIInventoryModSlotSummary >> slotIdentifierDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #slotIdentifier;
		label: 'Mod slot';
		priority: 10;
		beRequired;
		beReadOnly;
		yourself
]
