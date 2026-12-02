"
Binds an in-memory Inventory store to the Gear service entry point for tests.
"
Class {
	#name : 'CGInventoryEncounterTestService',
	#superclass : 'CIInventoryService',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'initialization' }
CGInventoryEncounterTestService >> inventoryStore: anInventory [
	readStore := anInventory
]
