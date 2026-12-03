Class {
	#name : 'CGTGHeartbreakerTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGHeartbreakerTest >> damageOf: aWeapon statuses: statuses mode: mode in: aBuild catalog: aCatalog [
	| attribute context |
	attribute := aCatalog named: 'Weapon Damage' among: aCatalog attributes.
	context := CGWeaponStatContext sourceItem: aWeapon recipient: #wearer.
	context
		targetStatuses: statuses;
		combatMode: mode.
	^ (aBuild
		calculateStat: (aCatalog statRuleFor: attribute)
		base: 100
		context: context) value
]

{ #category : 'support' }
CGTGHeartbreakerTest >> hitFrom: weapon at: aTime mode: mode headshot: aHeadshot pulsed: pulsed [
	^ CGWeaponHitEvent
		confirmedFrom: weapon
		target: #enemy
		at: aTime
		facts: {#combatMode -> mode.
				#headshot -> aHeadshot.
				#targetPulsed -> pulsed.
				#wearerArmor
					-> (CGArmorSnapshot
							of: #wearer
							current: 900
							maximum: 1000)}
]

{ #category : 'support' }
CGTGHeartbreakerTest >> itemNamed: aLabel tier: aTier in: aCatalog [
	^ (aCatalog named: aLabel among: aCatalog items)
		newInstanceAtLevel: 100
		tier: aTier
		using: (Random seed: 42)
		requests: #()
]

{ #category : 'support' }
CGTGHeartbreakerTest >> pieces: suffixes in: aCatalog [
	^ suffixes
		collect: [ :suffix | 
			self
				itemNamed: 'Heartbreaker ' , suffix
				tier: CGItemTier gearSet
				in: aCatalog ]
]

{ #category : 'tests' }
CGTGHeartbreakerTest >> testHeadshotIssuesPulseAndOnlyConfirmedPulsedHitsGrantStacks [
	| catalog kit weapon other build headshot pulse followed hit armor baseline |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Vest' 'Gloves' 'Kneepads') in: catalog.
	weapon := self
			itemNamed: 'Police M4'
			tier: CGItemTier highEnd
			in: catalog.
	other := self
			itemNamed: 'Classic M60'
			tier: CGItemTier highEnd
			in: catalog.
	build := CGGearSet equippedItems: kit , {weapon} confirmedAt: 0.
	baseline := self
			damageOf: weapon
			statuses: #()
			mode: #pve
			in: build
			catalog: catalog.
	headshot := self
			hitFrom: weapon
			at: 1
			mode: #pve
			headshot: true
			pulsed: false.
	pulse := (build receiveConfirmedEvent: headshot) first.
	self assert: pulse kind equals: #applyStatus.
	self assert: pulse value identicalTo: #pulse.
	self assert: pulse target identicalTo: #enemy.
	self assert: pulse durationSeconds equals: 5.
	self assert: pulse event identicalTo: headshot.
	followed := CGStatusAppliedEvent
			confirmed: #pulse
			from: #wearer
			target: #enemy
			at: 1
			cause: pulse.
	self assert: (build receiveConfirmedEvent: followed) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: other
						at: 1
						mode: #pve
						headshot: true
						pulsed: true)) isEmpty.
	hit := self
			hitFrom: weapon
			at: 2
			mode: #pve
			headshot: false
			pulsed: true.
	armor := (build receiveConfirmedEvent: hit) first.
	self assert: armor kind equals: #refreshStackedBonusArmor.
	self assert: armor event identicalTo: hit.
	self assert: armor stackCount equals: 1.
	self assert: (armor addedArmorPoints closeTo: 10).
	self assert: (build receiveConfirmedEvent: (armor confirmedAt: 2)) isEmpty.
	self
		assert: ((self
				damageOf: weapon
				statuses: #(pulse)
				mode: #pve
				in: build
				catalog: catalog) closeTo: baseline * 1.011).
	self
		assert: ((self
				damageOf: weapon
				statuses: #(burn)
				mode: #pve
				in: build
				catalog: catalog) closeTo: baseline)
]

{ #category : 'tests' }
CGTGHeartbreakerTest >> testPieceBonusesUseTheWeaponTypeAndHandling [
	| catalog kit assault lmg sidearm build baseline context attribute |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Gloves' 'Kneepads') in: catalog.
	assault := self
			itemNamed: 'Police M4'
			tier: CGItemTier highEnd
			in: catalog.
	lmg := self
			itemNamed: 'Classic M60'
			tier: CGItemTier highEnd
			in: catalog.
	sidearm := self
			itemNamed: 'First Wave PF45'
			tier: CGItemTier highEnd
			in: catalog.
	build := CGGearSet
			equippedItems: kit
					, {assault.
							lmg.
							sidearm}
			confirmedAt: 0.
	baseline := CGGearSet
			equippedItems: {assault.
					lmg.
					sidearm}
			confirmedAt: 0.
	self
		assert: ((self
				damageOf: assault
				statuses: #()
				mode: #pve
				in: build
				catalog: catalog)
				closeTo: 15
						+ (self
								damageOf: assault
								statuses: #()
								mode: #pve
								in: baseline
								catalog: catalog)).
	self
		assert: ((self
				damageOf: lmg
				statuses: #()
				mode: #pve
				in: build
				catalog: catalog)
				closeTo: 15
						+ (self
								damageOf: lmg
								statuses: #()
								mode: #pve
								in: baseline
								catalog: catalog)).
	self
		assert: ((self
				damageOf: sidearm
				statuses: #()
				mode: #pve
				in: build
				catalog: catalog)
				closeTo: (self
						damageOf: sidearm
						statuses: #()
						mode: #pve
						in: baseline
						catalog: catalog)).
	context := CGWeaponStatContext sourceItem: assault recipient: #wearer.
	attribute := catalog named: 'Weapon Handling' among: catalog attributes.
	self
		assert: ((build
				calculateStat: (catalog statRuleFor: attribute)
				base: 0
				context: context) value closeTo: 0.15)
]

{ #category : 'tests' }
CGTGHeartbreakerTest >> testPvpStackCapIncludesTheChestAndExpiryClearsTheArmor [
	| catalog kit weapon build last capped expired baseline |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Vest' 'Mask' 'Backpack' 'Gloves' 'Kneepads') in: catalog.
	weapon := self
			itemNamed: 'Police M4'
			tier: CGItemTier highEnd
			in: catalog.
	build := CGGearSet equippedItems: kit , {weapon} confirmedAt: 0.
	baseline := self
			damageOf: weapon
			statuses: #()
			mode: #pvp
			in: build
			catalog: catalog.
	100
		timesRepeat: [ last := (build
					receiveConfirmedEvent: (self
							hitFrom: weapon
							at: 1
							mode: #pvp
							headshot: false
							pulsed: true)) first ].
	self assert: last stackCount equals: 100.
	self assert: (last armorCapacity closeTo: 1400).
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						at: 1
						mode: #pvp
						headshot: false
						pulsed: true)) isEmpty.
	self
		assert: ((self
				damageOf: weapon
				statuses: #(pulse)
				mode: #pvp
				in: build
				catalog: catalog) closeTo: baseline * 1.6).
	build equippedItems: kit allButFirst , {weapon} confirmedAt: 1.
	capped := (build receiveConfirmedTimeTickAt: 1) first.
	self assert: capped stackCount equals: 50.
	self assert: capped addedArmorPoints equals: 0.
	self
		assert: ((self
				damageOf: weapon
				statuses: #(pulse)
				mode: #pvp
				in: build
				catalog: catalog) closeTo: baseline * 1.3).
	expired := (build receiveConfirmedTimeTickAt: 6) first.
	self assert: expired kind equals: #removeStackedBonusArmor.
	self
		assert: ((self
				damageOf: weapon
				statuses: #(pulse)
				mode: #pvp
				in: build
				catalog: catalog) closeTo: baseline)
]

{ #category : 'tests' }
CGTGHeartbreakerTest >> testStacksDecayOnConfirmedTimeAndArmorClearsWhenTheSetIsBroken [
	| catalog kit weapon build armor reduced cleared baseline |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Backpack' 'Gloves' 'Kneepads') in: catalog.
	weapon := self
			itemNamed: 'Police M4'
			tier: CGItemTier highEnd
			in: catalog.
	build := CGGearSet equippedItems: kit , {weapon} confirmedAt: 0.
	baseline := self
			damageOf: weapon
			statuses: #()
			mode: #pve
			in: build
			catalog: catalog.
	3
		timesRepeat: [ armor := (build
					receiveConfirmedEvent: (self
							hitFrom: weapon
							at: 1
							mode: #pve
							headshot: false
							pulsed: true)) first ].
	self assert: armor stackCount equals: 3.
	self assert: (armor armorCapacity closeTo: 60).
	self assert: (armor addedArmorPoints closeTo: 20).
	reduced := (build receiveConfirmedTimeTickAt: 2) first.
	self assert: reduced stackCount equals: 1.
	self assert: (reduced armorCapacity closeTo: 20).
	self assert: reduced addedArmorPoints equals: 0.
	self assert: reduced durationSeconds equals: 4.
	build equippedItems: kit allButLast , {weapon} confirmedAt: 2.
	self
		assert: ((self
				damageOf: weapon
				statuses: #(pulse)
				mode: #pve
				in: build
				catalog: catalog) closeTo: baseline).
	cleared := (build receiveConfirmedTimeTickAt: 2) first.
	self assert: cleared kind equals: #removeStackedBonusArmor.
	self assert: cleared stackCount equals: 0.
	self assert: (build receiveConfirmedTimeTickAt: 3) isEmpty
]
