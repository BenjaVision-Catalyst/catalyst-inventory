Class {
	#name : 'CGTGOrtizExuroTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGOrtizExuroTest >> burnFrom: source target: target at: time mode: mode nearby: nearby cause: cause [
	^ CGStatusAppliedEvent
		confirmed: #burn
		from: source
		target: target
		duration: 6
		nearbyEnemies: nearby
		combatMode: mode
		at: time
		cause: cause
]

{ #category : 'support' }
CGTGOrtizExuroTest >> gadget: aLabel in: catalog [
	^ (catalog named: aLabel among: catalog items)
		newInstanceUsing: (Random seed: 61)
		requests: #()
]

{ #category : 'support' }
CGTGOrtizExuroTest >> pieces: suffixes in: catalog [
	^ suffixes
		collect: [ :suffix | 
			(catalog named: 'Ortiz: Exuro ' , suffix among: catalog items)
				newInstanceAtLevel: 100
				tier: CGItemTier gearSet
				using: (Random seed: 61)
				requests: #() ]
]

{ #category : 'support' }
CGTGOrtizExuroTest >> stat: aLabel base: value for: item in: build catalog: catalog [
	| attribute context |
	attribute := catalog named: aLabel among: catalog attributes.
	context := CGStatContext sourceItem: item recipient: #wearer.
	^ (build
		calculateStat: (catalog statRuleFor: attribute)
		base: value
		context: context) value
]

{ #category : 'tests' }
CGTGOrtizExuroTest >> testOnlyIncineratorGetsThePrototypeAndDetonatesOnceWhenDisabled [
	| catalog kit turret other build deployed configured disabled detonation |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Gloves' 'Kneepads' 'Vest') in: catalog.
	turret := self gadget: 'Incinerator Turret' in: catalog.
	other := self gadget: 'Assault Turret' in: catalog.
	build := CGGearSet
			equippedItems: kit
					, {turret.
							other}
			confirmedAt: 0.
	self
		assert: (build
				receiveConfirmedEvent: (CGGadgetDeployedEvent
						confirmedFor: other
						at: 100
						nearby: nil)) isEmpty.
	deployed := CGGadgetDeployedEvent
			confirmedFor: turret
			at: 101
			nearby: nil.
	configured := (build receiveConfirmedEvent: deployed) first.
	self assert: configured kind equals: #configureIncineratorPrototype.
	self assert: configured target identicalTo: turret.
	self assert: configured event identicalTo: deployed.
	self assert: configured rotationDegrees equals: 360.
	self assert: configured protectsWearer.
	disabled := CGGameplayEvent
			confirmed: #gadgetBroken
			source: turret
			target: nil
			at: 102.
	detonation := (build receiveConfirmedEvent: disabled) first.
	self assert: detonation kind equals: #explodeDisabledGadget.
	self assert: detonation event identicalTo: disabled.
	self
		assert: (build receiveConfirmedEvent: (detonation confirmedAt: 102)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (CGGameplayEvent
						confirmed: #gadgetBroken
						source: turret
						target: nil
						at: 103)) isEmpty
]

{ #category : 'tests' }
CGTGOrtizExuroTest >> testPveBurnSpreadsOnceAndHeatstrokeUsesTheConfirmedPrototypeBurn [
	| catalog kit turret other weapon build base firstBurn spread secondBurn effects |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Gloves' 'Vest' 'Backpack') in: catalog.
	turret := self gadget: 'Incinerator Turret' in: catalog.
	other := self gadget: 'Assault Turret' in: catalog.
	weapon := self weaponIn: catalog.
	build := CGGearSet
			equippedItems: kit
					, {turret.
							other.
							weapon}
			confirmedAt: 0.
	build
		receiveConfirmedEvent: (CGGadgetDeployedEvent
				confirmedFor: turret
				at: 100
				nearby: nil).
	base := self
			weaponDamageOf: weapon
			to: #primary
			statuses: #(burn)
			mode: #pve
			in: build
			catalog: catalog.
	self
		assert: ((self
				stat: 'Gadget Range'
				base: 15
				for: turret
				in: build
				catalog: catalog) closeTo: 18.75).
	self
		assert: ((self
				stat: 'Gadget Range'
				base: 15
				for: other
				in: build
				catalog: catalog) closeTo: 15).
	self
		assert: ((self
				stat: 'Burn Duration'
				base: 4
				for: turret
				in: build
				catalog: catalog) closeTo: 4.8).
	self
		assert: ((self
				stat: 'Burn Damage'
				base: 100
				for: turret
				in: build
				catalog: catalog) closeTo: 140).
	self
		assert: ((self
				stat: 'Gadget Health'
				base: 100
				for: turret
				in: build
				catalog: catalog) closeTo: 115).
	self
		assert: (build
				receiveConfirmedEvent: (self
						burnFrom: other
						target: #elsewhere
						at: 101
						mode: #pve
						nearby: {#close -> 1}
						cause: nil)) isEmpty.
	firstBurn := self
			burnFrom: turret
			target: #primary
			at: 102
			mode: #pve
			nearby: {#primary -> 0.
					#edge -> 10.
					#outside -> 10.1}
			cause: nil.
	effects := build receiveConfirmedEvent: firstBurn.
	self assert: effects size equals: 1.
	spread := effects first.
	self assert: spread event identicalTo: firstBurn.
	self assert: spread target identicalTo: #edge.
	self assert: spread durationSeconds equals: 6.
	secondBurn := self
			burnFrom: #wearer
			target: #edge
			at: 103
			mode: #pve
			nearby: {#another -> 2}
			cause: spread.
	self assert: (build receiveConfirmedEvent: secondBurn) isEmpty.
	self
		assert: ((self
				weaponDamageOf: weapon
				to: #edge
				statuses: #(burn)
				mode: #pve
				in: build
				catalog: catalog) closeTo: base * 1.4).
	self
		assert: ((self
				weaponDamageOf: weapon
				to: #primary
				statuses: #()
				mode: #pve
				in: build
				catalog: catalog) closeTo: base).
	build receiveConfirmedTimeTickAt: 109.
	self
		assert: ((self
				weaponDamageOf: weapon
				to: #edge
				statuses: #(burn)
				mode: #pve
				in: build
				catalog: catalog) closeTo: base)
]

{ #category : 'tests' }
CGTGOrtizExuroTest >> testPvpUsesItsOwnSpreadRadiusAndDamageMultiplier [
	| catalog kit turret weapon build base effects |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Gloves' 'Vest' 'Backpack') in: catalog.
	turret := self gadget: 'Incinerator Turret' in: catalog.
	weapon := self weaponIn: catalog.
	build := CGGearSet
			equippedItems: kit
					, {turret.
							weapon}
			confirmedAt: 0.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 100).
	build
		receiveConfirmedEvent: (CGGadgetDeployedEvent
				confirmedFor: turret
				at: 101
				nearby: nil).
	base := self
			weaponDamageOf: weapon
			to: #primary
			statuses: #(burn)
			mode: #pvp
			in: build
			catalog: catalog.
	effects := build
			receiveConfirmedEvent: (self
					burnFrom: turret
					target: #primary
					at: 102
					mode: #pvp
					nearby: {#edge -> 2.
							#outside -> 3}
					cause: nil).
	self assert: effects size equals: 1.
	self assert: effects first target identicalTo: #edge.
	self
		assert: ((self
				weaponDamageOf: weapon
				to: #primary
				statuses: #(burn)
				mode: #pvp
				in: build
				catalog: catalog) closeTo: base * 1.25).
	build
		equippedItems: kit allButLast
				, {turret.
						weapon}
		confirmedAt: 103.
	effects := build receiveConfirmedTimeTickAt: 103.
	self assert: effects first kind equals: #restoreIncineratorConfiguration
]

{ #category : 'support' }
CGTGOrtizExuroTest >> weaponDamageOf: aWeapon to: target statuses: statuses mode: mode in: build catalog: catalog [
	| attribute context |
	attribute := catalog named: 'Weapon Damage' among: catalog attributes.
	context := CGWeaponStatContext sourceItem: aWeapon recipient: #wearer.
	context
		target: target;
		targetStatuses: statuses;
		combatMode: mode.
	^ (build
		calculateStat: (catalog statRuleFor: attribute)
		base: 100
		context: context) value
]

{ #category : 'support' }
CGTGOrtizExuroTest >> weaponIn: catalog [
	^ (catalog named: 'Police M4' among: catalog items)
		newInstanceAtLevel: 100
		tier: CGItemTier highEnd
		using: (Random seed: 61)
		requests: #()
]
