"
Verifies brand membership, generation and mixed-build stat calculations.
"
Class {
	#name : 'CGTGBrandSetsTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'fixtures' }
CGTGBrandSetsTest >> itemNamed: aLabel in: aCatalog [
	^ aCatalog named: aLabel among: aCatalog items
]

{ #category : 'fixtures' }
CGTGBrandSetsTest >> statNamed: aLabel in: aCatalog [
	^ aCatalog statRuleFor: (aCatalog named: aLabel among: aCatalog attributes)
]

{ #category : 'tests' }
CGTGBrandSetsTest >> testArmourCoreUsesTheAuthoredAndRequestedBounds [
	| catalog definition slot attribute request outOfRange generated utility |
	catalog := ThatGameCatalog buildCatalog.
	definition := self itemNamed: 'Gila Guard Mask' in: catalog.
	slot := definition attributeLayout majorSlots first.
	attribute := catalog named: 'Armour' among: catalog attributes.
	self assert: slot rules first minimum equals: 16594.
	self assert: (slot hardMaximumFor: attribute) equals: 170000.
	self
		assert: (definition newInstance majorAttributeRolls first value magnitude
				between: 16594
				and: 170000).
	request := CGAttributeRollRequest
			slot: slot
			minimum: 75000
			maximum: 80000.
	generated := definition newInstanceUsing: (Random seed: 67) requests: {request}.
	self
		assert: (generated majorAttributeRolls first value magnitude between: 75000 and: 80000).
	outOfRange := CGAttributeRollRequest
			slot: slot
			minimum: 150000
			maximum: 200000.
	self
		should: [ definition newInstanceUsing: (Random seed: 67) requests: {outOfRange} ]
		raise: Error.
	outOfRange := CGAttributeRollRequest
			slot: slot
			minimum: 10000
			maximum: 20000.
	self
		should: [ definition newInstanceUsing: (Random seed: 67) requests: {outOfRange} ]
		raise: Error.
	utility := self itemNamed: 'Empress International Vest' in: catalog.
	self assert: utility attributeLayout majorSlots isEmpty.
	self assert: utility attributeLayout fixedValues first magnitude equals: 1.
	self assert: generated minorAttributeRolls size equals: 2.
	self
		assert: definition attributeLayout minorSlots first attributePool
		identicalTo: (self itemNamed: 'Gila Guard Vest' in: catalog) attributeLayout minorSlots
				second attributePool
]

{ #category : 'tests' }
CGTGBrandSetsTest >> testClassDamageBonusAppliesOnlyToTheMatchingSourceWeapon [
	| catalog brandGear shotgun pistol build shot side stat |
	catalog := ThatGameCatalog buildCatalog.
	brandGear := (self itemNamed: 'Badger Tuff Mask' in: catalog) newInstance.
	shotgun := (self itemNamed: 'Super 90' in: catalog) newInstance.
	pistol := (self itemNamed: 'D50' in: catalog) newInstance.
	build := CGGearSet equippedItems: {brandGear}.
	shot := CGStatContext sourceItem: shotgun recipient: #enemy.
	side := CGStatContext sourceItem: pistol recipient: #enemy.
	stat := self statNamed: 'Weapon Damage' in: catalog.
	self
		assert: ((build
				calculateStat: stat
				base: 100
				context: shot) value - 112) abs < 0.000001.
	self
		assert: (build
				calculateStat: stat
				base: 100
				context: side) value
		equals: 100.
	shot combatMode: #pvp.
	self
		assert: ((build
				calculateStat: stat
				base: 100
				context: shot) value - 110) abs < 0.000001
]

{ #category : 'tests' }
CGTGBrandSetsTest >> testEveryBrandHasPiecesAndThreeThresholds [
	| catalog gearMod |
	catalog := ThatGameCatalog buildCatalog.
	gearMod := catalog named: 'Gear Mod' among: catalog socketInterfaces.
	self assert: catalog itemSets size >= 37.
	(catalog itemSets select: [ :set | set class == CGBrandSet ])
		do: [ :brand | 
			| pieces |
			pieces := catalog items select: [ :item | item setMembership == brand ].
			self
				assert: ((pieces collect: [ :piece | piece type label ]) asSet
						includesAll: #('Mask' 'Chest' 'Backpack' 'Gloves' 'Kneepads')).
			self
				assert: (brand pieceBonuses collect: #requiredPieces) asArray
				equals: #(1 2 3) ].
	#('Gila Guard Mask' 'Gila Guard Vest' 'Gila Guard Backpack')
		do: [ :label | 
			self
				assert: (self itemNamed: label in: catalog) sockets first interface
				identicalTo: gearMod ].
	self assert: (self itemNamed: 'Gila Guard Gloves' in: catalog) sockets isEmpty
]

{ #category : 'tests' }
CGTGBrandSetsTest >> testGadgetEfficiencyContributesToGadgetStats [
	| catalog build context gear |
	catalog := ThatGameCatalog buildCatalog.
	gear := #('Empress International Mask' 'Empress International Vest' 'Empress International Backpack')
			collect: [ :label | 
				(self itemNamed: label in: catalog)
					newInstanceUsing: (Random seed: 19)
					requests: #() ].
	build := CGGearSet equippedItems: gear.
	context := CGStatContext sourceItem: nil recipient: #player.
	self
		assert: (build
				calculateStat: (self statNamed: 'Gadget Tier' in: catalog)
				base: 0
				context: context) value
		equals: 3.
	self
		assert: (build
				calculateStat: (self statNamed: 'Gadget Efficiency' in: catalog)
				base: 0
				context: context) value
		equals: 0.08.
	self
		assert: ((build
				calculateStat: (self statNamed: 'Gadget Duration' in: catalog)
				base: 100
				context: context) value - 108) abs < 0.000001
]

{ #category : 'tests' }
CGTGBrandSetsTest >> testMixedBuildAppliesCumulativeBonusesByCombatMode [
	| catalog release items build pve pvp armour armourOnKill regenRate hazard core pveArmour pvpArmour |
	catalog := ThatGameCatalog buildCatalog.
	release := CGCatalogServer new publish: catalog.
	items := #('Badger Tuff Mask' 'Badger Tuff Vest' 'Gila Guard Backpack' 'Gila Guard Gloves' 'Gila Guard Kneepads')
			collect: [ :label | 
				release
					generateItem: (self itemNamed: label in: catalog)
					atLevel: 40
					tier: CGItemTier highEnd
					using: (Random seed: 19)
					requests: #() ].
	build := CGGearSet equippedItems: items catalogRelease: release.
	pve := CGStatContext sourceItem: nil recipient: #player.
	pvp := (CGStatContext sourceItem: nil recipient: #player)
			combatMode: #pvp;
			yourself.
	core := items sum: [ :item | item majorAttributeRolls first value magnitude ].
	armour := self statNamed: 'Armour' in: catalog.
	armourOnKill := self statNamed: 'Armour on Kill' in: catalog.
	regenRate := self statNamed: 'Armour Regeneration Rate' in: catalog.
	hazard := self statNamed: 'Hazard Protection' in: catalog.
	pveArmour := (build
			calculateStat: armour
			base: 1000
			context: pve) value.
	pvpArmour := (build
			calculateStat: armour
			base: 1000
			context: pvp) value.
	self assert: (pveArmour - ((1000 + core) * 1.05)) abs < 0.000001.
	self assert: (pvpArmour - ((1000 + core) * 1.07)) abs < 0.000001.
	self
		assert: (build
				calculateStat: armourOnKill
				base: 0
				context: pve) value
		equals: 0.10.
	self
		assert: (build
				calculateStat: armourOnKill
				base: 0
				context: pvp) value
		equals: 0.12.
	self
		assert: (build
				calculateStat: regenRate
				base: 0
				context: pve) value
		equals: 0.02.
	self
		assert: (build
				calculateStat: regenRate
				base: 0
				context: pvp) value
		equals: 0.01.
	self
		assert: (build
				calculateStat: hazard
				base: 0.99
				context: pvp) value
		equals: 1
]
