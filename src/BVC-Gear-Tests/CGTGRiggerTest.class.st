Class {
	#name : 'CGTGRiggerTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGRiggerTest >> deploy: gadget at: time in: build [
	^ build
		receiveConfirmedEvent: (CGGadgetDeployedEvent
				confirmedFor: gadget
				at: time
				nearby: nil)
]

{ #category : 'support' }
CGTGRiggerTest >> gadget: label in: catalog [
	^ (catalog named: label among: catalog items)
		newInstanceUsing: (Random seed: 73)
		requests: #()
]

{ #category : 'support' }
CGTGRiggerTest >> interaction: kind gadget: gadget at: time in: build [
	^ build
		receiveConfirmedEvent: (CGGadgetInteractionEvent
				confirmedKind: kind
				for: gadget
				at: time)
]

{ #category : 'support' }
CGTGRiggerTest >> pieces: suffixes in: catalog [
	^ suffixes
		collect: [ :suffix | 
			(catalog named: 'Rigger ' , suffix among: catalog items)
				newInstanceAtLevel: 100
				tier: CGItemTier gearSet
				using: (Random seed: 73)
				requests: #() ]
]

{ #category : 'support' }
CGTGRiggerTest >> stat: label base: amount for: item mode: mode in: build catalog: catalog [
	| attribute context |
	attribute := catalog named: label among: catalog attributes.
	context := CGStatContext sourceItem: item recipient: #wearer.
	context combatMode: mode.
	^ (build
		calculateStat: (catalog statRuleFor: attribute)
		base: amount
		context: context) value
]

{ #category : 'tests' }
CGTGRiggerTest >> testCompleteUptimeCanResetAnAlreadyStartedCooldownButIgnoresBreakage [
	| catalog kit turret build start reset later |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Gloves' 'Backpack' 'Kneepads') in: catalog.
	turret := self gadget: 'Assault Turret' in: catalog.
	build := CGGearSet equippedItems: kit , {turret} confirmedAt: 0.
	self
		deploy: turret
		at: 100
		in: build.
	start := CGGadgetCooldownStartedEvent
			confirmedFor: turret
			tier: 0
			haste: 0
			at: 101.
	self assert: (build receiveConfirmedEvent: start) isEmpty.
	reset := (self
			interaction: #gadgetCancelled
			gadget: turret
			at: 102
			in: build) first.
	self assert: reset value identicalTo: start.
	build receiveConfirmedEvent: (reset confirmedAt: 102).
	self assert: (build gadgetCooldownRemainingFor: turret at: 102) equals: 0.
	self
		deploy: turret
		at: 103
		in: build.
	self
		assert: (build
				receiveConfirmedEvent: (CGGameplayEvent
						confirmed: #gadgetBroken
						source: turret
						target: nil
						at: 104)) isEmpty.
	later := CGGadgetCooldownStartedEvent
			confirmedFor: turret
			tier: 0
			haste: 0
			at: 105.
	self assert: (build receiveConfirmedEvent: later) isEmpty.
	self assert: (build gadgetCooldownRemainingFor: turret at: 105) > 0
]

{ #category : 'tests' }
CGTGRiggerTest >> testCompleteUptimeResetsTheCooldownThatStartsAfterTheCancellation [
	| catalog kit turret build start reset |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Gloves' 'Backpack' 'Kneepads') in: catalog.
	turret := self gadget: 'Assault Turret' in: catalog.
	build := CGGearSet equippedItems: kit , {turret} confirmedAt: 0.
	self
		deploy: turret
		at: 100
		in: build.
	self
		assert: (self
				interaction: #gadgetCancelled
				gadget: turret
				at: 101
				in: build) isEmpty.
	start := CGGadgetCooldownStartedEvent
			confirmedFor: turret
			tier: 0
			haste: 0
			at: 102.
	reset := (build receiveConfirmedEvent: start) first.
	self assert: reset kind equals: #resetGadgetCooldown.
	self assert: reset value identicalTo: start.
	self assert: reset event identicalTo: start.
	self assert: (build gadgetCooldownRemainingFor: turret at: 102) > 0.
	build receiveConfirmedEvent: (reset confirmedAt: 102).
	self assert: (build gadgetCooldownRemainingFor: turret at: 102) equals: 0.
	self deny: (build isGadgetDeployed: turret)
]

{ #category : 'tests' }
CGTGRiggerTest >> testPveBestBudsBuffIsPerGadgetAndCannotBeRefreshed [
	| catalog kit turret hive build effects baseTurret baseHive |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Gloves' 'Vest' 'Kneepads') in: catalog.
	turret := self gadget: 'Assault Turret' in: catalog.
	hive := self gadget: 'Stinger Hive' in: catalog.
	build := CGGearSet
			equippedItems: kit
					, {turret.
							hive}
			confirmedAt: 0.
	baseTurret := self
			stat: 'Gadget Damage'
			base: 100
			for: turret
			mode: #pve
			in: build
			catalog: catalog.
	baseHive := self
			stat: 'Gadget Damage'
			base: 100
			for: hive
			mode: #pve
			in: build
			catalog: catalog.
	self
		assert: (self
				interaction: #gadgetTargetChanged
				gadget: turret
				at: 100
				in: build) isEmpty.
	effects := self
			deploy: turret
			at: 101
			in: build.
	self assert: effects first durationSeconds equals: 10.
	self assert: (effects first value closeTo: 0.50).
	self
		assert: ((self
				stat: 'Gadget Damage'
				base: 100
				for: turret
				mode: #pve
				in: build
				catalog: catalog) closeTo: baseTurret + 50).
	self
		assert: ((self
				stat: 'Gadget Damage'
				base: 100
				for: hive
				mode: #pve
				in: build
				catalog: catalog) closeTo: baseHive).
	self
		assert: (self
				interaction: #gadgetRepaired
				gadget: turret
				at: 109
				in: build) isEmpty.
	build receiveConfirmedTimeTickAt: 111.
	self
		assert: ((self
				stat: 'Gadget Damage'
				base: 100
				for: turret
				mode: #pve
				in: build
				catalog: catalog) closeTo: baseTurret).
	effects := self
			interaction: #gadgetTargetChanged
			gadget: turret
			at: 111
			in: build.
	self assert: effects first kind equals: #riggerDamageBuffActivated.
	self
		assert: ((self
				stat: 'Gadget Damage'
				base: 100
				for: turret
				mode: #pve
				in: build
				catalog: catalog) closeTo: baseTurret + 50)
]

{ #category : 'tests' }
CGTGRiggerTest >> testPvpUsesItsOwnDurationAndDamageValues [
	| catalog kit turret build effects base |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Gloves' 'Vest' 'Kneepads') in: catalog.
	turret := self gadget: 'Assault Turret' in: catalog.
	build := CGGearSet equippedItems: kit , {turret} confirmedAt: 0.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 100).
	base := self
			stat: 'Gadget Damage'
			base: 100
			for: turret
			mode: #pvp
			in: build
			catalog: catalog.
	effects := self
			deploy: turret
			at: 101
			in: build.
	self assert: effects first durationSeconds equals: 5.
	self assert: (effects first value closeTo: 0.18).
	self
		assert: ((self
				stat: 'Gadget Haste'
				base: 0
				for: turret
				mode: #pvp
				in: build
				catalog: catalog) closeTo: 0.15).
	self
		assert: ((self
				stat: 'Gadget Duration'
				base: 20
				for: turret
				mode: #pvp
				in: build
				catalog: catalog) closeTo: 23).
	self
		assert: ((self
				stat: 'Gadget Damage'
				base: 100
				for: turret
				mode: #pvp
				in: build
				catalog: catalog) closeTo: base + 18).
	self
		assert: (self
				interaction: #gadgetUsed
				gadget: turret
				at: 105
				in: build) isEmpty.
	build receiveConfirmedTimeTickAt: 106.
	self
		assert: ((self
				stat: 'Gadget Damage'
				base: 100
				for: turret
				mode: #pvp
				in: build
				catalog: catalog) closeTo: base)
]
