Class {
	#name : 'CGTGHotshotTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGHotshotTest >> damageIn: build using: weapon headshot: isHeadshot mode: mode catalog: catalog [
	^ self
		stat: 'Weapon Damage'
		base: 100
		for: weapon
		headshot: isHeadshot
		mode: mode
		in: build
		catalog: catalog
]

{ #category : 'support' }
CGTGHotshotTest >> hit: aWeapon at: aTime kill: defeated armor: current mode: mode [
	^ CGWeaponHitEvent
		confirmedFrom: aWeapon
		target: #enemy
		at: aTime
		facts: {#headshot -> true.
				#defeatedTarget -> defeated.
				#combatMode -> mode.
				#wearerArmor
					-> (CGArmorSnapshot
							of: #wearer
							current: current
							maximum: 1000)}
]

{ #category : 'support' }
CGTGHotshotTest >> item: aLabel tier: aTier in: aCatalog [
	^ (aCatalog named: aLabel among: aCatalog items)
		newInstanceAtLevel: 100
		tier: aTier
		using: (Random seed: 37)
		requests: #()
]

{ #category : 'support' }
CGTGHotshotTest >> miss: aWeapon at: aTime mode: mode [
	^ CGWeaponShotEvent
		confirmedFrom: aWeapon
		target: nil
		hit: false
		inCover: false
		at: aTime
		facts: {#combatMode -> mode}
]

{ #category : 'support' }
CGTGHotshotTest >> pieces: suffixes in: aCatalog [
	^ suffixes
		collect: [ :suffix | 
			self
				item: 'Hotshot ' , suffix
				tier: CGItemTier gearSet
				in: aCatalog ]
]

{ #category : 'support' }
CGTGHotshotTest >> resultFor: aLabel base: aValue weapon: aWeapon headshot: isHeadshot mode: mode in: aBuild catalog: aCatalog [
	| attribute context |
	attribute := aCatalog named: aLabel among: aCatalog attributes.
	context := CGWeaponStatContext sourceItem: aWeapon recipient: #wearer.
	context
		headshot: isHeadshot;
		combatMode: mode.
	^ aBuild
		calculateStat: (aCatalog statRuleFor: attribute)
		base: aValue
		context: context
]

{ #category : 'support' }
CGTGHotshotTest >> setBonusesFor: aLabel weapon: aWeapon mode: mode in: aBuild catalog: aCatalog [
	| result set |
	set := aCatalog named: 'Hotshot' among: aCatalog classifiedSets.
	result := self
			resultFor: aLabel
			base: 100
			weapon: aWeapon
			headshot: true
			mode: mode
			in: aBuild
			catalog: aCatalog.
	^ ((result contributions
		select: [ :contribution | set pieceBonuses identityIncludes: contribution source ])
		collect: #magnitude) asArray
]

{ #category : 'support' }
CGTGHotshotTest >> stat: aLabel base: aValue for: aWeapon headshot: isHeadshot mode: mode in: aBuild catalog: aCatalog [
	^ (self
		resultFor: aLabel
		base: aValue
		weapon: aWeapon
		headshot: isHeadshot
		mode: mode
		in: aBuild
		catalog: aCatalog) value
]

{ #category : 'tests' }
CGTGHotshotTest >> testHotshotStaticBonusesUseCanonicalWeaponTypeAndPvpRates [
	| catalog pieces weapon other build |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self pieces: #('Mask' 'Gloves' 'Kneepads') in: catalog.
	weapon := self
			item: 'Classic M44 Carbine'
			tier: CGItemTier highEnd
			in: catalog.
	other := self
			item: 'Police M4'
			tier: CGItemTier highEnd
			in: catalog.
	build := CGGearSet
			equippedItems: pieces
					, {weapon.
							other}
			confirmedAt: 0.
	self
		assert: (self
				setBonusesFor: 'Weapon Damage'
				weapon: weapon
				mode: #pve
				in: build
				catalog: catalog)
		equals: #(0.30).
	self
		assert: (self
				setBonusesFor: 'Weapon Damage'
				weapon: weapon
				mode: #pvp
				in: build
				catalog: catalog)
		equals: #(0.10).
	self
		assert: (self
				setBonusesFor: 'Weapon Damage'
				weapon: other
				mode: #pve
				in: build
				catalog: catalog) isEmpty.
	self
		assert: (self
				setBonusesFor: 'Headshot Damage'
				weapon: weapon
				mode: #pvp
				in: build
				catalog: catalog)
		equals: #(0.14).
	self
		assert: (self
				setBonusesFor: 'Weapon Handling'
				weapon: weapon
				mode: #pvp
				in: build
				catalog: catalog)
		equals: #(0.30)
]

{ #category : 'tests' }
CGTGHotshotTest >> testLuckyPreservesOneMissAndStandTallUsesThePvpArmorCap [
	| catalog kit weapon other build baseline effects grant body |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Vest' 'Backpack' 'Gloves') in: catalog.
	weapon := self
			item: 'Classic M44 Carbine'
			tier: CGItemTier highEnd
			in: catalog.
	other := self
			item: 'Police M4'
			tier: CGItemTier highEnd
			in: catalog.
	build := CGGearSet
			equippedItems: kit
					, {weapon.
							other}
			confirmedAt: 0.
	baseline := self
			damageIn: build
			using: weapon
			headshot: true
			mode: #pvp
			catalog: catalog.
	build
		receiveConfirmedEvent: (self
				hit: weapon
				at: 1
				kill: false
				armor: 1000
				mode: #pvp).
	self
		assert: (build
				receiveConfirmedEvent: (self
						miss: other
						at: 2
						mode: #pvp)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						miss: weapon
						at: 3
						mode: #pvp)) isEmpty.
	self
		assert: ((self
				damageIn: build
				using: weapon
				headshot: true
				mode: #pvp
				catalog: catalog) closeTo: baseline * 1.2).
	grant := (build
			receiveConfirmedEvent: (self
					hit: weapon
					at: 4
					kill: false
					armor: 1000
					mode: #pvp)) second.
	self assert: grant armorFraction equals: 0.06.
	self assert: grant armorCapFraction equals: 0.60.
	body := CGWeaponHitEvent
			confirmedFrom: weapon
			target: #enemy
			at: 5
			facts: {#combatMode -> #pvp.
					#headshot -> false}.
	effects := build receiveConfirmedEvent: body.
	self assert: effects first kind equals: #headacheProgress.
	self assert: effects first value equals: 0.
	effects := build
			receiveConfirmedEvent: (self
					hit: weapon
					at: 6
					kill: false
					armor: 1000
					mode: #pvp).
	self assert: effects size equals: 1.
	self assert: effects first value equals: 1
]

{ #category : 'tests' }
CGTGHotshotTest >> testPveHeadacheAwardsArmorAndAmmoDuringTheConfirmedCycle [
	| catalog kit weapon build baseline hit effects grant refill |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Vest' 'Gloves' 'Kneepads') in: catalog.
	weapon := self
			item: 'Classic M44 Carbine'
			tier: CGItemTier highEnd
			in: catalog.
	build := CGGearSet equippedItems: kit , {weapon} confirmedAt: 0.
	baseline := self
			damageIn: build
			using: weapon
			headshot: true
			mode: #pve
			catalog: catalog.
	hit := self
			hit: weapon
			at: 1
			kill: false
			armor: 930
			mode: #pve.
	effects := build receiveConfirmedEvent: hit.
	self assert: effects first kind equals: #headacheProgress.
	self assert: effects first value equals: 1.
	self assert: (build receiveConfirmedEvent: hit) isEmpty.
	self
		assert: ((self
				damageIn: build
				using: weapon
				headshot: true
				mode: #pve
				catalog: catalog) closeTo: baseline * 1.8).
	self
		assert: ((self
				damageIn: build
				using: weapon
				headshot: false
				mode: #pve
				catalog: catalog) closeTo: baseline).
	grant := (build
			receiveConfirmedEvent: (self
					hit: weapon
					at: 2
					kill: false
					armor: 930
					mode: #pve)) second.
	self assert: grant kind equals: #repairArmor.
	self assert: grant value equals: 70.
	self
		assert: ((self
				damageIn: build
				using: weapon
				headshot: true
				mode: #pve
				catalog: catalog) closeTo: baseline).
	refill := (build
			receiveConfirmedEvent: (self
					hit: weapon
					at: 3
					kill: false
					armor: 1000
					mode: #pve)) second.
	self assert: refill kind equals: #refillMagazine.
	self assert: refill target identicalTo: weapon.
	self assert: (build receiveConfirmedEvent: (refill confirmedAt: 3)) isEmpty.
	effects := build
			receiveConfirmedEvent: (self
					hit: weapon
					at: 4
					kill: false
					armor: 1000
					mode: #pve).
	self assert: effects size equals: 1.
	effects := build
			receiveConfirmedEvent: (self
					hit: weapon
					at: 5
					kill: true
					armor: 1000
					mode: #pve).
	grant := effects second.
	self assert: grant kind equals: #grantBonusArmor.
	self assert: grant armorFraction equals: 0.10.
	self assert: grant armorCapFraction equals: 1.
	self assert: grant durationSeconds isNil.
	self assert: effects third kind equals: #refillMagazine.
	self
		assert: ((self
				damageIn: build
				using: weapon
				headshot: true
				mode: #pve
				catalog: catalog) closeTo: baseline * 1.8)
]
