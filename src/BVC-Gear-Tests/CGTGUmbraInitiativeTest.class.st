Class {
	#name : 'CGTGUmbraInitiativeTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGUmbraInitiativeTest >> cover: aPosition fighting: isFighting at: time mode: mode [
	^ CGCombatCoverEvent
		confirmedFor: #wearer
		state: aPosition
		allies: #()
		inCombat: isFighting
		premadeParty: false
		combatMode: mode
		at: time
]

{ #category : 'support' }
CGTGUmbraInitiativeTest >> pieces: suffixes in: catalog [
	^ suffixes
		collect: [ :suffix | 
			(catalog named: 'Umbra Initiative ' , suffix among: catalog items)
				newInstanceAtLevel: 100
				tier: CGItemTier gearSet
				using: (Random seed: 101)
				requests: #() ]
]

{ #category : 'support' }
CGTGUmbraInitiativeTest >> result: label base: value for: weapon inCover: inCover mode: mode in: build catalog: catalog [
	| attribute context |
	attribute := catalog named: label among: catalog attributes.
	context := CGWeaponStatContext sourceItem: weapon recipient: #wearer.
	context
		inCover: inCover;
		combatMode: mode.
	^ build
		calculateStat: (catalog statRuleFor: attribute)
		base: value
		context: context
]

{ #category : 'tests' }
CGTGUmbraInitiativeTest >> testPveBuildsArmorOutsideCoverAndUsesWeaponStacksOnlyOutsideCover [
	| catalog kit weapon build baseCritical baseRate effects |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Vest' 'Gloves' 'Kneepads') in: catalog.
	weapon := self weaponIn: catalog.
	build := CGGearSet equippedItems: kit , {weapon} confirmedAt: 0.
	baseCritical := (self
			result: 'Critical Hit Damage'
			base: 0
			for: weapon
			inCover: false
			mode: #pve
			in: build
			catalog: catalog) value.
	baseRate := (self
			result: 'Rate of Fire'
			base: 100
			for: weapon
			inCover: false
			mode: #pve
			in: build
			catalog: catalog) value.
	build
		receiveConfirmedEvent: (self
				cover: #exposed
				fighting: true
				at: 1
				mode: #pve).
	effects := build
			receiveConfirmedEvent: (self
					cover: #inCover
					fighting: true
					at: 3
					mode: #pve).
	self assert: effects first value equals: #(20 0).
	effects := build receiveConfirmedTimeTickAt: 4.
	self assert: effects first value equals: #(10 20).
	self assert: effects second kind equals: #restoreArmor.
	self assert: effects second target identicalTo: #wearer.
	self assert: (effects second value closeTo: 0.08).
	self
		assert: ((self
				result: 'Critical Hit Damage'
				base: 0
				for: weapon
				inCover: true
				mode: #pve
				in: build
				catalog: catalog) value closeTo: baseCritical).
	effects := build
			receiveConfirmedEvent: (self
					cover: #exposed
					fighting: true
					at: 5
					mode: #pve).
	self assert: effects first value equals: #(0 40).
	build
		receiveConfirmedEvent: (CGWearerMovementEvent
				confirmedFor: #wearer
				sprinting: true
				at: 5).
	self assert: (build receiveConfirmedTimeTickAt: 6) first value equals: #(10 39).
	self
		assert: ((self
				result: 'Critical Hit Damage'
				base: 0
				for: weapon
				inCover: false
				mode: #pve
				in: build
				catalog: catalog) value closeTo: baseCritical + 0.468).
	self
		assert: ((self
				result: 'Rate of Fire'
				base: 100
				for: weapon
				inCover: false
				mode: #pve
				in: build
				catalog: catalog) value closeTo: baseRate + 15.6).
	self
		assert: ((self
				result: 'Critical Hit Damage'
				base: 0
				for: weapon
				inCover: true
				mode: #pve
				in: build
				catalog: catalog) value closeTo: baseCritical)
]

{ #category : 'tests' }
CGTGUmbraInitiativeTest >> testPvpUsesBackpackCapAndDistinctMovementDecayAndArmorRepairRates [
	| catalog kit weapon build base effects |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Backpack' 'Gloves' 'Kneepads') in: catalog.
	weapon := self weaponIn: catalog.
	build := CGGearSet equippedItems: kit , {weapon} confirmedAt: 0.
	base := (self
			result: 'Critical Hit Damage'
			base: 0
			for: weapon
			inCover: false
			mode: #pvp
			in: build
			catalog: catalog) value.
	build
		receiveConfirmedEvent: (self
				cover: #exposed
				fighting: true
				at: 100
				mode: #pvp).
	effects := build
			receiveConfirmedEvent: (self
					cover: #inCover
					fighting: true
					at: 106
					mode: #pvp).
	self assert: effects first value equals: #(100 0).
	effects := build receiveConfirmedTimeTickAt: 107.
	self assert: effects first value equals: #(90 10).
	self assert: (effects second value closeTo: 0.04).
	effects := build
			receiveConfirmedEvent: (self
					cover: #exposed
					fighting: true
					at: 110
					mode: #pvp).
	self assert: effects first value equals: #(60 40).
	self
		assert: (build receiveConfirmedTimeTickAt: 111) first value
		equals: #(80 30).
	build
		receiveConfirmedEvent: (CGWearerMovementEvent
				confirmedFor: #wearer
				sprinting: true
				at: 111).
	self
		assert: (build receiveConfirmedTimeTickAt: 112) first value
		equals: #(100 25).
	self
		assert: ((self
				result: 'Critical Hit Damage'
				base: 0
				for: weapon
				inCover: false
				mode: #pvp
				in: build
				catalog: catalog) value closeTo: base + 0.125)
]

{ #category : 'tests' }
CGTGUmbraInitiativeTest >> testStaticUmbraBonusesApplyToCriticalChanceAndReloadSpeed [
	| catalog kit weapon build set chance reload |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Gloves' 'Kneepads') in: catalog.
	weapon := self weaponIn: catalog.
	set := catalog named: 'Umbra Initiative' among: catalog classifiedSets.
	build := CGGearSet equippedItems: kit , {weapon} confirmedAt: 0.
	chance := self
			result: 'Critical Hit Chance'
			base: 0
			for: weapon
			inCover: false
			mode: #pve
			in: build
			catalog: catalog.
	reload := self
			result: 'Reload Speed'
			base: 0
			for: weapon
			inCover: false
			mode: #pve
			in: build
			catalog: catalog.
	self
		assert: ((chance contributions
				select: [ :entry | set pieceBonuses identityIncludes: entry source ])
				collect: #magnitude) asArray
		equals: #(0.15).
	self
		assert: ((reload contributions
				select: [ :entry | set pieceBonuses identityIncludes: entry source ])
				collect: #magnitude) asArray
		equals: #(0.30)
]

{ #category : 'support' }
CGTGUmbraInitiativeTest >> weaponIn: catalog [
	^ (catalog named: 'Police M4' among: catalog items)
		newInstanceAtLevel: 100
		tier: CGItemTier highEnd
		using: (Random seed: 101)
		requests: #()
]
