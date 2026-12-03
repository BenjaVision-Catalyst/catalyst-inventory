Class {
	#name : 'CGTGSpecializationCombatPerksTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests-ThatGame',
	#package : 'BVC-Gear-Tests',
	#tag : 'ThatGame'
}

{ #category : 'fixtures' }
CGTGSpecializationCombatPerksTest >> select: perks of: aLabel in: build catalog: catalog [
	| specialization |
	specialization := catalog named: aLabel among: catalog specializations.
	build
		selectSpecialization: specialization
		perks: (perks collect: [ :label | specialization perkNamed: label ])
		confirmedAt: 0
]

{ #category : 'fixtures' }
CGTGSpecializationCombatPerksTest >> stat: aLabel base: base weapon: aWeapon in: aBuild catalog: catalog [
	| attribute |
	attribute := catalog named: aLabel among: catalog attributes.
	^ (aBuild
		calculateStat: (catalog statRuleFor: attribute)
		base: base
		context: (CGWeaponStatContext sourceItem: aWeapon recipient: #owner)) value
]

{ #category : 'tests' }
CGTGSpecializationCombatPerksTest >> testArmorBreakRefillsOnlyMainWeaponsAndBurnsPveEnemiesWithinFiveMetres [
	| catalog primary secondary aux first second sidearm build effects event |
	catalog := ThatGameCatalog buildCatalog.
	primary := CGEquipmentSlot primary.
	secondary := CGEquipmentSlot secondary.
	aux := CGEquipmentSlot auxiliary.
	first := self weaponNamed: 'Police M4' in: catalog.
	second := self weaponNamed: 'Classic M60' in: catalog.
	sidearm := self weaponNamed: 'D50' in: catalog.
	build := CGGearSet
			equipmentSlots: {primary.
					secondary.
					aux}.
	self
		select: #('Crisis Response')
		of: 'Demolitionist'
		in: build
		catalog: catalog.
	build
		equip: first
		in: primary
		confirmedAt: 0.
	build
		equip: second
		in: secondary
		confirmedAt: 0.
	build
		equip: sidearm
		in: aux
		confirmedAt: 0.
	effects := build
			receiveConfirmedEvent: (CGArmorDepletedEvent
					confirmedFor: #owner
					maximumArmor: 100
					combatMode: #pve
					at: 1).
	self
		assert: (effects collect: #target) asArray
		equals: {first.
				second}.
	self assert: (effects allSatisfy: [ :effect | effect kind == #refillMagazine ]).
	build := CGGearSet equippedItems: #().
	self
		select: #('Fiery Response')
		of: 'Firewall'
		in: build
		catalog: catalog.
	event := (CGArmorDepletedEvent
			confirmedFor: #owner
			maximumArmor: 100
			combatMode: #pve
			at: 1)
			withNearbyEnemies: {#near -> 5.
					#far -> 6}.
	effects := build receiveConfirmedEvent: event.
	self assert: (effects collect: #target) asArray equals: #(near).
	self assert: effects first value equals: #burn.
	event := (CGArmorDepletedEvent
			confirmedFor: #owner
			maximumArmor: 100
			combatMode: #pvp
			at: 2) withNearbyEnemies: {#near -> 5}.
	self assertEmpty: (build receiveConfirmedEvent: event)
]

{ #category : 'tests' }
CGTGSpecializationCombatPerksTest >> testBarrageRefreshesWithoutStackingAndEmplacementNeedsOneSecondStationary [
	| catalog weapon build rate handling |
	catalog := ThatGameCatalog buildCatalog.
	weapon := self weaponNamed: 'Police M4' in: catalog.
	build := CGGearSet equippedItems: {weapon}.
	self
		select: #('Barrage' 'Emplacement')
		of: 'Gunner'
		in: build
		catalog: catalog.
	rate := self
			stat: 'Rate of Fire'
			base: 100
			weapon: weapon
			in: build
			catalog: catalog.
	handling := self
			stat: 'Weapon Handling'
			base: 0
			weapon: weapon
			in: build
			catalog: catalog.
	build
		receiveConfirmedEvent: (CGWeaponMovementEvent
				confirmedFrom: weapon
				mode: #stationary
				since: 0
				at: 0).
	self
		assert: (self
				stat: 'Weapon Handling'
				base: 0
				weapon: weapon
				in: build
				catalog: catalog)
		closeTo: handling.
	build receiveConfirmedTimeTickAt: 1.
	self
		assert: (self
				stat: 'Weapon Handling'
				base: 0
				weapon: weapon
				in: build
				catalog: catalog)
		closeTo: handling + 0.10.
	build
		receiveConfirmedEvent: (CGEnemyDefeatEvent
				confirmed: #enemyA
				at: 2
				nearby: nil
				facts: {#wearerDefeat -> true}
				cause: nil).
	self
		assert: (self
				stat: 'Rate of Fire'
				base: 100
				weapon: weapon
				in: build
				catalog: catalog)
		closeTo: rate * 1.05.
	build
		receiveConfirmedEvent: (CGWeaponMovementEvent
				confirmedFrom: weapon
				mode: #moving
				since: 3
				at: 3).
	self
		assert: (self
				stat: 'Weapon Handling'
				base: 0
				weapon: weapon
				in: build
				catalog: catalog)
		closeTo: handling.
	build
		receiveConfirmedEvent: (CGEnemyDefeatEvent
				confirmed: #enemyB
				at: 6
				nearby: nil
				facts: {#wearerDefeat -> true}
				cause: nil).
	build receiveConfirmedTimeTickAt: 10.
	self
		assert: (self
				stat: 'Rate of Fire'
				base: 100
				weapon: weapon
				in: build
				catalog: catalog)
		closeTo: rate * 1.05.
	build receiveConfirmedTimeTickAt: 11.
	self
		assert: (self
				stat: 'Rate of Fire'
				base: 100
				weapon: weapon
				in: build
				catalog: catalog)
		closeTo: rate
]

{ #category : 'tests' }
CGTGSpecializationCombatPerksTest >> testBracedForImpactUsesAConfirmedSixtySecondCooldownAndCausalConfirmation [
	| catalog build hit effect confirmation |
	catalog := ThatGameCatalog buildCatalog.
	build := CGGearSet equippedItems: #().
	self
		select: #('Braced for Impact')
		of: 'Demolitionist'
		in: build
		catalog: catalog.
	hit := CGIncomingExplosionEvent
			confirmedDamage: 200
			from: #explosion
			to: #owner
			at: 1.
	effect := (build receiveConfirmedEvent: hit) first.
	self assert: effect kind equals: #ignoreIncomingDamage.
	self assert: effect value equals: 200.
	self assert: effect event identicalTo: hit.
	confirmation := CGGameplayEvent
			confirmed: #incomingDamageIgnored
			source: #owner
			target: #owner
			at: 1
			cause: effect.
	self assertEmpty: (build receiveConfirmedEvent: confirmation).
	self
		assertEmpty: (build
				receiveConfirmedEvent: (CGIncomingExplosionEvent
						confirmedDamage: 10
						from: #explosion
						to: #owner
						at: 60)).
	self
		assert: (build
				receiveConfirmedEvent: (CGIncomingExplosionEvent
						confirmedDamage: 20
						from: #explosion
						to: #owner
						at: 61)) first value
		equals: 20
]

{ #category : 'tests' }
CGTGSpecializationCombatPerksTest >> testCouplerUsesEveryThirdConfirmedReloadAndIgnoresOtherWeapons [
	| catalog weapon foreign build speed |
	catalog := ThatGameCatalog buildCatalog.
	weapon := self weaponNamed: 'Police M4' in: catalog.
	foreign := self weaponNamed: 'Classic M60' in: catalog.
	build := CGGearSet equippedItems: {weapon}.
	self
		select: #('Coupler')
		of: 'Gunner'
		in: build
		catalog: catalog.
	speed := self
			stat: 'Reload Speed'
			base: 0
			weapon: weapon
			in: build
			catalog: catalog.
	build
		receiveConfirmedEvent: (CGWeaponReloadEvent
				confirmedFrom: weapon
				roundsBeforeReload: 1
				at: 1).
	build
		receiveConfirmedEvent: (CGWeaponReloadEvent
				confirmedFrom: foreign
				roundsBeforeReload: 1
				at: 2).
	self
		assert: (self
				stat: 'Reload Speed'
				base: 0
				weapon: weapon
				in: build
				catalog: catalog)
		closeTo: speed.
	build
		receiveConfirmedEvent: (CGWeaponReloadEvent
				confirmedFrom: weapon
				roundsBeforeReload: 1
				at: 3).
	self
		assert: (self
				stat: 'Reload Speed'
				base: 0
				weapon: weapon
				in: build
				catalog: catalog)
		closeTo: speed + 0.50.
	build
		receiveConfirmedEvent: (CGWeaponReloadEvent
				confirmedFrom: weapon
				roundsBeforeReload: 1
				at: 4).
	self
		assert: (self
				stat: 'Reload Speed'
				base: 0
				weapon: weapon
				in: build
				catalog: catalog)
		closeTo: speed
]

{ #category : 'fixtures' }
CGTGSpecializationCombatPerksTest >> weaponNamed: aLabel in: catalog [
	^ (catalog named: aLabel among: catalog items)
		newInstanceAtLevel: 100
		tier: CGItemTier highEnd
		using: (Random seed: 193)
		requests: #()
]
