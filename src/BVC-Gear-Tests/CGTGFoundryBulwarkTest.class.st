Class {
	#name : 'CGTGFoundryBulwarkTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'assertions' }
CGTGFoundryBulwarkTest >> assertStat: aLabel base: aBase equals: expected in: aBuild catalog: aCatalog context: aContext [
	| actual |
	actual := self
			stat: aLabel
			base: aBase
			in: aBuild
			catalog: aCatalog
			context: aContext.
	self
		assert: (actual closeTo: expected)
		description: [ aLabel , ' expected ' , expected printString , ', received '
				, actual printString ]
]

{ #category : 'assertions' }
CGTGFoundryBulwarkTest >> effect: aKind in: someEffects [
	^ someEffects detect: [ :effect | effect kind == aKind ]
]

{ #category : 'fixtures' }
CGTGFoundryBulwarkTest >> instanceNamed: aLabel in: aCatalog [
	^ (aCatalog named: aLabel among: aCatalog items)
		newInstanceUsing: (Random seed: 23)
		requests: #()
]

{ #category : 'fixtures' }
CGTGFoundryBulwarkTest >> pieces: suffixes in: catalog [
	^ suffixes
		collect: [ :suffix | 
			(catalog named: 'Foundry Bulwark ' , suffix among: catalog items)
				newInstanceAtLevel: 100
				tier: CGItemTier gearSet
				using: (Random seed: 23)
				requests: #() ]
]

{ #category : 'assertions' }
CGTGFoundryBulwarkTest >> stat: aLabel base: aBase in: aBuild catalog: aCatalog context: aContext [
	| attribute |
	attribute := aCatalog named: aLabel among: aCatalog attributes.
	^ (aBuild
		calculateStat: (aCatalog statRuleFor: attribute)
		base: aBase
		context: aContext) value
]

{ #category : 'tests' }
CGTGFoundryBulwarkTest >> testFoundryUpgradesUseTheActualPveAndPvpRepairRates [
	| catalog pieces shield build snapshot hit repairs |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self
			pieces: #('Mask' 'Gloves' 'Kneepads' 'Vest' 'Backpack')
			in: catalog.
	shield := self instanceNamed: 'Crusader Shield' in: catalog.
	build := CGGearSet equippedItems: pieces , {shield} confirmedAt: 0.
	snapshot := CGArmorSnapshot
			of: #wearer
			current: 1000
			maximum: 2000.
	build
		receiveConfirmedEvent: (CGGadgetDeployedEvent
				confirmedFor: shield
				at: 1000
				nearby: nil).
	hit := CGShieldDamagedEvent
			confirmedFor: shield
			amount: 400
			armor: snapshot
			allies: #()
			combatMode: #pve
			at: 1001.
	repairs := build receiveConfirmedEvent: hit.
	self assert: (repairs collect: #value) asArray equals: #(140.0 140.0).
	self assert: (repairs collect: #durationSeconds) asArray equals: #(5 5).
	hit := CGShieldDamagedEvent
			confirmedFor: shield
			amount: 400
			armor: snapshot
			allies: #()
			combatMode: #pvp
			at: 1002.
	repairs := build receiveConfirmedEvent: hit.
	self assert: (repairs collect: #value) asArray equals: #(160.0 160.0).
	self assert: (repairs collect: #durationSeconds) asArray equals: #(8 8).
	self
		assert: (self effect: #repairGadgetOverTime in: repairs) target
		identicalTo: shield
]

{ #category : 'tests' }
CGTGFoundryBulwarkTest >> testMakeshiftSchedulesSeparateCausalRepairsForWearerAndShield [
	| catalog pieces substitute shield build hit repairs armorRepair shieldRepair accepted |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self pieces: #('Mask' 'Gloves' 'Kneepads') in: catalog.
	substitute := self instanceNamed: 'NinjaBike Messenger Backpack' in: catalog.
	shield := self instanceNamed: 'Bulwark Shield' in: catalog.
	build := CGGearSet
			equippedItems: pieces
					, {substitute.
							shield}
			confirmedAt: 0.
	build
		receiveConfirmedEvent: (CGGadgetDeployedEvent
				confirmedFor: shield
				at: 1000
				nearby: nil).
	hit := CGWearerDamagedEvent
			confirmedFor: #wearer
			amount: 400
			from: #enemy
			at: 1001.
	repairs := build receiveConfirmedEvent: hit.
	armorRepair := self effect: #repairArmorOverTime in: repairs.
	shieldRepair := self effect: #repairGadgetOverTime in: repairs.
	self assert: armorRepair target identicalTo: #wearer.
	self assert: shieldRepair target identicalTo: shield.
	repairs
		do: [ :effect | 
			self assert: effect value equals: 100.
			self assert: effect durationSeconds equals: 10.
			self assert: effect event identicalTo: hit.
			accepted := effect confirmedAt: 1001.
			build receiveConfirmedEvent: accepted.
			self assert: build gameplayOutcomes last event cause identicalTo: effect ].
	self assert: (build receiveConfirmedEvent: hit) isEmpty
]

{ #category : 'tests' }
CGTGFoundryBulwarkTest >> testShieldHealthOnlyAppliesToTheCanonicalShieldType [
	| catalog pieces shield drone build context |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self pieces: #('Mask' 'Gloves' 'Kneepads') in: catalog.
	shield := self instanceNamed: 'Bulwark Shield' in: catalog.
	drone := self instanceNamed: 'Striker Drone' in: catalog.
	build := CGGearSet
			equippedItems: pieces
					, {shield.
							drone}.
	context := CGGadgetStatContext
			sourceItem: shield
			recipient: #wearer
			effectiveTier: 6.
	self
		assertStat: 'Gadget Health'
		base: 100
		equals: 150
		in: build
		catalog: catalog
		context: context.
	context := CGGadgetStatContext
			sourceItem: drone
			recipient: #wearer
			effectiveTier: 6.
	self
		assertStat: 'Gadget Health'
		base: 100
		equals: 100
		in: build
		catalog: catalog
		context: context.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 0).
	context := CGGadgetStatContext
			sourceItem: shield
			recipient: #wearer
			effectiveTier: 6.
	self
		assertStat: 'Gadget Health'
		base: 100
		equals: 140
		in: build
		catalog: catalog
		context: context
]

{ #category : 'tests' }
CGTGFoundryBulwarkTest >> testTwoDeployedShieldsUseTheConfirmedActiveShieldAndIgnoreForeignDamage [
	| catalog pieces shield second foreign build hit repairs snapshot |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self pieces: #('Mask' 'Gloves' 'Kneepads' 'Vest') in: catalog.
	shield := self instanceNamed: 'Bulwark Shield' in: catalog.
	second := self instanceNamed: 'Deflector Shield' in: catalog.
	foreign := self instanceNamed: 'Crusader Shield' in: catalog.
	build := CGGearSet
			equippedItems: pieces
					, {shield.
							second}
			confirmedAt: 0.
	build
		receiveConfirmedEvent: (CGGadgetDeployedEvent
				confirmedFor: shield
				at: 1000
				nearby: nil).
	build
		receiveConfirmedEvent: (CGGadgetDeployedEvent
				confirmedFor: second
				at: 1000
				nearby: nil).
	hit := CGWearerDamagedEvent
			confirmedFor: #wearer
			amount: 400
			from: #enemy
			at: 1001.
	repairs := build receiveConfirmedEvent: hit.
	self assert: (repairs collect: #kind) asArray equals: #(repairArmorOverTime).
	repairs := build
			receiveConfirmedEvent: ((CGWearerDamagedEvent
					confirmedFor: #wearer
					amount: 400
					from: #enemy
					at: 1002) withActiveShield: second).
	self
		assert: (self effect: #repairGadgetOverTime in: repairs) target
		identicalTo: second.
	snapshot := CGArmorSnapshot
			of: #ally
			current: 1000
			maximum: 2000.
	hit := CGShieldDamagedEvent
			confirmedFor: foreign
			amount: 400
			armor: snapshot
			allies: #()
			combatMode: #pve
			at: 1003.
	self assert: (build receiveConfirmedEvent: hit) isEmpty
]
