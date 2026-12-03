Class {
	#name : 'CGTGVirtuosoTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGVirtuosoTest >> damageFor: weapon mode: mode in: build catalog: catalog [
	^ (self
		result: 'Weapon Damage'
		base: 100
		for: weapon
		mode: mode
		in: build
		catalog: catalog) value
]

{ #category : 'support' }
CGTGVirtuosoTest >> effectsFor: event in: build catalog: catalog [
	| rule |
	rule := (catalog named: 'Symphony' among: catalog talents) gameplayRules first.
	^ (build receiveConfirmedEvent: event)
		select: [ :effect | effect rule == rule ]
]

{ #category : 'support' }
CGTGVirtuosoTest >> killWith: weapon metres: distance at: time mode: mode [
	^ CGWeaponHitEvent
		confirmedFrom: weapon
		target: #enemy
		at: time
		facts: {#defeatedTarget -> true.
				#distanceMetres -> distance.
				#attacker -> #wearer.
				#combatMode -> mode}
]

{ #category : 'support' }
CGTGVirtuosoTest >> pieces: suffixes in: catalog [
	^ suffixes
		collect: [ :suffix | 
			(catalog named: 'Virtuoso ' , suffix among: catalog items)
				newInstanceAtLevel: 100
				tier: CGItemTier gearSet
				using: (Random seed: 103)
				requests: #() ]
]

{ #category : 'support' }
CGTGVirtuosoTest >> result: label base: value for: weapon mode: mode in: build catalog: catalog [
	| attribute context |
	attribute := catalog named: label among: catalog attributes.
	context := CGWeaponStatContext sourceItem: weapon recipient: #wearer.
	context combatMode: mode.
	^ build
		calculateStat: (catalog statRuleFor: attribute)
		base: value
		context: context
]

{ #category : 'tests' }
CGTGVirtuosoTest >> testAlternatingInactiveRangeDefeatsTriggerCombinedSymphonyWithBothUpgrades [
	| catalog kit rifle lmg pistol build baseRifle baseLmg basePistol baseHeadshot effects |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Vest' 'Backpack' 'Gloves') in: catalog.
	rifle := self weapon: 'Classic M44 Carbine' in: catalog.
	lmg := self weapon: 'Classic M60' in: catalog.
	pistol := self weapon: 'First Wave PF45' in: catalog.
	build := CGGearSet
			equippedItems: kit
					, {rifle.
							lmg.
							pistol}
			confirmedAt: 0.
	baseRifle := self
			damageFor: rifle
			mode: #pve
			in: build
			catalog: catalog.
	baseLmg := self
			damageFor: lmg
			mode: #pve
			in: build
			catalog: catalog.
	basePistol := self
			damageFor: pistol
			mode: #pve
			in: build
			catalog: catalog.
	baseHeadshot := (self
			result: 'Headshot Damage'
			base: 0
			for: rifle
			mode: #pve
			in: build
			catalog: catalog) value.
	effects := self
			effectsFor: (self
					killWith: rifle
					metres: 25
					at: 1
					mode: #pve)
			in: build
			catalog: catalog.
	self assert: effects first value equals: #(close 1).
	self
		assert: ((self
				damageFor: rifle
				mode: #pve
				in: build
				catalog: catalog) closeTo: baseRifle + 80).
	self
		assert: ((self
				damageFor: pistol
				mode: #pve
				in: build
				catalog: catalog) closeTo: basePistol).
	effects := self
			effectsFor: (self
					killWith: lmg
					metres: 26
					at: 5
					mode: #pve)
			in: build
			catalog: catalog.
	self assert: effects first value equals: #(far 1).
	self assert: (effects second armorFraction closeTo: 0.25).
	effects := self
			effectsFor: (self
					killWith: lmg
					metres: 26
					at: 20
					mode: #pve)
			in: build
			catalog: catalog.
	self assert: effects first value equals: #(far 2).
	effects := self
			effectsFor: (self
					killWith: rifle
					metres: 25
					at: 35
					mode: #pve)
			in: build
			catalog: catalog.
	self assert: effects first value equals: #(combined 0).
	self assert: (effects second armorFraction closeTo: 0.375).
	self
		assert: ((self
				damageFor: rifle
				mode: #pve
				in: build
				catalog: catalog) closeTo: baseRifle + 120).
	self
		assert: ((self
				damageFor: pistol
				mode: #pve
				in: build
				catalog: catalog) closeTo: basePistol + 120).
	self
		assert: ((self
				damageFor: lmg
				mode: #pve
				in: build
				catalog: catalog) closeTo: baseLmg + 60).
	self
		assert: ((self
				result: 'Headshot Damage'
				base: 0
				for: rifle
				mode: #pve
				in: build
				catalog: catalog) value closeTo: baseHeadshot + 0.45).
	self
		assert: (self
				effectsFor: (self
						killWith: lmg
						metres: 26
						at: 36
						mode: #pve)
				in: build
				catalog: catalog) isEmpty.
	build receiveConfirmedTimeTickAt: 50.
	self
		assert: ((self
				damageFor: lmg
				mode: #pve
				in: build
				catalog: catalog) closeTo: baseLmg)
]

{ #category : 'tests' }
CGTGVirtuosoTest >> testPvpProfilesUseTheirOwnDurationArmorHeadshotAndWeaponRates [
	| catalog kit rifle shotgun build baseRifle baseShotgun baseHeadshot effects |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Gloves' 'Backpack' 'Kneepads') in: catalog.
	rifle := self weapon: 'Classic M44 Carbine' in: catalog.
	shotgun := self weapon: 'ACS-12' in: catalog.
	build := CGGearSet
			equippedItems: kit
					, {rifle.
							shotgun}
			confirmedAt: 0.
	baseRifle := self
			damageFor: rifle
			mode: #pvp
			in: build
			catalog: catalog.
	baseShotgun := self
			damageFor: shotgun
			mode: #pvp
			in: build
			catalog: catalog.
	baseHeadshot := (self
			result: 'Headshot Damage'
			base: 0
			for: rifle
			mode: #pvp
			in: build
			catalog: catalog) value.
	effects := self
			effectsFor: (self
					killWith: rifle
					metres: 25
					at: 1
					mode: #pvp)
			in: build
			catalog: catalog.
	self assert: effects first durationSeconds equals: 8.
	self
		assert: ((self
				damageFor: rifle
				mode: #pvp
				in: build
				catalog: catalog) closeTo: baseRifle + 38).
	self
		assert: ((self
				result: 'Headshot Damage'
				base: 0
				for: rifle
				mode: #pvp
				in: build
				catalog: catalog) value closeTo: baseHeadshot + 0.26).
	effects := self
			effectsFor: (self
					killWith: shotgun
					metres: 25.01
					at: 9
					mode: #pvp)
			in: build
			catalog: catalog.
	self assert: effects first value equals: #(far 2).
	self assert: effects second durationSeconds equals: 8.
	self assert: (effects second armorFraction closeTo: 0.30).
	self
		assert: ((self
				damageFor: shotgun
				mode: #pvp
				in: build
				catalog: catalog) closeTo: baseShotgun + 22)
]

{ #category : 'tests' }
CGTGVirtuosoTest >> testVirtuosoStaticBonusesReachHandlingCapacityAndWeaponDamage [
	| catalog kit weapon build set handling capacity damage |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Gloves' 'Kneepads') in: catalog.
	weapon := self weapon: 'Classic M60' in: catalog.
	set := catalog named: 'Virtuoso' among: catalog classifiedSets.
	build := CGGearSet equippedItems: kit , {weapon} confirmedAt: 0.
	handling := self
			result: 'Weapon Handling'
			base: 0
			for: weapon
			mode: #pve
			in: build
			catalog: catalog.
	capacity := self
			result: 'Magazine Capacity'
			base: 100
			for: weapon
			mode: #pve
			in: build
			catalog: catalog.
	damage := self
			result: 'Weapon Damage'
			base: 100
			for: weapon
			mode: #pve
			in: build
			catalog: catalog.
	{handling.
		capacity.
		damage}
		do: [ :result | 
			self
				assert: ((result contributions
						select: [ :entry | set pieceBonuses identityIncludes: entry source ])
						collect: #magnitude) asArray
				equals: #(0.15) ]
]

{ #category : 'support' }
CGTGVirtuosoTest >> weapon: label in: catalog [
	^ (catalog named: label among: catalog items)
		newInstanceAtLevel: 100
		tier: CGItemTier highEnd
		using: (Random seed: 103)
		requests: #()
]
