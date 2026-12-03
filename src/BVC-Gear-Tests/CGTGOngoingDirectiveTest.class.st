Class {
	#name : 'CGTGOngoingDirectiveTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGOngoingDirectiveTest >> effectsFrom: anEvent in: build catalog: catalog [
	| rule |
	rule := (catalog named: 'Rules of Engagement' among: catalog talents)
			gameplayRules first.
	^ (build receiveConfirmedEvent: anEvent)
		select: [ :effect | effect rule == rule ]
]

{ #category : 'support' }
CGTGOngoingDirectiveTest >> hitFrom: aWeapon status: affected defeat: defeated at: aTime mode: aMode [
	^ CGWeaponHitEvent
		confirmedFrom: aWeapon
		target: #enemy
		at: aTime
		facts: {#targetStatusAffected -> affected.
				#defeatedTarget -> defeated.
				#combatMode -> aMode}
]

{ #category : 'support' }
CGTGOngoingDirectiveTest >> pieces: suffixes in: catalog [
	^ suffixes
		collect: [ :suffix | 
			(catalog named: 'Ongoing Directive ' , suffix among: catalog items)
				newInstanceAtLevel: 100
				tier: CGItemTier gearSet
				using: (Random seed: 59)
				requests: #() ]
]

{ #category : 'support' }
CGTGOngoingDirectiveTest >> stat: aLabel base: aValue mode: mode in: build catalog: catalog [
	| attribute context |
	attribute := catalog named: aLabel among: catalog attributes.
	context := CGStatContext sourceItem: nil recipient: #wearer.
	context combatMode: mode.
	^ (build
		calculateStat: (catalog statRuleFor: attribute)
		base: aValue
		context: context) value
]

{ #category : 'tests' }
CGTGOngoingDirectiveTest >> testAConfirmedMarkedWeaponDefeatConsumesTheMarkForAmmo [
	| catalog kit weapon wearer grant |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Gloves' 'Kneepads' 'Backpack') in: catalog.
	weapon := self weapon: 'Police M4' in: catalog.
	wearer := CGGearSet equippedItems: kit , {weapon} confirmedAt: 0.
	self
		effectsFrom: (self
				hitFrom: weapon
				status: true
				defeat: false
				at: 1
				mode: #pve)
		in: wearer
		catalog: catalog.
	grant := (self
			effectsFrom: (self
					hitFrom: weapon
					status: false
					defeat: true
					at: 2
					mode: #pve)
			in: wearer
			catalog: catalog) first.
	self assert: grant value damageFactor equals: 1.40.
	self
		assert: (self
				effectsFrom: (self
						hitFrom: weapon
						status: false
						defeat: true
						at: 3
						mode: #pve)
				in: wearer
				catalog: catalog) isEmpty
]

{ #category : 'tests' }
CGTGOngoingDirectiveTest >> testMarkExpiresWithoutRefreshingAndLethalStatusHitGrantsAmmo [
	| catalog kit weapon build effects grant |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Gloves' 'Kneepads' 'Vest') in: catalog.
	weapon := self weapon: 'Police M4' in: catalog.
	build := CGGearSet equippedItems: kit , {weapon} confirmedAt: 0.
	self
		assert: (self
				effectsFrom: (self
						hitFrom: weapon
						status: false
						defeat: false
						at: 1
						mode: #pve)
				in: build
				catalog: catalog) isEmpty.
	effects := self
			effectsFrom: (self
					hitFrom: weapon
					status: true
					defeat: false
					at: 2
					mode: #pve)
			in: build
			catalog: catalog.
	self assert: effects first kind equals: #ongoingDirectiveMarked.
	self assert: effects first value equals: 10.
	self
		assert: (self
				effectsFrom: (self
						hitFrom: weapon
						status: true
						defeat: false
						at: 10
						mode: #pve)
				in: build
				catalog: catalog) isEmpty.
	self
		assert: (self
				effectsFrom: (self
						hitFrom: weapon
						status: false
						defeat: true
						at: 12
						mode: #pve)
				in: build
				catalog: catalog) isEmpty.
	effects := self
			effectsFrom: (self
					hitFrom: weapon
					status: true
					defeat: true
					at: 13
					mode: #pve)
			in: build
			catalog: catalog.
	grant := effects first.
	self assert: grant kind equals: #grantSpecialAmmo.
	self assert: grant target identicalTo: weapon.
	self assert: grant rounds equals: 30.
	self assert: grant value damageFactor equals: 1.6.
	self
		assert: (self
				effectsFrom: (CGEnemyDefeatEvent
						confirmed: #enemy
						at: 13
						nearby: nil)
				in: build
				catalog: catalog) isEmpty
]

{ #category : 'tests' }
CGTGOngoingDirectiveTest >> testPartyAmmoUsesPartyMagazineAndAppliesDamageAndBleedInTheirBuild [
	| catalog kit weapon allyWeapon holder allyBuild recipients kill effects holderGrant partyGrant ammo shot shotEffects result base rule context hit bleed follow |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Gloves' 'Kneepads' 'Vest') in: catalog.
	weapon := self weapon: 'Police M4' in: catalog.
	allyWeapon := self weapon: 'ACS-12' in: catalog.
	holder := CGGearSet equippedItems: kit , {weapon} confirmedAt: 0.
	allyBuild := CGGearSet equippedItems: {allyWeapon} confirmedAt: 0.
	recipients := {CGPartyWeaponLoadout
				actor: #ally
				weapon: allyWeapon
				magazineCapacity: 19}.
	kill := CGWeaponHitEvent
			confirmedFrom: weapon
			target: #enemy
			at: 1
			facts: {#targetStatusAffected -> true.
					#defeatedTarget -> true.
					#magazineCapacity -> 42.
					#partyWeaponLoadouts -> recipients}.
	recipients at: 1 put: nil.
	effects := self
			effectsFrom: kill
			in: holder
			catalog: catalog.
	self assert: effects size equals: 2.
	holderGrant := effects first.
	partyGrant := effects second.
	self assert: holderGrant rounds equals: 42.
	self assert: holderGrant value damageFactor equals: 1.60.
	self assert: partyGrant target identicalTo: allyWeapon.
	self assert: partyGrant rounds equals: 9.
	ammo := partyGrant value.
	self assert: ammo damageFactor equals: 1.40.
	self
		assert: (holder receiveConfirmedEvent: (partyGrant confirmedAt: 1)) isEmpty.
	shot := CGWeaponShotEvent
			confirmedFrom: allyWeapon
			target: #second
			hit: true
			inCover: false
			at: 2
			facts: {#targetIsEnemy -> true.
					#hollowPointAmmo -> ammo}.
	shotEffects := allyBuild receiveConfirmedEvent: shot.
	self assert: shotEffects first kind equals: #modifyShotDamage.
	self assert: shotEffects first event identicalTo: shot.
	rule := catalog
			statRuleFor: (catalog named: 'Weapon Damage' among: catalog attributes).
	context := CGWeaponStatContext sourceItem: allyWeapon recipient: #ally.
	base := (allyBuild
			calculateStat: rule
			base: 100
			context: context) value.
	result := (allyBuild
			calculateStat: rule
			base: 100
			context: context
			applyingShotEffects: shotEffects) value.
	self assert: (result closeTo: base * 1.4).
	hit := CGWeaponHitEvent
			confirmedFrom: allyWeapon
			target: #second
			at: 2
			facts: {#hollowPointAmmo -> ammo}.
	bleed := (allyBuild receiveConfirmedEvent: hit)
			detect: [ :effect | effect kind == #applyStatus ].
	self assert: bleed event identicalTo: hit.
	self assert: bleed target identicalTo: #second.
	self assert: bleed value equals: #bleed.
	follow := CGStatusAppliedEvent
			confirmed: #bleed
			from: #ally
			target: #second
			at: 2
			cause: bleed.
	self assert: (allyBuild receiveConfirmedEvent: follow) isEmpty
]

{ #category : 'tests' }
CGTGOngoingDirectiveTest >> testPvpAmmoAndTraumaSpecialistUseTheirOwnValues [
	| catalog kit weapon allyWeapon wearer sent kill ammo |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Gloves' 'Vest' 'Backpack') in: catalog.
	weapon := self weapon: 'Police M4' in: catalog.
	allyWeapon := self weapon: 'ACS-12' in: catalog.
	wearer := CGGearSet equippedItems: kit , {weapon} confirmedAt: 0.
	kill := CGWeaponHitEvent
			confirmedFrom: weapon
			target: #enemy
			at: 1
			facts: {#targetStatusAffected -> true.
					#defeatedTarget -> true.
					#combatMode -> #pvp.
					#partyWeaponLoadouts
						-> {CGPartyWeaponLoadout
									actor: #ally
									weapon: allyWeapon
									magazineCapacity: 20}}.
	sent := self
			effectsFrom: kill
			in: wearer
			catalog: catalog.
	self assert: sent first value damageFactor equals: 1.38.
	ammo := sent second value.
	self assert: ammo damageFactor equals: 1.2.
	self assert: (ammo permitsCombatMode: #pvp).
	self deny: (ammo permitsCombatMode: #pve).
	self
		assert: ((self
				stat: 'Bleed Damage'
				base: 100
				mode: #pvp
				in: wearer
				catalog: catalog) closeTo: 150).
	self
		assert: ((self
				stat: 'Bleed Duration'
				base: 10
				mode: #pvp
				in: wearer
				catalog: catalog) closeTo: 12).
	self
		assert: ((self
				stat: 'Bleed Damage'
				base: 100
				mode: #pve
				in: wearer
				catalog: catalog) closeTo: 200).
	self
		assert: ((self
				stat: 'Bleed Duration'
				base: 10
				mode: #pve
				in: wearer
				catalog: catalog) closeTo: 15)
]

{ #category : 'support' }
CGTGOngoingDirectiveTest >> weapon: aLabel in: catalog [
	^ (catalog named: aLabel among: catalog items)
		newInstanceAtLevel: 100
		tier: CGItemTier highEnd
		using: (Random seed: 59)
		requests: #()
]
