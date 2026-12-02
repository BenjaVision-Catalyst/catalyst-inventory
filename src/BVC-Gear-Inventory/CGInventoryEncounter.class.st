"
Projects a verified player's carried Inventory objects into a pinned Gear encounter. Requested slots retain their direct references when the equipped item becomes unavailable.
"
Class {
	#name : 'CGInventoryEncounter',
	#superclass : 'CFObject',
	#instVars : [
		'inventory',
		'owner',
		'gearSet',
		'requestedAssignments'
	],
	#category : 'BVC-Gear-Inventory',
	#package : 'BVC-Gear-Inventory'
}

{ #category : 'instance creation' }
CGInventoryEncounter class >> gearSet: aGearSet inventory: anInventory forOwner: anOwner at: aTime loadout: someAssignments [
	^ self new
		initializeGearSet: aGearSet
		inventory: anInventory
		forOwner: anOwner
		at: aTime
		loadout: someAssignments
]

{ #category : 'equipment' }
CGInventoryEncounter >> applyLoadout: someAssignments confirmedAt: aTime [
	| requested |
	requested := IdentityDictionary new.
	someAssignments
		keysAndValuesDo: [ :slot :item | 
			gearSet configuredItemAt: slot.
			item ifNotNil: [ requested at: slot put: item ] ].
	(IdentitySet withAll: requested values) size = requested size
		ifFalse: [ self error: 'An item instance may be requested for only one slot' ].
	gearSet
		replaceEquipmentAssignments: (self resolveCarriedAssignments: requested)
		confirmedAt: aTime.
	requestedAssignments := requested
]

{ #category : 'accessing' }
CGInventoryEncounter >> equippedItemAt: aSlot [
	| equipped |
	equipped := gearSet equippedItemAt: aSlot.
	(equipped notNil
		and: [ (inventory carriedObjectsForOwner: owner)
				anySatisfy: [ :item | item == equipped ] ]) ifTrue: [ ^ equipped ].
	^ nil
]

{ #category : 'accessing' }
CGInventoryEncounter >> gearSet [
	^ gearSet
]

{ #category : 'initialization' }
CGInventoryEncounter >> initializeGearSet: aGearSet inventory: anInventory forOwner: anOwner at: aTime loadout: someAssignments [
	gearSet := aGearSet.
	inventory := anInventory.
	owner := anOwner copy.
	self applyLoadout: someAssignments confirmedAt: aTime.
	^ self
]

{ #category : 'accessing' }
CGInventoryEncounter >> isMissingAt: aSlot [
	| requested |
	requested := self requestedItemAt: aSlot.
	^ requested notNil and: [ (self equippedItemAt: aSlot) ~~ requested ]
]

{ #category : 'gameplay' }
CGInventoryEncounter >> receiveConfirmedEvent: anEvent [
	self refreshCarriedItemsAt: nil.
	^ gearSet receiveConfirmedEvent: anEvent
]

{ #category : 'equipment' }
CGInventoryEncounter >> refreshCarriedItemsAt: aTime [
	| current retained |
	current := IdentityDictionary new.
	gearSet equipmentSlots
		do: [ :slot | 
			(gearSet configuredItemAt: slot)
				ifNotNil: [ :item | current at: slot put: item ] ].
	retained := self resolveCarriedAssignments: current.
	retained size = current size
		ifTrue: [ aTime ifNotNil: [ gearSet advanceConfirmedTimeTo: aTime ].
			^ self ].
	gearSet replaceEquipmentAssignments: retained confirmedAt: aTime
]

{ #category : 'accessing' }
CGInventoryEncounter >> requestedItemAt: aSlot [
	gearSet configuredItemAt: aSlot.
	^ requestedAssignments at: aSlot ifAbsent: [ nil ]
]

{ #category : 'private - equipment' }
CGInventoryEncounter >> resolveCarriedAssignments: someAssignments [
	| carried resolved |
	carried := IdentitySet withAll: (inventory carriedObjectsForOwner: owner).
	resolved := IdentityDictionary new.
	someAssignments
		keysAndValuesDo: [ :slot :item | 
			((carried includes: item)
				and: [ (slot acceptsItem: item)
						and: [ (item item mustUnequipWithSpecialization: gearSet activeSpecialization) not ] ])
				ifTrue: [ resolved at: slot put: item ] ].
	^ resolved
]
