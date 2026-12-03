"
A single owned inventory mod. Installed mod references on equipment do not create additional owned rows.
"
Class {
	#name : 'CIInventoryModItemSummary',
	#superclass : 'CIInventoryItemSummary',
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'testing' }
CIInventoryModItemSummary >> isModItem [
	^ true
]
