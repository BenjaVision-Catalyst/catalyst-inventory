Class {
	#name : 'CGTGHardWiredTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'fixtures' }
CGTGHardWiredTest >> gadget: label in: catalog [
	^ (catalog named: label among: catalog items)
		newInstanceUsing: (Random seed: 23)
		requests: #()
]

{ #category : 'fixtures' }
CGTGHardWiredTest >> pieces: suffixes in: catalog [
	^ suffixes
		collect: [ :suffix | 
			(catalog named: 'Hard Wired ' , suffix among: catalog items)
				newInstanceAtLevel: 100
				tier: CGItemTier gearSet
				using: (Random seed: 23)
				requests: #() ]
]

{ #category : 'fixtures' }
CGTGHardWiredTest >> stat: label for: gadget in: build catalog: catalog [
	^ (build
		calculateStat: (catalog
				statRuleFor: (catalog named: label among: catalog attributes))
		base: 100
		context: (CGStatContext sourceItem: gadget recipient: #wearer)) value
]

{ #category : 'tests' }
CGTGHardWiredTest >> testFeedbackLoopReducesTheAlternateAndAppliesTotalBonusesUntilExpiry [
	| catalog pieces build used alternate baselineDamage baselineRepair effects reduction remaining |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self
			pieces: #('Mask' 'Gloves' 'Kneepads' 'Vest' 'Backpack')
			in: catalog.
	used := self gadget: 'Bulwark Shield' in: catalog.
	alternate := self gadget: 'Striker Drone' in: catalog.
	build := CGGearSet
			equippedItems: pieces
					, {used.
							alternate}
			confirmedAt: 0.
	baselineDamage := self
			stat: 'Gadget Damage'
			for: used
			in: build
			catalog: catalog.
	baselineRepair := self
			stat: 'Gadget Repair'
			for: used
			in: build
			catalog: catalog.
	build
		receiveConfirmedEvent: (CGGadgetCooldownStartedEvent
				confirmedFor: alternate
				tier: 0
				haste: 0
				at: 1000).
	remaining := build gadgetCooldownRemainingFor: alternate at: 1001.
	effects := build
			receiveConfirmedEvent: (CGGadgetDeployedEvent
					confirmedFor: used
					at: 1001
					nearby: nil).
	self
		assert: (effects collect: #kind) asArray
		equals: #(feedbackLoopActivated reduceGadgetCooldown).
	reduction := effects second.
	self assert: reduction target identicalTo: alternate.
	self assert: reduction cooldownReductionSeconds equals: 30.
	build receiveConfirmedEvent: (reduction confirmedAt: 1001).
	self
		assert: ((build gadgetCooldownRemainingFor: alternate at: 1001)
				closeTo: (0 max: remaining - 30)).
	self
		assert: ((self
				stat: 'Gadget Damage'
				for: used
				in: build
				catalog: catalog) closeTo: baselineDamage * 1.25).
	self
		assert: ((self
				stat: 'Gadget Repair'
				for: used
				in: build
				catalog: catalog) closeTo: baselineRepair * 1.25).
	build receiveConfirmedTimeTickAt: 1021.
	self
		assert: ((self
				stat: 'Gadget Repair'
				for: used
				in: build
				catalog: catalog) closeTo: baselineRepair)
]

{ #category : 'tests' }
CGTGHardWiredTest >> testPvpShortCircuitUsesConfirmedCancellationAndExplicitAlternate [
	| catalog pieces used alternate third build effects |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self pieces: #('Mask' 'Gloves' 'Kneepads' 'Backpack') in: catalog.
	used := self gadget: 'Bulwark Shield' in: catalog.
	alternate := self gadget: 'Striker Drone' in: catalog.
	third := self gadget: 'Crusader Shield' in: catalog.
	build := CGGearSet
			equippedItems: pieces
					, {used.
							alternate.
							third}
			confirmedAt: 0.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 1).
	build
		receiveConfirmedEvent: (CGGadgetCooldownStartedEvent
				confirmedFor: alternate
				tier: 0
				haste: 0
				at: 1000).
	effects := build
			receiveConfirmedEvent: (CGGadgetDeployedEvent
					confirmedFor: used
					at: 1001
					nearby: nil).
	self assert: (effects collect: #kind) asArray equals: #(feedbackLoopActivated).
	self assert: effects first value equals: 0.08.
	self assert: effects first durationSeconds equals: 12.
	self
		assert: (build
				receiveConfirmedEvent: (CGGadgetInteractionEvent
						confirmedKind: #gadgetUsed
						for: used
						alternate: alternate
						at: 1008)) isEmpty.
	effects := build
			receiveConfirmedEvent: (CGGadgetInteractionEvent
					confirmedKind: #gadgetCancelled
					for: used
					alternate: alternate
					at: 1009).
	self deny: (build isGadgetDeployed: used).
	self
		assert: (effects collect: #kind) asArray
		equals: #(feedbackLoopActivated reduceGadgetCooldown).
	self assert: effects second target identicalTo: alternate.
	self assert: effects second cooldownReductionSeconds equals: 15
]

{ #category : 'tests' }
CGTGHardWiredTest >> testThreePiecesKeepTheStaticRepairBonusWithoutFeedbackLoop [
	| catalog pieces gadget build event |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self pieces: #('Mask' 'Gloves' 'Kneepads') in: catalog.
	gadget := self gadget: 'Bulwark Shield' in: catalog.
	build := CGGearSet equippedItems: pieces , {gadget} confirmedAt: 0.
	event := CGGadgetInteractionEvent
			confirmedKind: #gadgetUsed
			for: gadget
			alternate: nil
			at: 1000.
	self assert: (build receiveConfirmedEvent: event) isEmpty.
	self
		assert: (self
				stat: 'Gadget Repair'
				for: gadget
				in: build
				catalog: catalog) >= 130
]
