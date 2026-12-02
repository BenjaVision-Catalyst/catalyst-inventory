"
Exercises specialization changes through equipped items, fitted modifications, and gadget cooldowns.
"
Class {
	#name : 'CGSpecializationTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'helpers' }
CGSpecializationTest >> gadgetRequiring: aSpecialization [
	^ CGGadget new
		type: CGGadgetType new;
		requiredSpecialization: aSpecialization;
		cooldownDuration: 10;
		newInstance
]

{ #category : 'tests' }
CGSpecializationTest >> testCatalogAndEquipmentUseTheCanonicalSpecialization [
	| catalog active sameLabel slot weapon build |
	catalog := CGCatalog new.
	active := CGSpecialization new
			label: 'Technician';
			yourself.
	sameLabel := CGSpecialization new
			label: 'Technician';
			yourself.
	catalog registerSpecialization: active.
	catalog registerSpecialization: active.
	catalog registerSpecialization: sameLabel.
	self should: [ catalog registerSpecialization: 'Technician' ] raise: Error.
	self assert: catalog specializations size equals: 2.
	self assert: catalog specializations first identicalTo: active.
	slot := CGEquipmentSlot primary.
	weapon := CGWeapon new
			type: CGWeaponType new;
			requiredSpecialization: active;
			newInstance.
	build := CGGearSet equipmentSlots: {slot}.
	build
		equip: weapon
		in: slot
		confirmedAt: 10.
	self assert: (build configuredItemAt: slot) identicalTo: weapon.
	self assert: (build equippedItemAt: slot) isNil.
	self assertEmpty: build equippedItems.
	self
		should: [ build selectSpecialization: 'Technician' confirmedAt: 11 ]
		raise: Error.
	build selectSpecialization: active confirmedAt: 11.
	self assert: (build equippedItemAt: slot) identicalTo: weapon.
	build activeHandheldSlots: {slot}.
	build selectSpecialization: sameLabel confirmedAt: 12.
	self assert: build activeSpecialization identicalTo: sameLabel.
	self assert: (build configuredItemAt: slot) identicalTo: weapon.
	self assert: (build equippedItemAt: slot) isNil.
	self assertEmpty: build activeHandheldItems.
	build selectSpecialization: active confirmedAt: 13.
	self assert: (build equippedItemAt: slot) identicalTo: weapon.
	self assertEmpty: build activeHandheldItems.
	build selectSpecialization: nil confirmedAt: 14.
	self assert: (build unequipAt: slot) identicalTo: weapon.
	self assert: (build configuredItemAt: slot) isNil
]

{ #category : 'tests' }
CGSpecializationTest >> testChangingSpecializationUnequipsTheGadgetAndKeepsOtherTimers [
	| specialization alternative left right gadget ordinary build |
	specialization := CGSpecialization new.
	alternative := CGSpecialization new.
	left := CGEquipmentSlot accepting: CGGadgetType.
	right := CGEquipmentSlot accepting: CGGadgetType.
	gadget := self gadgetRequiring: specialization.
	ordinary := self gadgetRequiring: nil.
	build := CGGearSet
			equipmentSlots: {left.
					right}.
	self
		should: [ build
				equip: gadget
				in: left
				confirmedAt: 9 ]
		raise: Error.
	build selectSpecialization: specialization confirmedAt: 10.
	build
		equip: gadget
		in: left
		confirmedAt: 10.
	build
		equip: ordinary
		in: right
		confirmedAt: 10.
	self
		should: [ build selectSpecialization: alternative confirmedAt: 9 ]
		raise: Error.
	self assert: build activeSpecialization identicalTo: specialization.
	self assert: (build equippedItemAt: left) identicalTo: gadget.
	self assert: (build gadgetCooldownRemainingFor: gadget) equals: 10.
	build selectSpecialization: alternative confirmedAt: 14.
	self assert: (build configuredItemAt: left) isNil.
	self assert: (build gadgetCooldownRemainingFor: gadget) isNil.
	self assert: (build equippedItemAt: right) identicalTo: ordinary.
	self assert: (build gadgetCooldownRemainingFor: ordinary) equals: 6.
	build selectSpecialization: specialization confirmedAt: 16.
	self assert: (build equippedItemAt: left) isNil.
	build
		equip: gadget
		in: left
		confirmedAt: 16.
	self assert: (build gadgetCooldownRemainingFor: gadget) equals: 10.
	self assert: (build gadgetCooldownRemainingFor: ordinary) equals: 4
]

{ #category : 'tests' }
CGSpecializationTest >> testClearingSpecializationAlsoUnequipsGadgetsFromListBuilds [
	| specialization gadget ordinary build |
	specialization := CGSpecialization new.
	gadget := self gadgetRequiring: specialization.
	ordinary := self gadgetRequiring: nil.
	build := CGGearSet equippedItems: {ordinary} confirmedAt: 35.
	self
		should: [ build
				equippedItems: {ordinary.
						gadget}
				confirmedAt: 36 ]
		raise: Error.
	self assert: build confirmedServerTime equals: 35.
	build selectSpecialization: specialization confirmedAt: 36.
	build
		equippedItems: {ordinary.
				gadget}
		confirmedAt: 37.
	build selectSpecialization: nil confirmedAt: 40.
	self assert: build equippedItems equals: {ordinary}.
	self assert: (build gadgetCooldownRemainingFor: gadget) isNil.
	self assert: (build gadgetCooldownRemainingFor: ordinary) equals: 5.
	build selectSpecialization: specialization confirmedAt: 41.
	self assert: build equippedItems equals: {ordinary}
]

{ #category : 'tests' }
CGSpecializationTest >> testFittedModsAppearMissingAndSupplyRulesOnlyInTheirSpecialization [
	| specialization interface socket attribute mod host fitting gearSet stat readStat confirm |
	specialization := CGSpecialization new.
	interface := CGSocketInterface new.
	socket := CGItemSocket interface: interface.
	attribute := CGAttribute new.
	mod := CGMod new
			type: (CGModificationType new
					socketInterfaces: {interface};
					yourself);
			reusable: true;
			requiredSpecialization: specialization;
			gameplayRules: {CGStatModifierRule
						contributions: {CGStatContribution
									flat: 5
									to: attribute
									scope: CGStatScope unrestricted}.
					CGGameplayRuleFixture
						action: [ :event :build :origin | 
							{CGGameplayEffect
									kind: #marker
									target: nil
									value: nil} ]};
			yourself.
	host := CGGear new
			type: CGGearType new;
			sockets: {socket};
			newInstance.
	fitting := host fit: mod in: socket.
	gearSet := CGGearSet equippedItems: {host} confirmedAt: 10.
	stat := CGStatRule attribute: attribute groups: #().
	readStat := [ (gearSet
			calculateStat: stat
			base: 10
			context: (CGStatContext sourceItem: host recipient: nil)) value ].
	confirm := [ :time | 
		gearSet
			receiveConfirmedEvent: (CGGameplayEvent
					confirmed: #probe
					source: host
					target: nil
					at: time) ].
	self assert: (gearSet activeFittingAt: socket in: host) isNil.
	self assert: readStat value equals: 10.
	self assertEmpty: (confirm value: 11).
	gearSet selectSpecialization: specialization confirmedAt: 12.
	self assert: (gearSet activeFittingAt: socket in: host) identicalTo: fitting.
	self assert: readStat value equals: 15.
	self assert: (confirm value: 13) first origin identicalTo: fitting.
	gearSet selectSpecialization: nil confirmedAt: 14.
	self assert: (gearSet activeFittingAt: socket in: host) isNil.
	self assert: (host fittingAt: socket) identicalTo: fitting.
	self assert: readStat value equals: 10.
	self assertEmpty: (confirm value: 15)
]
