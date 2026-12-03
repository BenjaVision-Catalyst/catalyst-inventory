Class {
	#name : 'CGTGTippingScalesTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGTippingScalesTest >> pieces: suffixes in: catalog [
	^ suffixes
		collect: [ :suffix | 
			(catalog named: 'Tipping Scales ' , suffix among: catalog items)
				newInstanceAtLevel: 100
				tier: CGItemTier gearSet
				using: (Random seed: 89)
				requests: #() ]
]

{ #category : 'support' }
CGTGTippingScalesTest >> result: label base: amount for: weapon mode: mode in: build catalog: catalog [
	| attribute context |
	attribute := catalog named: label among: catalog attributes.
	context := CGWeaponStatContext sourceItem: weapon recipient: #wearer.
	context combatMode: mode.
	^ build
		calculateStat: (catalog statRuleFor: attribute)
		base: amount
		context: context
]

{ #category : 'support' }
CGTGTippingScalesTest >> shotFrom: weapon at: time mode: mode [
	^ CGWeaponShotEvent
		confirmedFrom: weapon
		target: nil
		hit: false
		inCover: false
		at: time
		facts: {#combatMode -> mode}
]

{ #category : 'tests' }
CGTGTippingScalesTest >> testPveShootingBuildsStacksAndSuppressedEnemiesPauseDecayUntilTheLastLeaves [
	| catalog kit weapon build base effects |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Vest' 'Backpack' 'Gloves') in: catalog.
	weapon := self weapon: 'Classic M60' in: catalog.
	build := CGGearSet equippedItems: kit , {weapon} confirmedAt: 0.
	base := (self
			result: 'Critical Hit Damage'
			base: 0
			for: weapon
			mode: #pve
			in: build
			catalog: catalog) value.
	76
		timesRepeat: [ effects := build
					receiveConfirmedEvent: (self
							shotFrom: weapon
							at: 1
							mode: #pve) ].
	self assert: effects isEmpty.
	self
		assert: ((self
				result: 'Critical Hit Damage'
				base: 0
				for: weapon
				mode: #pve
				in: build
				catalog: catalog) value closeTo: base + 6).
	build
		receiveConfirmedEvent: (CGWeaponSuppressionEvent
				confirmedFrom: weapon
				target: #first
				previouslySuppressed: false
				at: 1.5).
	build
		receiveConfirmedEvent: (CGWeaponSuppressionEvent
				confirmedFrom: weapon
				target: #second
				previouslySuppressed: false
				at: 2).
	self assert: (build receiveConfirmedTimeTickAt: 20) isEmpty.
	build
		receiveConfirmedEvent: (CGWeaponSuppressionEvent confirmedEndedFor: #first at: 21).
	self assert: (build receiveConfirmedTimeTickAt: 22) isEmpty.
	build
		receiveConfirmedEvent: (CGEnemyDefeatEvent
				confirmed: #second
				at: 23
				nearby: nil).
	self assert: (build receiveConfirmedTimeTickAt: 23.9) isEmpty.
	self assert: (build receiveConfirmedTimeTickAt: 24) first value equals: 69
]

{ #category : 'tests' }
CGTGTippingScalesTest >> testPvpAgentSuppressionDoesNotPauseDecayAndConfirmedAiSuppressionDoes [
	| catalog kit weapon build base effects |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Vest' 'Backpack' 'Gloves') in: catalog.
	weapon := self weapon: 'Classic M60' in: catalog.
	build := CGGearSet equippedItems: kit , {weapon} confirmedAt: 0.
	base := (self
			result: 'Critical Hit Damage'
			base: 0
			for: weapon
			mode: #pvp
			in: build
			catalog: catalog) value.
	60
		timesRepeat: [ effects := build
					receiveConfirmedEvent: (self
							shotFrom: weapon
							at: 1
							mode: #pvp) ].
	self assert: effects first value equals: 60.
	self
		assert: ((self
				result: 'Critical Hit Damage'
				base: 0
				for: weapon
				mode: #pvp
				in: build
				catalog: catalog) value closeTo: base + 1.8).
	build
		receiveConfirmedEvent: (CGWeaponSuppressionEvent
				confirmedFrom: weapon
				target: #agent
				previouslySuppressed: false
				playerControlled: true
				at: 1.5).
	self assert: (build receiveConfirmedTimeTickAt: 2) first value equals: 56.
	build
		receiveConfirmedEvent: (CGWeaponSuppressionEvent
				confirmedFrom: weapon
				target: #npc
				previouslySuppressed: false
				playerControlled: false
				at: 2.5).
	self assert: (build receiveConfirmedTimeTickAt: 9) isEmpty.
	build
		receiveConfirmedEvent: (CGGameplayEvent
				confirmed: #combatEnded
				source: #wearer
				target: nil
				at: 10).
	self assert: (build receiveConfirmedTimeTickAt: 11) first value equals: 52
]

{ #category : 'tests' }
CGTGTippingScalesTest >> testTippingScalesIncreasesMagazineCapacityAndOnlyLmgDamage [
	| catalog kit lmg rifle set build capacity damage |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Gloves' 'Kneepads') in: catalog.
	lmg := self weapon: 'Classic M60' in: catalog.
	rifle := self weapon: 'Police M4' in: catalog.
	set := catalog named: 'Tipping Scales' among: catalog classifiedSets.
	build := CGGearSet
			equippedItems: kit
					, {lmg.
							rifle}
			confirmedAt: 0.
	capacity := self
			result: 'Magazine Capacity'
			base: 100
			for: rifle
			mode: #pve
			in: build
			catalog: catalog.
	damage := self
			result: 'Weapon Damage'
			base: 100
			for: lmg
			mode: #pve
			in: build
			catalog: catalog.
	{capacity.
		damage}
		do: [ :result | 
			| bonus |
			bonus := result contributions
					select: [ :entry | set pieceBonuses identityIncludes: entry source ].
			self assert: (bonus collect: #magnitude) asArray equals: #(0.30) ].
	damage := self
			result: 'Weapon Damage'
			base: 100
			for: rifle
			mode: #pve
			in: build
			catalog: catalog.
	self
		deny: (damage contributions
				anySatisfy: [ :entry | set pieceBonuses identityIncludes: entry source ])
]

{ #category : 'support' }
CGTGTippingScalesTest >> weapon: label in: catalog [
	^ (catalog named: label among: catalog items)
		newInstanceAtLevel: 100
		tier: CGItemTier highEnd
		using: (Random seed: 89)
		requests: #()
]
