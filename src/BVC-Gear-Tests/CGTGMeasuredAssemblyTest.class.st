Class {
	#name : 'CGTGMeasuredAssemblyTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGMeasuredAssemblyTest >> deploy: aGadget at: time in: aBuild [
	^ aBuild
		receiveConfirmedEvent: (CGGadgetDeployedEvent
				confirmedFor: aGadget
				at: time
				nearby: nil)
]

{ #category : 'support' }
CGTGMeasuredAssemblyTest >> gadget: aLabel in: aCatalog [
	^ (aCatalog named: aLabel among: aCatalog items)
		newInstanceUsing: (Random seed: 47)
		requests: #()
]

{ #category : 'support' }
CGTGMeasuredAssemblyTest >> observe: aGadget allies: allies tier: tier at: time in: aBuild [
	^ aBuild
		receiveConfirmedEvent: (CGGadgetCoverageEvent
				confirmedFor: aGadget
				wearer: #wearer
				allies: allies
				baseTier: tier
				at: time)
]

{ #category : 'support' }
CGTGMeasuredAssemblyTest >> pieces: suffixes in: aCatalog [
	^ suffixes
		collect: [ :suffix | 
			(aCatalog named: 'Measured Assembly ' , suffix among: aCatalog items)
				newInstanceAtLevel: 100
				tier: CGItemTier gearSet
				using: (Random seed: 47)
				requests: #() ]
]

{ #category : 'support' }
CGTGMeasuredAssemblyTest >> stat: aLabel base: aBase mode: aMode recipient: anActor in: aBuild catalog: aCatalog [
	| attribute context |
	attribute := aCatalog named: aLabel among: aCatalog attributes.
	context := CGStatContext sourceItem: nil recipient: anActor.
	context combatMode: aMode.
	^ (aBuild
		calculateStat: (aCatalog statRuleFor: attribute)
		base: aBase
		context: context) value
]

{ #category : 'tests' }
CGTGMeasuredAssemblyTest >> testCoverageCountsDistinctAlliesAndPrunesDepartingFields [
	| catalog kit hive cover build results overcharge |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Backpack' 'Gloves' 'Kneepads') in: catalog.
	hive := self gadget: 'Restorer Hive' in: catalog.
	cover := self gadget: 'Fortified Smart Cover' in: catalog.
	build := CGGearSet
			equippedItems: kit
					, {hive.
							cover}
			confirmedAt: 0.
	self
		assert: (self
				observe: hive
				allies: #(shared)
				tier: 4
				at: 100
				in: build) isEmpty.
	self
		deploy: hive
		at: 101
		in: build.
	self
		deploy: cover
		at: 101
		in: build.
	results := self
			observe: hive
			allies: #(shared)
			tier: 4
			at: 102
			in: build.
	self assert: results first value equals: 1.
	results := self
			observe: cover
			allies: #(shared other)
			tier: 4
			at: 103
			in: build.
	self assert: results first value equals: 2.
	self
		assert: (self
				stat: 'Gadget Tier'
				base: 0
				mode: #pve
				recipient: #wearer
				in: build
				catalog: catalog)
		equals: 6.
	self
		assert: (self
				stat: 'Gadget Tier'
				base: 0
				mode: #pve
				recipient: #differentActor
				in: build
				catalog: catalog)
		equals: 4.
	self assert: (build receiveConfirmedTimeTickAt: 106) isEmpty.
	overcharge := (build receiveConfirmedTimeTickAt: 107) first.
	self assert: overcharge kind equals: #overchargeGadgets.
	self assert: overcharge durationSeconds equals: 15.
	self assert: overcharge target identicalTo: #wearer.
	results := build
			receiveConfirmedEvent: (CGGameplayEvent
					confirmed: #gadgetDeploymentEnded
					source: cover
					target: nil
					at: 108).
	self assert: results first value equals: 1.
	self
		assert: (self
				stat: 'Gadget Tier'
				base: 0
				mode: #pve
				recipient: #wearer
				in: build
				catalog: catalog)
		equals: 5.
	build
		equippedItems: kit allButLast
				, {hive.
						cover}
		confirmedAt: 109.
	results := build receiveConfirmedTimeTickAt: 109.
	self assert: results first value equals: 0.
	self
		assert: (self
				stat: 'Gadget Tier'
				base: 0
				mode: #pve
				recipient: #wearer
				in: build
				catalog: catalog)
		equals: 3
]

{ #category : 'tests' }
CGTGMeasuredAssemblyTest >> testInterceptionUsesDeployedFieldsAllySpeedAndPvpBackpackCooldown [
	| catalog kit hive cover turret build effects intercepted |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Backpack' 'Gloves' 'Kneepads') in: catalog.
	hive := self gadget: 'Restorer Hive' in: catalog.
	cover := self gadget: 'Fortified Smart Cover' in: catalog.
	turret := self gadget: 'Assault Turret' in: catalog.
	build := CGGearSet
			equippedItems: kit
					, {hive.
							cover.
							turret}
			confirmedAt: 0.
	self
		deploy: hive
		at: 100
		in: build.
	self
		deploy: cover
		at: 100
		in: build.
	self
		deploy: turret
		at: 100
		in: build.
	self
		observe: hive
		allies: #(ally1 ally2)
		tier: 3
		at: 101
		in: build.
	self
		assert: (build
				receiveConfirmedEvent: (CGGadgetThreatEntryEvent
						confirmedFor: turret
						threat: #mortar
						kind: #mortar
						at: 102)) isEmpty.
	effects := build
			receiveConfirmedEvent: (CGGadgetThreatEntryEvent
					confirmedFor: hive
					threat: #mortar
					kind: #mortar
					at: 103).
	intercepted := effects first.
	self assert: intercepted kind equals: #destroyGadgetThreat.
	self assert: intercepted target identicalTo: #mortar.
	self
		assert: (build receiveConfirmedEvent: (intercepted confirmedAt: 103)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (CGGadgetThreatEntryEvent
						confirmedFor: cover
						threat: #enemyGadget
						kind: #enemyGadget
						at: 103.70)) isEmpty.
	effects := build
			receiveConfirmedEvent: (CGGadgetThreatEntryEvent
					confirmedFor: cover
					threat: #enemyGadget
					kind: #enemyGadget
					at: 103.72).
	self assert: effects first kind equals: #destroyGadgetThreat.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 104).
	self
		assert: (build
				receiveConfirmedEvent: (CGGadgetThreatEntryEvent
						confirmedFor: hive
						threat: #mortar
						kind: #mortar
						at: 105)) first kind
		equals: #destroyGadgetThreat.
	self
		assert: (build
				receiveConfirmedEvent: (CGGadgetThreatEntryEvent
						confirmedFor: cover
						threat: #enemyGadget
						kind: #enemyGadget
						at: 108.56)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (CGGadgetThreatEntryEvent
						confirmedFor: cover
						threat: #enemyGadget
						kind: #enemyGadget
						at: 108.58)) first kind
		equals: #destroyGadgetThreat
]

{ #category : 'tests' }
CGTGMeasuredAssemblyTest >> testOverchargeRequiresContinuousCoverageAndHivemindShortensItsCooldown [
	| catalog kit hive build |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Vest' 'Gloves' 'Kneepads') in: catalog.
	hive := self gadget: 'Restorer Hive' in: catalog.
	build := CGGearSet equippedItems: kit , {hive} confirmedAt: 0.
	self
		deploy: hive
		at: 100
		in: build.
	self
		observe: hive
		allies: #(ally)
		tier: 5
		at: 101
		in: build.
	self
		observe: hive
		allies: #()
		tier: 5
		at: 104
		in: build.
	self
		observe: hive
		allies: #(ally)
		tier: 5
		at: 105
		in: build.
	self assert: (build receiveConfirmedTimeTickAt: 108) isEmpty.
	self
		assert: (build receiveConfirmedTimeTickAt: 109) first kind
		equals: #overchargeGadgets.
	self assert: (build receiveConfirmedTimeTickAt: 133) isEmpty.
	self
		assert: (build receiveConfirmedTimeTickAt: 134) first kind
		equals: #overchargeGadgets.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 135).
	self assert: (build receiveConfirmedTimeTickAt: 200) isEmpty.
	self
		assert: (self
				stat: 'Gadget Tier'
				base: 0
				mode: #pvp
				recipient: #wearer
				in: build
				catalog: catalog)
		equals: 5
]

{ #category : 'tests' }
CGTGMeasuredAssemblyTest >> testStaticBonusesUseTheModeAndApplyToGadgetRepair [
	| catalog kit build |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Gloves' 'Kneepads') in: catalog.
	build := CGGearSet equippedItems: kit confirmedAt: 0.
	self
		assert: ((self
				stat: 'Gadget Haste'
				base: 0
				mode: #pve
				recipient: #wearer
				in: build
				catalog: catalog) closeTo: 0.15).
	self
		assert: ((self
				stat: 'Gadget Haste'
				base: 0
				mode: #pvp
				recipient: #wearer
				in: build
				catalog: catalog) closeTo: 0.10).
	self
		assert: ((self
				stat: 'Gadget Repair'
				base: 100
				mode: #pve
				recipient: #wearer
				in: build
				catalog: catalog) closeTo: 160).
	self
		assert: ((self
				stat: 'Explosive Resistance'
				base: 0
				mode: #pvp
				recipient: #wearer
				in: build
				catalog: catalog) closeTo: 0.50)
]
