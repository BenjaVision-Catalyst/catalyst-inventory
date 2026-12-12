Class {
	#name : 'CIInventoryBuildingStackSummary',
	#superclass : 'CIInventoryResourceStackSummary',
	#instVars : [
		'lastPlacementIdentifier'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'initialization' }
CIInventoryBuildingStackSummary >> initializeCount: amount [
	(amount isInteger and: [ amount >= 0 ])
		ifFalse: [ self error: 'Invalid building stack quantity' ].
	count := amount.
	^ self
]

{ #category : 'accessing' }
CIInventoryBuildingStackSummary >> lastPlacementIdentifier [
	^ lastPlacementIdentifier
]

{ #category : 'private' }
CIInventoryBuildingStackSummary >> recordPlacement: placement [
	lastPlacementIdentifier := placement
]

{ #category : 'updating' }
CIInventoryBuildingStackSummary >> spendForPlacement: placement [
	^ self copy
		initializeCount: count - 1;
		recordPlacement: placement;
		yourself
]
