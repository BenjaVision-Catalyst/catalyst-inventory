Class {
	#name : 'CGTGStrikersBattlegearTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGStrikersBattlegearTest >> damageOf: weapon mode: mode in: build catalog: catalog [
	^ (self
		result: 'Weapon Damage'
		base: 100
		for: weapon
		mode: mode
		in: build
		catalog: catalog) value
]

{ #category : 'support' }
CGTGStrikersBattlegearTest >> hitWith: weapon at: aTime mode: aMode [
	^ CGWeaponHitEvent
		confirmedFrom: weapon
		target: #enemy
		at: aTime
		facts: {#combatMode -> aMode}
]

{ #category : 'support' }
CGTGStrikersBattlegearTest >> pieces: suffixes in: catalog [
	^ suffixes
		collect: [ :suffix | 
			(catalog named: 'Striker''s Battlegear ' , suffix among: catalog items)
				newInstanceAtLevel: 100
				tier: CGItemTier gearSet
				using: (Random seed: 79)
				requests: #() ]
]

{ #category : 'support' }
CGTGStrikersBattlegearTest >> result: label base: amount for: weapon mode: mode in: build catalog: catalog [
	| attribute context |
	attribute := catalog named: label among: catalog attributes.
	context := CGWeaponStatContext sourceItem: weapon recipient: #wearer.
	context combatMode: mode.
	^ build
		calculateStat: (catalog statRuleFor: attribute)
		base: amount
		context: context
]

{ #category : 'tests' }
CGTGStrikersBattlegearTest >> testPveDecayChangesBandsAndTheBackpackUsesOneIndependentAmplifier [
	| catalog kit weapon foreign build base updates |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Vest' 'Backpack' 'Gloves') in: catalog.
	weapon := self weapon: 'Police M4' in: catalog.
	foreign := self weapon: 'ACS-12' in: catalog.
	build := CGGearSet equippedItems: kit , {weapon} confirmedAt: 0.
	base := self
			damageOf: weapon
			mode: #pve
			in: build
			catalog: catalog.
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitWith: foreign
						at: 1
						mode: #pve)) isEmpty.
	102
		timesRepeat: [ updates := build
					receiveConfirmedEvent: (self
							hitWith: weapon
							at: 1
							mode: #pve) ].
	self assert: updates first value equals: 102.
	self
		assert: ((self
				damageOf: weapon
				mode: #pve
				in: build
				catalog: catalog) closeTo: base * (1 + (0.009 * 102))).
	self assert: (build receiveConfirmedTimeTickAt: 2) first value equals: 99.
	self assert: (build receiveConfirmedTimeTickAt: 3) first value equals: 97.
	self assert: (build receiveConfirmedTimeTickAt: 27) first value equals: 49.
	self assert: (build receiveConfirmedTimeTickAt: 28) first value equals: 48.
	self assert: (build receiveConfirmedTimeTickAt: 90) first value equals: 0.
	self
		assert: ((self
				damageOf: weapon
				mode: #pve
				in: build
				catalog: catalog) closeTo: base)
]

{ #category : 'tests' }
CGTGStrikersBattlegearTest >> testPvpUsesItsOwnDecayAndShrinksTheCapWhenTheVestLeaves [
	| catalog kit weapon build base effect afterVest |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Vest' 'Backpack' 'Mask' 'Gloves' 'Kneepads') in: catalog.
	weapon := self weapon: 'Police M4' in: catalog.
	build := CGGearSet equippedItems: kit , {weapon} confirmedAt: 0.
	base := self
			damageOf: weapon
			mode: #pvp
			in: build
			catalog: catalog.
	200
		timesRepeat: [ effect := (build
					receiveConfirmedEvent: (self
							hitWith: weapon
							at: 1
							mode: #pvp)) first ].
	self assert: effect value equals: 200.
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitWith: weapon
						at: 1
						mode: #pvp)) isEmpty.
	self
		assert: ((self
				damageOf: weapon
				mode: #pvp
				in: build
				catalog: catalog) closeTo: base * 2).
	self assert: (build receiveConfirmedTimeTickAt: 2) first value equals: 195.
	build equippedItems: kit allButFirst , {weapon} confirmedAt: 2.
	self assert: (build receiveConfirmedTimeTickAt: 2) first value equals: 100.
	afterVest := CGGearSet equippedItems: kit allButFirst , {weapon} confirmedAt: 2.
	base := self
			damageOf: weapon
			mode: #pvp
			in: afterVest
			catalog: catalog.
	self
		assert: ((self
				damageOf: weapon
				mode: #pvp
				in: build
				catalog: catalog) closeTo: base * 1.5).
	self assert: (build receiveConfirmedTimeTickAt: 3) first value equals: 98
]

{ #category : 'tests' }
CGTGStrikersBattlegearTest >> testStaticPieceBonusesReachWeaponHandlingAndRateOfFireCalculations [
	| catalog kit weapon set build handling rate |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Gloves' 'Kneepads') in: catalog.
	weapon := self weapon: 'Police M4' in: catalog.
	set := catalog named: 'Striker''s Battlegear' among: catalog classifiedSets.
	build := CGGearSet equippedItems: kit , {weapon} confirmedAt: 0.
	handling := self
			result: 'Weapon Handling'
			base: 0
			for: weapon
			mode: #pve
			in: build
			catalog: catalog.
	rate := self
			result: 'Rate of Fire'
			base: 100
			for: weapon
			mode: #pve
			in: build
			catalog: catalog.
	{handling.
		rate}
		do: [ :result | 
			| bonuses |
			bonuses := result contributions
					select: [ :entry | set pieceBonuses identityIncludes: entry source ].
			self assert: (bonuses collect: #magnitude) asArray equals: #(0.15) ]
]

{ #category : 'support' }
CGTGStrikersBattlegearTest >> weapon: label in: catalog [
	^ (catalog named: label among: catalog items)
		newInstanceAtLevel: 100
		tier: CGItemTier highEnd
		using: (Random seed: 79)
		requests: #()
]
