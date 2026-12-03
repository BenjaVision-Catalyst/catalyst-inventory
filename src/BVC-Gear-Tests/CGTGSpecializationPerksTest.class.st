Class {
	#name : 'CGTGSpecializationPerksTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests-ThatGame',
	#package : 'BVC-Gear-Tests',
	#tag : 'ThatGame'
}

{ #category : 'fixtures' }
CGTGSpecializationPerksTest >> instance: definition [
	^ definition
		newInstanceAtLevel: 100
		tier: CGItemTier highEnd
		using: (Random seed: 167)
		requests: #()
]

{ #category : 'fixtures' }
CGTGSpecializationPerksTest >> stat: aLabel base: base context: aContext build: build catalog: catalog [
	| attribute |
	attribute := catalog named: aLabel among: catalog attributes.
	^ (build
		calculateStat: (catalog statRuleFor: attribute)
		base: base
		context: aContext) value
]

{ #category : 'tests' }
CGTGSpecializationPerksTest >> testCrunchTimeContributesOnlyWhileTheStatContextIsInCover [
	| catalog survivalist gadget build context |
	catalog := ThatGameCatalog buildCatalog.
	survivalist := catalog named: 'Survivalist' among: catalog specializations.
	gadget := self instance: (catalog named: 'Mender Seeker' among: catalog items).
	build := CGGearSet equippedItems: #().
	build
		selectSpecialization: survivalist
		perks: {survivalist perkNamed: 'Crunch Time'}
		confirmedAt: 0.
	build equippedItems: {gadget} confirmedAt: 0.
	context := CGGadgetStatContext
			sourceItem: gadget
			recipient: #owner
			effectiveTier: 0.
	context inCover: true.
	self
		assert: (self
				stat: 'Gadget Haste'
				base: 0
				context: context
				build: build
				catalog: catalog)
		closeTo: 0.10.
	context inCover: false.
	self
		assert: (self
				stat: 'Gadget Haste'
				base: 0
				context: context
				build: build
				catalog: catalog)
		equals: 0
]

{ #category : 'tests' }
CGTGSpecializationPerksTest >> testEncounterRejectsASelectionFromADifferentCatalogRelease [
	| first second release build local foreign |
	first := ThatGameCatalog buildCatalog.
	second := ThatGameCatalog buildCatalog.
	release := CGCatalogRelease catalog: first after: nil.
	build := CGGearSet equippedItems: #() catalogRelease: release.
	local := first named: 'Technician' among: first specializations.
	foreign := second named: 'Technician' among: second specializations.
	build
		selectSpecialization: local
		perks: {local perkNamed: 'Amped'}
		confirmedAt: 0.
	self
		should: [ build
				selectSpecialization: foreign
				perks: {foreign perkNamed: 'Amped'}
				confirmedAt: 1 ]
		raise: Error.
	self assert: build activeSpecialization identicalTo: local.
	self
		assert: build activeSpecializationPerks first
		identicalTo: (local perkNamed: 'Amped').
	self
		should: [ build activeSpecializationPerks first category: #talent ]
		raise: Error
]

{ #category : 'tests' }
CGTGSpecializationPerksTest >> testEveryPerkAndEquipmentRewardBelongsToTheCatalog [
	| catalog definitions shared |
	catalog := ThatGameCatalog buildCatalog.
	definitions := IdentitySet
			withAll: (catalog specializations flatCollect: #perks).
	self assert: definitions size equals: 100.
	self assert: (definitions count: [ :perk | perk reward notNil ]) equals: 42.
	self
		assert: ((catalog items select: #isGrenade)
				collect: [ :grenade | grenade label asString ]) asSet
		equals: #('Flashbang Grenade' 'Incendiary Grenade' 'EMP Grenade' 'Riot Foam Grenade' 'Fragmentation Grenade' 'Cluster Grenade')
				asSet.
	shared := catalog specializations first perkNamed: 'Vital Protection'.
	catalog specializations
		do: [ :specialization | 
			| owned |
			self
				assert: (specialization perkNamed: 'Vital Protection')
				identicalTo: shared.
			owned := specialization perks select: [ :perk | perk reward notNil ].
			self assert: owned size equals: 7.
			owned
				do: [ :perk | 
					self assert: (catalog includesItem: perk reward).
					self assert: perk reward requiredSpecialization identicalTo: specialization ] ]
]

{ #category : 'tests' }
CGTGSpecializationPerksTest >> testPrerequisitesAndExclusivePerksRejectInvalidSelectionWithoutChangingTheBuild [
	| catalog sharpshooter technician scope rifle cpu diagnostics build |
	catalog := ThatGameCatalog buildCatalog.
	sharpshooter := catalog named: 'Sharpshooter' among: catalog specializations.
	technician := catalog named: 'Technician' among: catalog specializations.
	scope := sharpshooter perkNamed: 'Digital Scope'.
	rifle := sharpshooter perkNamed: 'This is my Rifle'.
	cpu := technician perkNamed: 'Overclocked CPU'.
	diagnostics := technician perkNamed: 'Enhanced Diagnostics'.
	build := CGGearSet equippedItems: #().
	self assert: scope prerequisites first identicalTo: rifle.
	self
		should: [ build
				selectSpecialization: sharpshooter
				perks: {scope}
				confirmedAt: 0 ]
		raise: Error.
	self assert: build activeSpecialization isNil.
	build
		selectSpecialization: sharpshooter
		perks: {scope.
				rifle}
		confirmedAt: 1.
	self
		should: [ build
				selectSpecialization: technician
				perks: {cpu.
						diagnostics}
				confirmedAt: 2 ]
		raise: Error.
	self
		should: [ build
				selectSpecialization: technician
				perks: {scope}
				confirmedAt: 2 ]
		raise: Error.
	self assert: build activeSpecialization identicalTo: sharpshooter.
	self
		assert: build activeSpecializationPerks asSet
		equals: {scope.
				rifle} asSet.
	self assert: build confirmedServerTime equals: 1
]

{ #category : 'tests' }
CGTGSpecializationPerksTest >> testSelectedWeaponPerksUseTheirOwnScopesAndSignatureAmplifier [
	| catalog gunner primary signature build normalContext signatureContext normalBase signatureBase |
	catalog := ThatGameCatalog buildCatalog.
	gunner := catalog named: 'Gunner' among: catalog specializations.
	signature := self instance: gunner signatureWeapon.
	primary := self instance: (catalog named: 'Police M4' among: catalog items).
	build := CGGearSet
			equippedItems: {primary.
					signature}.
	build selectSpecialization: gunner confirmedAt: 0.
	normalContext := CGWeaponStatContext sourceItem: primary recipient: #owner.
	signatureContext := CGWeaponStatContext sourceItem: signature recipient: #owner.
	normalBase := self
			stat: 'Weapon Damage'
			base: 100
			context: normalContext
			build: build
			catalog: catalog.
	signatureBase := self
			stat: 'Weapon Damage'
			base: 100
			context: signatureContext
			build: build
			catalog: catalog.
	build
		selectSpecialization: gunner
		perks: {gunner perkNamed: 'E.M.I.'.
				gunner perkNamed: 'Signature Weapon Damage'}
		confirmedAt: 1.
	self
		assert: (self
				stat: 'Weapon Damage'
				base: 100
				context: normalContext
				build: build
				catalog: catalog)
		closeTo: normalBase + 15.
	self
		assert: (self
				stat: 'Weapon Damage'
				base: 100
				context: signatureContext
				build: build
				catalog: catalog)
		closeTo: signatureBase * 1.40.
	signatureContext combatMode: #pvp.
	self
		assert: (self
				stat: 'Weapon Damage'
				base: 100
				context: signatureContext
				build: build
				catalog: catalog)
		closeTo: signatureBase
]

{ #category : 'tests' }
CGTGSpecializationPerksTest >> testSignatureWeaponsPublishFixedCombatProfiles [
	| catalog crossbow launcher |
	catalog := (CGCatalogServer new publish: ThatGameCatalog buildCatalog) catalog.
	#(#('Demolitionist' 3 grenade) #('Firewall' 50 fuel) #('Gunner' 40 round) #('Sharpshooter' 2 round) #('Survivalist' 2 bolt) #('Technician' 6 missile))
		do: [ :entry | 
			| specialization weapon profile instance |
			specialization := catalog named: entry first among: catalog specializations.
			weapon := specialization signatureWeapon.
			self assert: weapon requiredSpecialization identicalTo: specialization.
			profile := weapon profile.
			self assert: profile isCatalogSealed.
			self assert: profile ammoPerGrant equals: entry second.
			self assert: profile ammoUnit equals: entry third.
			self assert: profile reserveCapacity equals: entry second * 2.
			self assert: profile damagePerGrant equals: 3000000.
			instance := weapon newInstance.
			{'Weapon Damage' -> profile damagePerAmmoUnit.
				'Rate of Fire' -> profile rateOfFire.
				'Reload Time' -> profile reloadTime.
				'Magazine Capacity' -> profile magazineCapacity}
				do: [ :expected | 
					| attribute value |
					attribute := catalog named: expected key among: catalog attributes.
					value := instance fixedAttributes
							detect: [ :each | each attribute == attribute ].
					self assert: value magnitude equals: expected value ] ].
	crossbow := catalog named: 'Crossbow' among: catalog items.
	self assert: crossbow profile directDamage equals: 500000.
	self assert: crossbow profile detonationDamage equals: 1000000.
	self should: [ crossbow profile ammoPerGrant: 3 ] raise: Error.
	launcher := catalog named: 'P-017 Launcher' among: catalog items.
	self assert: launcher roundsPerTrigger equals: 6
]
