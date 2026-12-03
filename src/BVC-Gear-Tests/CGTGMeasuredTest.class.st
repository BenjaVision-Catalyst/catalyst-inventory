"
Verifies Measured damage groups, fire rates, and even and odd magazine boundaries.
"
Class {
	#name : 'CGTGMeasuredTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'running' }
CGTGMeasuredTest >> setUp [
	| beltSocket talent |
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	beltSocket := CGItemSocket
			interface: (catalog named: 'Ammunition Belt' among: catalog socketInterfaces).
	talent := catalog named: 'Perfectly Measured' among: catalog talents.
	catalog
		define: CGWeapon
		named: 'Test Perfectly Measured Weapon'
		configure: [ :definition | 
			definition
				type: (catalog named: 'Light Machine Gun' among: catalog itemTypes);
				talentSlots: {CGTalentSlot fixed: talent};
				sockets: {beltSocket} ].
	release := CGCatalogServer new publish: catalog
]

{ #category : 'support' }
CGTGMeasuredTest >> stat: aLabel base: aValue for: aContext in: aBuild [
	| attribute |
	attribute := catalog named: aLabel among: catalog attributes.
	^ aBuild
		calculateStat: (catalog statRuleFor: attribute)
		base: aValue
		context: aContext
]

{ #category : 'tests' }
CGTGMeasuredTest >> testEvenMagazineUsesTheTwoDamageGroups [
	| weapon build context |
	weapon := self
			weaponNamed: 'ACR'
			withTalent: 'Measured'
			damageRoll: 0.10.
	build := CGGearSet equippedItems: {weapon}.
	context := CGWeaponStatContext sourceItem: weapon recipient: #player.
	self
		assert: (self
				stat: 'Weapon Damage'
				base: 100
				for: context
				in: build) value
		closeTo: 110.
	#(#(30 85 750) #(16 85 750) #(15 143 492) #(1 143 492) #(0 110 600))
		do: [ :each | 
			context magazineCapacity: 30 remaining: each first.
			self
				assert: (self
						stat: 'Weapon Damage'
						base: 100
						for: context
						in: build) value
				closeTo: each second.
			self
				assert: (self
						stat: 'Rate of Fire'
						base: 600
						for: context
						in: build) value
				closeTo: each third ]
]

{ #category : 'tests' }
CGTGMeasuredTest >> testOnlyTheCarriedWeaponWithTheTalentUsesItsMagazine [
	| weapon other build context |
	weapon := self
			weaponNamed: 'ACR'
			withTalent: 'Measured'
			damageRoll: 0.
	other := self
			weaponNamed: 'ACR'
			withTalent: 'Near Sighted'
			damageRoll: 0.
	build := CGGearSet
			equippedItems: {weapon.
					other}.
	context := (CGWeaponStatContext sourceItem: other recipient: #player)
			magazineCapacity: 30 remaining: 15;
			yourself.
	self
		assert: (self
				stat: 'Weapon Damage'
				base: 100
				for: context
				in: build) value
		equals: 100.
	self
		assert: (self
				stat: 'Rate of Fire'
				base: 600
				for: context
				in: build) value
		equals: 600.
	context := CGStatContext sourceItem: weapon recipient: #player.
	self
		assert: (self
				stat: 'Weapon Damage'
				base: 100
				for: context
				in: build) value
		equals: 100.
	self
		assert: (self
				stat: 'Rate of Fire'
				base: 600
				for: context
				in: build) value
		equals: 600
]

{ #category : 'tests' }
CGTGMeasuredTest >> testPerfectVariantSkipsTheMiddleRoundAndComposesWithAnAttachment [
	| weapon build context damage topGroup bottomGroup |
	weapon := self
			weaponNamed: 'Test Perfectly Measured Weapon'
			withTalent: 'Perfectly Measured'
			damageRoll: 0.
	weapon
		fit: (catalog named: 'Nimble Link Belt' among: catalog modifications)
		in: weapon sockets first.
	build := CGGearSet equippedItems: {weapon}.
	context := CGWeaponStatContext sourceItem: weapon recipient: #player.
	topGroup := catalog named: 'Weapon Damage' among: catalog calculationGroups.
	bottomGroup := catalog
			named: 'Total Weapon Damage'
			among: catalog calculationGroups.
	context magazineCapacity: 31 remaining: 17.
	damage := self
			stat: 'Weapon Damage'
			base: 100
			for: context
			in: build.
	self assert: damage value closeTo: 70.
	self assert: damage contributions first group identicalTo: topGroup.
	self
		assert: (self
				stat: 'Rate of Fire'
				base: 600
				for: context
				in: build) value
		closeTo: 787.5.
	context magazineCapacity: 31 remaining: 16.
	self
		assert: (self
				stat: 'Weapon Damage'
				base: 100
				for: context
				in: build) value
		equals: 100.
	self
		assert: (self
				stat: 'Rate of Fire'
				base: 600
				for: context
				in: build) value
		closeTo: 630.
	context magazineCapacity: 31 remaining: 15.
	damage := self
			stat: 'Weapon Damage'
			base: 100
			for: context
			in: build.
	self assert: damage value closeTo: 138.
	self assert: damage contributions first group identicalTo: bottomGroup.
	self
		assert: (self
				stat: 'Rate of Fire'
				base: 600
				for: context
				in: build) value
		closeTo: 516.6
]

{ #category : 'support' }
CGTGMeasuredTest >> weaponNamed: aLabel withTalent: aTalentLabel damageRoll: aRoll [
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
					minimum: aRoll
					maximum: aRoll.
				CGTalentSelectionRequest slot: definition talentSlots first talent: talent}
]
