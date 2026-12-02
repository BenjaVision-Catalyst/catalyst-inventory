Extension { #name : 'CIInventoryService' }

{ #category : '*BVC-Gear-Inventory' }
CIInventoryService >> beginGearEncounterForVerifiedUser: identity catalogServer: aCatalogServer slots: someSlots loadout: someAssignments confirmedAt: aTime [
	^ CGInventoryEncounter
		gearSet: (aCatalogServer beginEncounterWithSlots: someSlots)
		inventory: readStore
		forOwner: identity
		at: aTime
		loadout: someAssignments
]
