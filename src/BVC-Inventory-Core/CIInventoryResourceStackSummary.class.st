Class {
	#name : 'CIInventoryResourceStackSummary',
	#superclass : 'CIInventoryItemSummary',
	#instVars : [
		'count'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIInventoryResourceStackSummary class >> stack: stackIdentifier definition: definitionIdentifier name: aName count: amount [
	^ (self
		item: stackIdentifier
		definition: definitionIdentifier
		name: aName) initializeCount: amount
]

{ #category : 'accessing' }
CIInventoryResourceStackSummary >> count [
	^ count
]

{ #category : 'initialization' }
CIInventoryResourceStackSummary >> initializeCount: amount [
	(amount isInteger and: [ amount > 0 ])
		ifFalse: [ self error: 'Invalid resource stack quantity' ].
	count := amount.
	^ self
]

{ #category : 'descriptions' }
CIInventoryResourceStackSummary >> magritteDescription [
	^ MAContainer
		withAll: {self readOnlyField: #itemIdentifier label: 'Stack identifier'.
				self readOnlyField: #definitionIdentifier label: 'Resource definition'.
				MAStringDescription new
					accessor: #displayName;
					label: 'Name';
					readOnly: true;
					yourself.
				MANumberDescription new
					accessor: #count;
					label: 'Stack quantity';
					min: 1;
					readOnly: true;
					beRequired;
					yourself}
]

{ #category : 'accessing' }
CIInventoryResourceStackSummary >> stackLimit [
	(#('Credits' 'Tokens' 'Marks') includes: definitionIdentifier)
		ifTrue: [ ^ 2147483647 ].
	definitionIdentifier = 'RelayKey' ifTrue: [ ^ 1 ].
	(#('DepotKey' 'Water' 'Rations' 'Fruit' 'Tea' 'Bread')
		includes: definitionIdentifier) ifTrue: [ ^ 255 ].
	(#('SandstoneBlock' 'GraniteBlock') includes: definitionIdentifier)
		ifTrue: [ ^ 1000000000 ].
	(CIInventoryProfileGraph isBuildingProduct: definitionIdentifier) ifTrue: [ ^ 100 ].
	(CIInventoryProfileGraph resourceGroups
		anySatisfy: [ :group | group third includes: definitionIdentifier ])
		ifTrue: [ ^ 100 ].
	^ 1
]

{ #category : 'accessing' }
CIInventoryResourceStackSummary >> tierId [
	^ nil
]
