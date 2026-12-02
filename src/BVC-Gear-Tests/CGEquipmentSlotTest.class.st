"
Checks equipment slot eligibility, active handheld combinations and set-bonus evaluation through equipped slots.
"
Class {
	#name : 'CGEquipmentSlotTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'tests' }
CGEquipmentSlotTest >> testInvalidEquipmentAndActivationLeaveTheBuildIntact [
	| primary secondary build first second foreign |
	primary := CGEquipmentSlot primary.
	secondary := CGEquipmentSlot secondary.
	build := CGGearSet
			equipmentSlots: {primary.
					secondary}.
	first := self toolAuxiliary: false.
	second := self weaponAuxiliary: false.
	foreign := CGEquipmentSlot primary.
	build
		equip: first in: primary;
		activeHandheldSlots: {primary}.
	self should: [ build activeHandheldSlots: {secondary} ] raise: Error.
	self
		should: [ build
				activeHandheldSlots: {primary.
						primary} ]
		raise: Error.
	self should: [ build equip: second in: foreign ] raise: Error.
	build equip: second in: secondary.
	self should: [ build equip: first in: secondary ] raise: Error.
	self
		should: [ CGGearSet
				equipmentSlots: {primary.
						foreign} ]
		raise: Error.
	self assert: (build equippedItemAt: secondary) identicalTo: second.
	self assert: build activeHandheldItems equals: {first}
]

{ #category : 'tests' }
CGEquipmentSlotTest >> testPrimaryAndSecondaryCanBeActiveTogether [
	| primary secondary auxiliary build first second aux description |
	primary := CGEquipmentSlot primary.
	secondary := CGEquipmentSlot secondary.
	auxiliary := CGEquipmentSlot auxiliary.
	build := CGGearSet
			equipmentSlots: {primary.
					secondary.
					auxiliary}.
	first := self weaponAuxiliary: false.
	second := self weaponAuxiliary: false.
	aux := self weaponAuxiliary: true.
	build
		equip: first in: primary;
		equip: second in: secondary;
		equip: aux in: auxiliary.
	build activeHandheldSlots: {primary}.
	self assert: build activeHandheldItems equals: {first}.
	build
		activeHandheldSlots: {primary.
				secondary}.
	self
		assert: build activeHandheldItems
		equals: {first.
				second}.
	description := build magritteDescription children
			detect: [ :field | field label = 'Active handheld slots' ].
	self assert: (description read: build) second identicalTo: secondary.
	self
		should: [ build
				activeHandheldSlots: {primary.
						auxiliary} ]
		raise: Error.
	self
		should: [ build
				activeHandheldSlots: {secondary.
						auxiliary} ]
		raise: Error.
	self
		should: [ build
				activeHandheldSlots: {primary.
						secondary.
						auxiliary} ]
		raise: Error.
	self
		assert: build activeHandheldItems
		equals: {first.
				second}.
	build activeHandheldSlots: {auxiliary}.
	self assert: build activeHandheldItems equals: {aux}
]

{ #category : 'tests' }
CGEquipmentSlotTest >> testPrimarySecondaryAndAuxiliaryEnforceHandheldTypeClassification [
	| primary secondary auxiliary build weapon tool auxWeapon auxTool |
	primary := CGEquipmentSlot primary.
	secondary := CGEquipmentSlot secondary.
	auxiliary := CGEquipmentSlot auxiliary.
	build := CGGearSet
			equipmentSlots: {primary.
					secondary.
					auxiliary}.
	weapon := self weaponAuxiliary: false.
	tool := self toolAuxiliary: false.
	auxWeapon := self weaponAuxiliary: true.
	auxTool := self toolAuxiliary: true.
	self should: [ build equip: weapon in: auxiliary ] raise: Error.
	self should: [ build equip: tool in: auxiliary ] raise: Error.
	self should: [ build equip: auxWeapon in: primary ] raise: Error.
	self should: [ build equip: auxWeapon in: secondary ] raise: Error.
	self should: [ build equip: auxTool in: primary ] raise: Error.
	self should: [ build equip: auxTool in: secondary ] raise: Error.
	build
		equip: weapon in: primary;
		equip: tool in: secondary;
		equip: auxTool in: auxiliary.
	self assert: (build equippedItemAt: primary) identicalTo: weapon.
	self assert: (build equippedItemAt: secondary) identicalTo: tool.
	self assert: (build equippedItemAt: auxiliary) identicalTo: auxTool.
	build equip: auxWeapon in: auxiliary.
	self assert: (build equippedItemAt: auxiliary) identicalTo: auxWeapon.
	self assert: build activeHandheldItems isEmpty
]

{ #category : 'tests' }
CGEquipmentSlotTest >> testReplacingOrUnequippingOneOfAPairKeepsTheOtherActive [
	| primary secondary build first second replacement |
	primary := CGEquipmentSlot primary.
	secondary := CGEquipmentSlot secondary.
	build := CGGearSet
			equipmentSlots: {primary.
					secondary}.
	first := self weaponAuxiliary: false.
	second := self weaponAuxiliary: false.
	replacement := self weaponAuxiliary: false.
	build
		equip: first in: primary;
		equip: second in: secondary.
	build
		activeHandheldSlots: {primary.
				secondary}.
	build equip: first in: primary.
	self
		assert: build activeHandheldItems
		equals: {first.
				second}.
	build equip: replacement in: primary.
	self assert: build activeHandheldItems equals: {second}.
	self assert: (build equippedItemAt: primary) identicalTo: replacement.
	self assert: (build unequipAt: secondary) identicalTo: second.
	self assert: build activeHandheldItems isEmpty
]

{ #category : 'tests' }
CGEquipmentSlotTest >> testSlottedGearCountsForSetBonusesAndStaysOutsideHandheldRoles [
	| brand bonus firstType secondType first second firstSlot secondSlot general build |
	bonus := CGSetBonus
			pieces: 2
			attributes: #()
			talents: {CGTalent new}.
	brand := CGBrandSet new
			pieceBonuses: {bonus};
			yourself.
	firstType := CGGearType new.
	secondType := CGGearType new.
	first := CGGear new
			type: firstType;
			setMembership: brand;
			newInstance.
	second := CGGear new
			type: secondType;
			setMembership: brand;
			newInstance.
	firstSlot := CGEquipmentSlot accepting: CGGearType allowedTypes: {firstType}.
	secondSlot := CGEquipmentSlot accepting: CGGearType allowedTypes: {secondType}.
	general := CGEquipmentSlot accepting: CGItemType.
	build := CGGearSet
			equipmentSlots: {firstSlot.
					secondSlot.
					general}.
	self should: [ build equip: second in: firstSlot ] raise: Error.
	self
		should: [ build equip: (self toolAuxiliary: true) in: general ]
		raise: Error.
	self
		should: [ build equip: (self weaponAuxiliary: false) in: general ]
		raise: Error.
	build
		equip: first in: firstSlot;
		equip: second in: secondSlot.
	self assert: build activeSetBonuses asArray equals: {bonus}.
	self should: [ build activeHandheldSlots: {firstSlot} ] raise: Error.
	build unequipAt: secondSlot.
	self assert: build activeSetBonuses isEmpty
]

{ #category : 'tests' }
CGEquipmentSlotTest >> testToolsAndWeaponsCanShareAnActivePair [
	| primary secondary build tool weapon |
	primary := CGEquipmentSlot primary.
	secondary := CGEquipmentSlot secondary.
	build := CGGearSet
			equipmentSlots: {primary.
					secondary}.
	tool := self toolAuxiliary: false.
	weapon := self weaponAuxiliary: false.
	build
		equip: tool in: primary;
		equip: weapon in: secondary.
	build
		activeHandheldSlots: {secondary.
				primary}.
	self
		assert: build activeHandheldItems
		equals: {weapon.
				tool}
]

{ #category : 'fixtures' }
CGEquipmentSlotTest >> toolAuxiliary: isAuxiliary [
	^ CGTool new
		type: (CGToolType new
				auxiliary: isAuxiliary;
				yourself);
		newInstance
]

{ #category : 'fixtures' }
CGEquipmentSlotTest >> weaponAuxiliary: isAuxiliary [
	^ CGWeapon new
		type: (CGWeaponType new
				auxiliary: isAuxiliary;
				yourself);
		newInstance
]
