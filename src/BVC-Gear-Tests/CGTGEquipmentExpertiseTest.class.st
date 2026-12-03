Class {
	#name : 'CGTGEquipmentExpertiseTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests-ThatGame',
	#package : 'BVC-Gear-Tests',
	#tag : 'ThatGame'
}

{ #category : 'fixtures' }
CGTGEquipmentExpertiseTest >> damageFor: aWeapon in: aBuild catalog: catalog [
	| attribute context |
	attribute := catalog named: 'Weapon Damage' among: catalog attributes.
	context := CGWeaponStatContext sourceItem: aWeapon recipient: #owner.
	^ (aBuild
		calculateStat: (catalog statRuleFor: attribute)
		base: 100
		context: context) value
]

{ #category : 'fixtures' }
CGTGEquipmentExpertiseTest >> instance: definition tier: aTier [
	^ definition
		newInstanceAtLevel: 100
		tier: aTier
		using: (Random seed: 211)
		requests: #()
]

{ #category : 'tests' }
CGTGEquipmentExpertiseTest >> testAllWeaponsAndWearablesAuthorTheWorkbookExpertiseCap [
	| catalog weapons gear |
	catalog := ThatGameCatalog buildCatalog.
	weapons := catalog items select: #isWeapon.
	gear := catalog items select: #isGear.
	self assert: weapons size equals: 323.
	self assert: gear size equals: 410.
	self
		assert: (weapons , gear
				allSatisfy: [ :item | 
					item maximumExpertiseLevel = 30
						and: [ item type proficiencyTarget = 10
								and: [ (item expertiseFractionAtLevel: 0) = 0 ] ] ])
]

{ #category : 'tests' }
CGTGEquipmentExpertiseTest >> testArmorExpertiseUsesTheIndividualItemsBaseAndOnlyContributesWhileEquipped [
	| catalog definition first second other progression build |
	catalog := ThatGameCatalog buildCatalog.
	definition := catalog named: 'Virtuoso Mask' among: catalog items.
	first := self instance: definition tier: CGItemTier gearSet.
	second := self instance: definition tier: CGItemTier gearSet.
	other := self
			instance: (catalog named: 'Hotshot Mask' among: catalog items)
			tier: CGItemTier gearSet.
	progression := CGPlayerGearProgression atPlayerLevel: 100.
	build := CGGearSet
			equippedItems: {first.
					second.
					other}
			confirmedAt: 0.
	build playerProgression: progression.
	build
		receiveConfirmedEvent: (CGItemUseEvent
				confirmedFor: first
				amount: definition type proficiencyTarget
				at: 1).
	progression awardExpertiseLevel: 3 forDefinition: definition.
	self assert: (build armorExpertiseBonusFor: first base: 100) closeTo: 3.
	self assert: (build armorExpertiseBonusFor: second base: 200) closeTo: 6.
	self assert: (build armorExpertiseBonusFor: other base: 300) equals: 0.
	build
		equippedItems: {second.
				other}
		confirmedAt: 2.
	self assert: (build expertiseLevelFor: first) equals: 3.
	self assert: (build armorExpertiseBonusFor: first base: 100) equals: 0
]

{ #category : 'tests' }
CGTGEquipmentExpertiseTest >> testWeaponExpertiseAddsWithinTheOrdinaryGroupAcrossBothCarriedCopies [
	| catalog definition first second other progression build firstBase secondBase otherBase |
	catalog := ThatGameCatalog buildCatalog.
	definition := catalog named: 'Police M4' among: catalog items.
	first := self instance: definition tier: CGItemTier highEnd.
	second := self instance: definition tier: CGItemTier highEnd.
	other := self
			instance: (catalog named: 'Carbine 7' among: catalog items)
			tier: CGItemTier highEnd.
	progression := CGPlayerGearProgression atPlayerLevel: 100.
	build := CGGearSet
			equippedItems: {first.
					second.
					other}
			confirmedAt: 0.
	build playerProgression: progression.
	firstBase := self
			damageFor: first
			in: build
			catalog: catalog.
	secondBase := self
			damageFor: second
			in: build
			catalog: catalog.
	otherBase := self
			damageFor: other
			in: build
			catalog: catalog.
	build
		receiveConfirmedEvent: (CGItemUseEvent
				confirmedFor: first
				amount: definition type proficiencyTarget
				at: 1).
	progression awardExpertiseLevel: 4 forDefinition: definition.
	self
		assert: (self
				damageFor: first
				in: build
				catalog: catalog)
		closeTo: firstBase + 4.
	self
		assert: (self
				damageFor: second
				in: build
				catalog: catalog)
		closeTo: secondBase + 4.
	self
		assert: (self
				damageFor: other
				in: build
				catalog: catalog)
		closeTo: otherBase
]
