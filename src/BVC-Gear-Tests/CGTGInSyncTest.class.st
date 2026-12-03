"
Exercises confirmed In Sync triggers, independent expiry, overlap and active weapon selection.
"
Class {
	#name : 'CGTGInSyncTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGInSyncTest >> assertDamage: expected for: anItem attribute: aLabel in: aBuild [
	| attribute result |
	attribute := catalog named: aLabel among: catalog attributes.
	result := aBuild
			calculateStat: (catalog statRuleFor: attribute)
			base: 100
			context: (CGStatContext sourceItem: anItem recipient: #player).
	self assert: result value closeTo: expected
]

{ #category : 'support' }
CGTGInSyncTest >> confirm: aKind from: aGadget target: aTarget at: aTime in: aBuild [
	^ aBuild
		receiveConfirmedEvent: (CGGameplayEvent
				confirmed: aKind
				source: aGadget
				target: aTarget
				at: aTime)
]

{ #category : 'support' }
CGTGInSyncTest >> gadget [
	^ release
		generateItem: (catalog named: 'Test Chem Launcher' among: catalog items)
		atLevel: 40
		tier: CGItemTier highEnd
		using: (Random seed: 19)
		requests: #()
]

{ #category : 'support' }
CGTGInSyncTest >> hitFrom: aWeapon at: aTime in: aBuild [
	^ aBuild
		receiveConfirmedEvent: (CGWeaponHitEvent
				confirmedFrom: aWeapon
				target: #enemy
				at: aTime
				facts: #())
]

{ #category : 'running' }
CGTGInSyncTest >> setUp [
	| perfect |
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	catalog
		define: CGGadget
		named: 'Test Chem Launcher'
		configure: [ :item | 
			item
				type: (catalog named: 'Chem Launcher' among: catalog itemTypes);
				cooldownDuration: 3 ].
	perfect := catalog named: 'Perfectly In Sync' among: catalog talents.
	catalog
		define: CGWeapon
		named: 'Test Perfectly In Sync Rifle'
		configure: [ :item | 
			item
				type: (catalog named: 'Rifle' among: catalog itemTypes);
				talentSlots: {CGTalentSlot fixed: perfect} ].
	release := CGCatalogServer new publish: catalog
]

{ #category : 'tests' }
CGTGInSyncTest >> testGadgetDamageAffectsOnlyActiveWeaponsInTheBuild [
	| primary secondary gadgetSlot build first second gadget otherGadget |
	primary := CGEquipmentSlot primary.
	secondary := CGEquipmentSlot secondary.
	gadgetSlot := CGEquipmentSlot accepting: CGGadgetType.
	first := self weaponNamed: 'ACR' withTalent: 'In Sync'.
	second := self weaponNamed: 'AK-M' withTalent: 'In Sync'.
	gadget := self gadget.
	otherGadget := self gadget.
	build := CGGearSet
			equipmentSlots: {primary.
					secondary.
					gadgetSlot}.
	build
		equip: first in: primary;
		equip: second in: secondary;
		equip: gadget
			in: gadgetSlot
			confirmedAt: 0;
		activeHandheldSlots: {primary}.
	self
		confirm: #gadgetDamagedEnemy
		from: otherGadget
		target: #enemy
		at: 4
		in: build.
	self
		confirm: #gadgetDamagedEnemy
		from: gadget
		target: nil
		at: 5
		in: build.
	self
		assertDamage: 100
		for: first
		attribute: 'Weapon Damage'
		in: build.
	self
		confirm: #gadgetDamagedEnemy
		from: gadget
		target: #enemy
		at: 6
		in: build.
	self
		assertDamage: 115
		for: first
		attribute: 'Weapon Damage'
		in: build.
	self
		assertDamage: 100
		for: second
		attribute: 'Weapon Damage'
		in: build.
	build
		activeHandheldSlots: {primary.
				secondary}.
	self
		confirm: #gadgetDamagedEnemy
		from: gadget
		target: #enemy
		at: 7
		in: build.
	self
		assertDamage: 115
		for: first
		attribute: 'Weapon Damage'
		in: build.
	self
		assertDamage: 115
		for: second
		attribute: 'Weapon Damage'
		in: build
]

{ #category : 'tests' }
CGTGInSyncTest >> testPerfectBonusesRefreshTheirOwnWindows [
	| weapon gadget build |
	weapon := self
			weaponNamed: 'Test Perfectly In Sync Rifle'
			withTalent: 'Perfectly In Sync'.
	gadget := self gadget.
	build := CGGearSet
			equippedItems: {weapon.
					gadget}
			confirmedAt: 0.
	self
		hitFrom: weapon
		at: 1
		in: build.
	self
		confirm: #gadgetDamagedEnemy
		from: gadget
		target: #enemy
		at: 2
		in: build.
	self
		assertDamage: 140
		for: weapon
		attribute: 'Weapon Damage'
		in: build.
	self
		assertDamage: 140
		for: gadget
		attribute: 'Gadget Damage'
		in: build.
	self
		hitFrom: weapon
		at: 4
		in: build.
	self
		confirm: #gadgetDamagedEnemy
		from: gadget
		target: #enemy
		at: 5
		in: build.
	build advanceConfirmedTimeTo: 7.
	self
		assertDamage: 140
		for: weapon
		attribute: 'Weapon Damage'
		in: build.
	self
		assertDamage: 140
		for: gadget
		attribute: 'Gadget Damage'
		in: build.
	build advanceConfirmedTimeTo: 9.
	self
		assertDamage: 100
		for: gadget
		attribute: 'Gadget Damage'
		in: build.
	self
		assertDamage: 120
		for: weapon
		attribute: 'Weapon Damage'
		in: build.
	build advanceConfirmedTimeTo: 10.
	self
		assertDamage: 100
		for: weapon
		attribute: 'Weapon Damage'
		in: build
]

{ #category : 'tests' }
CGTGInSyncTest >> testWeaponHitAndGadgetDeploymentOverlapAndExpireIndependently [
	| weapon otherWeapon gadget build |
	weapon := self weaponNamed: 'ACR' withTalent: 'In Sync'.
	otherWeapon := self weaponNamed: 'ACR' withTalent: 'Optimist'.
	gadget := self gadget.
	build := CGGearSet
			equippedItems: {weapon.
					otherWeapon.
					gadget}
			confirmedAt: 0.
	self
		hitFrom: otherWeapon
		at: 1
		in: build.
	self
		assertDamage: 100
		for: gadget
		attribute: 'Gadget Damage'
		in: build.
	self
		hitFrom: weapon
		at: 2
		in: build.
	self
		assertDamage: 115
		for: gadget
		attribute: 'Gadget Damage'
		in: build.
	self
		assertDamage: 100
		for: weapon
		attribute: 'Weapon Damage'
		in: build.
	self
		confirm: #gadgetDeployed
		from: gadget
		target: nil
		at: 3
		in: build.
	self
		assertDamage: 130
		for: gadget
		attribute: 'Gadget Damage'
		in: build.
	self
		assertDamage: 130
		for: weapon
		attribute: 'Weapon Damage'
		in: build.
	self
		assertDamage: 100
		for: otherWeapon
		attribute: 'Weapon Damage'
		in: build.
	build advanceConfirmedTimeTo: 7.
	self
		assertDamage: 100
		for: gadget
		attribute: 'Gadget Damage'
		in: build.
	self
		assertDamage: 115
		for: weapon
		attribute: 'Weapon Damage'
		in: build.
	build advanceConfirmedTimeTo: 8.
	self
		assertDamage: 100
		for: weapon
		attribute: 'Weapon Damage'
		in: build
]

{ #category : 'support' }
CGTGInSyncTest >> weaponNamed: aLabel withTalent: aTalentLabel [
	| definition talent |
	definition := catalog named: aLabel among: catalog items.
	talent := catalog named: aTalentLabel among: catalog talents.
	^ release
		generateItem: definition
		atLevel: 40
		tier: CGItemTier highEnd
		using: (Random seed: 19)
		requests: {CGAttributeRollRequest
					slot: definition attributeLayout majorSlots first
					minimum: 0
					maximum: 0.
				CGTalentSelectionRequest slot: definition talentSlots first talent: talent}
]
