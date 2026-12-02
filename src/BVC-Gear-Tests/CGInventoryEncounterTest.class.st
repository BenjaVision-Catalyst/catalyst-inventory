"
Exercises Inventory-authoritative equipment and confirmed gameplay through a pinned Gear encounter.
"
Class {
	#name : 'CGInventoryEncounterTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'helpers' }
CGInventoryEncounterTest >> assignments: someAssignments [
	| assignments |
	assignments := IdentityDictionary new.
	someAssignments
		do: [ :assignment | assignments at: assignment key put: assignment value ].
	^ assignments
]

{ #category : 'helpers' }
CGInventoryEncounterTest >> beginWith: someAssignments slots: someSlots inventory: aStore server: aServer [
	| service |
	service := CGInventoryEncounterTestService new
			inventoryStore: aStore;
			yourself.
	^ service
		beginGearEncounterForVerifiedUser: 'alice'
		catalogServer: aServer
		slots: someSlots
		loadout: someAssignments
		confirmedAt: 20
]

{ #category : 'helpers' }
CGInventoryEncounterTest >> row: aName carrying: anItem [
	^ (CIInventoryItemSummary
		item: aName
		definition: 'equipment'
		name: aName) withCarriedObject: anItem
]

{ #category : 'helpers' }
CGInventoryEncounterTest >> serverFor: someDefinitions [
	| catalog server |
	catalog := CGCatalog new.
	someDefinitions do: [ :definition | catalog registerItem: definition ].
	server := CGCatalogServer new.
	server publish: catalog.
	^ server
]

{ #category : 'tests' }
CGInventoryEncounterTest >> testApplyingLoadoutSwapsItemsAndKeepsTheUnchangedGadgetTimer [
	| weapon gadget first second deployed store primary secondary gadgetSlot server encounter |
	weapon := CGWeapon new
			type: CGWeaponType new;
			yourself.
	gadget := CGGadget new
			type: CGGadgetType new;
			cooldownDuration: 10;
			yourself.
	first := weapon newInstance.
	second := weapon newInstance.
	deployed := gadget newInstance.
	store := CIInventoryReadStore new.
	store
		replaceRows: {self row: 'first' carrying: first.
				self row: 'second' carrying: second.
				self row: 'gadget' carrying: deployed}
		forOwner: 'alice'.
	primary := CGEquipmentSlot primary.
	secondary := CGEquipmentSlot secondary.
	gadgetSlot := CGEquipmentSlot accepting: CGGadgetType.
	server := self
			serverFor: {weapon.
					gadget}.
	encounter := self
			beginWith: (self
					assignments: {primary -> first.
							secondary -> second.
							gadgetSlot -> deployed})
			slots: {primary.
					secondary.
					gadgetSlot}
			inventory: store
			server: server.
	encounter gearSet
		activeHandheldSlots: {primary.
				secondary}.
	encounter
		applyLoadout: (self
				assignments: {primary -> second.
						secondary -> first.
						gadgetSlot -> deployed})
		confirmedAt: 24.
	self assert: (encounter equippedItemAt: primary) identicalTo: second.
	self assert: (encounter equippedItemAt: secondary) identicalTo: first.
	self assertEmpty: encounter gearSet activeHandheldItems.
	self assert: (encounter gearSet gadgetCooldownRemainingFor: deployed) equals: 6.
	self
		should: [ encounter
				applyLoadout: (self
						assignments: {primary -> first.
								secondary -> first})
				confirmedAt: 25 ]
		raise: Error.
	self assert: encounter gearSet confirmedServerTime equals: 24.
	self assert: (encounter requestedItemAt: primary) identicalTo: second.
	self assert: (encounter equippedItemAt: primary) identicalTo: second
]

{ #category : 'tests' }
CGInventoryEncounterTest >> testInventoryEquipsOnlyTheExactObjectsCarriedByTheVerifiedOwner [
	| weapon carried other store legacy primary secondary server encounter |
	weapon := CGWeapon new
			type: CGWeaponType new;
			yourself.
	carried := weapon newInstance.
	other := weapon newInstance.
	store := CIInventoryReadStore new.
	legacy := CIInventoryItemSummary
			item: 'legacy'
			definition: 'equipment'
			name: 'Legacy'.
	store
		replaceRows: {self row: 'same-id' carrying: carried.
				legacy}
		forOwner: 'alice'.
	store replaceRows: {self row: 'same-id' carrying: other} forOwner: 'bob'.
	primary := CGEquipmentSlot primary.
	secondary := CGEquipmentSlot secondary.
	server := self serverFor: {weapon}.
	server
		publish: (CGCatalog new
				registerItem: weapon copy;
				yourself).
	encounter := self
			beginWith: (self
					assignments: {primary -> carried.
							secondary -> other})
			slots: {primary.
					secondary}
			inventory: store
			server: server.
	self assert: encounter gearSet catalogRelease identicalTo: server activeRelease.
	self assert: (server activeRelease catalog includesItem: weapon) equals: false.
	self assert: (encounter equippedItemAt: primary) item identicalTo: weapon.
	self assert: (store carriedObjectsForOwner: 'alice') equals: {carried}.
	self assert: (encounter equippedItemAt: primary) identicalTo: carried.
	self deny: (encounter isMissingAt: primary).
	self assert: (encounter requestedItemAt: secondary) identicalTo: other.
	self assert: (encounter equippedItemAt: secondary) isNil.
	self assert: (encounter isMissingAt: secondary)
]

{ #category : 'tests' }
CGInventoryEncounterTest >> testInventoryForwardsConfirmedActionsAndTheirCauses [
	| weapon carried store slot server encounter signal request completion |
	weapon := CGWeapon new
			type: CGWeaponType new;
			yourself.
	weapon
		gameplayRules: {CGGameplayRuleFixture
					action: [ :event :build :origin | 
						event kind == #vaultCompleted
							ifTrue: [ {CGGameplayEffect
										kind: #reload
										target: origin
										value: nil
										confirms: #reloadCompleted} ]
							ifFalse: [ #() ] ]}.
	carried := weapon newInstance.
	store := CIInventoryReadStore new.
	store replaceRows: {self row: 'weapon' carrying: carried} forOwner: 'alice'.
	slot := CGEquipmentSlot primary.
	server := self serverFor: {weapon}.
	encounter := self
			beginWith: (self assignments: {slot -> carried})
			slots: {slot}
			inventory: store
			server: server.
	signal := CGGameplayEvent
			confirmed: #vaultCompleted
			source: nil
			target: nil
			at: 20.
	request := (encounter receiveConfirmedEvent: signal) first.
	completion := request confirmedAt: 21.
	self assertEmpty: (encounter receiveConfirmedEvent: completion).
	self assert: request target identicalTo: carried.
	self assert: encounter gearSet gameplayOutcomes size equals: 2.
	self
		assert: encounter gearSet gameplayOutcomes last event cause
		identicalTo: request
]

{ #category : 'tests' }
CGInventoryEncounterTest >> testRemovingAnItemFromInventoryIsAppliedBeforeConfirmedGameplay [
	| gadget item row store slot server encounter assignment use |
	gadget := CGGadget new
			type: CGGadgetType new;
			cooldownDuration: 8;
			yourself.
	item := gadget newInstance.
	row := self row: 'gadget' carrying: item.
	store := CIInventoryReadStore new.
	store replaceRows: {row} forOwner: 'alice'.
	slot := CGEquipmentSlot accepting: CGGadgetType.
	server := self serverFor: {gadget}.
	assignment := self assignments: {slot -> item}.
	encounter := self
			beginWith: assignment
			slots: {slot}
			inventory: store
			server: server.
	self assert: (encounter gearSet gadgetCooldownRemainingFor: item) equals: 8.
	store replaceRows: #() forOwner: 'alice'.
	self assert: (encounter isMissingAt: slot).
	use := CGGameplayEvent
			confirmed: #gadgetDeployed
			source: item
			target: nil
			at: 30.
	self should: [ encounter receiveConfirmedEvent: use ] raise: Error.
	self assert: (encounter gearSet configuredItemAt: slot) isNil.
	self assert: (encounter gearSet gadgetCooldownRemainingFor: item) isNil.
	self assert: encounter gearSet confirmedServerTime equals: 20.
	self assertEmpty: encounter gearSet gameplayOutcomes.
	store replaceRows: {row} forOwner: 'alice'.
	encounter refreshCarriedItemsAt: 32.
	self assert: (encounter equippedItemAt: slot) isNil.
	encounter applyLoadout: assignment confirmedAt: 33.
	self assert: (encounter equippedItemAt: slot) identicalTo: item.
	self assert: (encounter gearSet gadgetCooldownRemainingFor: item) equals: 8
]
