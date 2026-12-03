Class {
	#name : 'CGTGExoticGlovesTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'assertions' }
CGTGExoticGlovesTest >> assertStat: aLabel base: aBase equals: expected in: aBuild catalog: aCatalog context: aContext [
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

{ #category : 'fixtures' }
CGTGExoticGlovesTest >> detonate: aHive in: aBuild tier: aTier premade: isPremade at: aTime [
	aBuild
		receiveConfirmedEvent: (CGGadgetDeployedEvent
				confirmedFor: aHive
				at: aTime
				nearby: nil).
	^ aBuild
		receiveConfirmedEvent: (CGGadgetDetonatedEvent
				confirmedFrom: aHive
				wearer: #wearer
				effectiveTier: aTier
				allies: #(ally)
				premadeParty: isPremade
				at: aTime)
]

{ #category : 'assertions' }
CGTGExoticGlovesTest >> effect: aKind in: someEffects [
	^ someEffects detect: [ :effect | effect kind == aKind ]
]

{ #category : 'fixtures' }
CGTGExoticGlovesTest >> instanceNamed: aLabel in: aCatalog [
	^ (aCatalog named: aLabel among: aCatalog items)
		newInstanceUsing: (Random seed: 23)
		requests: #()
]

{ #category : 'assertions' }
CGTGExoticGlovesTest >> stat: aLabel base: aBase in: aBuild catalog: aCatalog context: aContext [
	| attribute |
	attribute := aCatalog named: aLabel among: aCatalog attributes.
	^ (aBuild
		calculateStat: (aCatalog statRuleFor: attribute)
		base: aBase
		context: aContext) value
]

{ #category : 'tests' }
CGTGExoticGlovesTest >> testExoticGloveLayoutsKeepCanonicalTalentsAndLimits [
	| catalog gloves tier pieces |
	catalog := ThatGameCatalog buildCatalog.
	gloves := catalog named: 'Gloves' among: catalog itemTypes.
	tier := CGItemTier exotic.
	pieces := (catalog itemsOfType: gloves)
			select: [ :item | item allowsTier: tier ].
	self assert: pieces size equals: 5.
	#(#('Bloody Knuckles' 'Over the Top') #('BTSU Datagloves' 'Transference Overclock') #('Exodus Gloves' 'Smoke Screen') #('Overdogs' 'Weakest Link') #('Rugged Gauntlets' 'Iron Grip'))
		do: [ :row | 
			| definition carried layout talent expected actual |
			definition := catalog named: row first among: pieces.
			carried := definition newInstanceAtLevel: 100 tier: tier.
			talent := catalog named: row second among: catalog talents.
			self assert: carried item identicalTo: definition.
			self assert: carried talents asArray equals: {talent}.
			self assert: carried sockets isEmpty.
			self assert: carried setMembership isNil.
			layout := definition attributeLayout.
			expected := row first = 'BTSU Datagloves'
					ifTrue: [ self assert: layout majorSlots isEmpty.
						self
							assert: carried fixedAttributes first attribute label
							equals: 'Utility'.
						self assert: carried fixedAttributes first magnitude equals: 1.
						#(#('Gadget Haste' 0.06 0.12) #('Gadget Repair Bonus' 0.078 0.20)) ]
					ifFalse: [ self assert: layout fixedValues isEmpty.
						self assert: layout majorSlots first rules first minimum equals: 0.015.
						self assert: layout majorSlots first rules first maximum equals: 0.15.
						self
							assert: layout majorSlots first rules first attribute label
							equals: 'Weapon Damage Bonus'.
						#(#('Critical Hit Chance' 0.012 0.06) #('Critical Hit Damage' 0.06 0.12)) ].
			actual := layout minorSlots
					collect: [ :slot | 
						| rule |
						rule := slot rules first.
						{rule attribute label.
							rule minimum.
							rule maximum} ].
			self assert: actual asArray equals: expected ]
]

{ #category : 'tests' }
CGTGExoticGlovesTest >> testIronGripRespectsFiringStyleCoverAndCombatMode [
	| catalog glove weapon build context |
	catalog := ThatGameCatalog buildCatalog.
	glove := self instanceNamed: 'Rugged Gauntlets' in: catalog.
	weapon := self instanceNamed: 'Police M4' in: catalog.
	build := CGGearSet
			equippedItems: {glove.
					weapon}.
	context := CGWeaponStatContext sourceItem: weapon recipient: #wearer.
	self
		assertStat: 'Recoil Penalty'
		base: 0.4
		equals: 0.4
		in: build
		catalog: catalog
		context: context.
	context firingStyle: #hipFire.
	self
		assertStat: 'Recoil Penalty'
		base: 0.4
		equals: 0.2
		in: build
		catalog: catalog
		context: context.
	context
		firingStyle: #blindFire;
		inCover: false.
	self
		assertStat: 'Recoil Penalty'
		base: 0.4
		equals: 0.4
		in: build
		catalog: catalog
		context: context.
	context inCover: true.
	self
		assertStat: 'Recoil Penalty'
		base: 0.4
		equals: 0.2
		in: build
		catalog: catalog
		context: context.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 1).
	self
		assertStat: 'Recoil Penalty'
		base: 0.4
		equals: 0.4
		in: build
		catalog: catalog
		context: context.
	self
		assertStat: 'Weapon Handling'
		base: 0
		equals: 0.2
		in: build
		catalog: catalog
		context: context
]

{ #category : 'tests' }
CGTGExoticGlovesTest >> testSeeingRedPvpUsesShorterWindowAndNaturalCooldown [
	| catalog glove weapon build context initialWeapons initialMelee started |
	catalog := ThatGameCatalog buildCatalog.
	glove := self instanceNamed: 'Bloody Knuckles' in: catalog.
	weapon := self instanceNamed: 'Police M4' in: catalog.
	build := CGGearSet
			equippedItems: {glove.
					weapon}.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 0).
	context := CGWeaponStatContext sourceItem: weapon recipient: #wearer.
	initialWeapons := self
			stat: 'Weapon Damage'
			base: 100
			in: build
			catalog: catalog
			context: context.
	initialMelee := self
			stat: 'Melee Damage'
			base: 100
			in: build
			catalog: catalog
			context: context.
	started := self
			effect: #seeingRedActivated
			in: (build
					receiveConfirmedEvent: (CGGrenadeDamageEvent
							confirmed: 10
							to: #enemy
							from: #grenade
							at: 1)).
	self assert: started durationSeconds equals: 10.
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: initialWeapons * 1.20
		in: build
		catalog: catalog
		context: context.
	self
		assertStat: 'Melee Damage'
		base: 100
		equals: initialMelee * 1.60
		in: build
		catalog: catalog
		context: context.
	build receiveConfirmedTimeTickAt: 11.
	self
		assertStat: 'Melee Damage'
		base: 100
		equals: initialMelee
		in: build
		catalog: catalog
		context: context.
	started := self
			effect: #seeingRedActivated
			in: (build
					receiveConfirmedEvent: (CGGrenadeDamageEvent
							confirmed: 10
							to: #enemy
							from: #grenade
							at: 51)).
	self assert: started durationSeconds equals: 10
]

{ #category : 'tests' }
CGTGExoticGlovesTest >> testSeeingRedUsesRealDamageAndFinishesCooldownOnGrenadeImpact [
	| catalog glove weapon build context initialWeapons initialMelee hit started cleared |
	catalog := ThatGameCatalog buildCatalog.
	glove := self instanceNamed: 'Bloody Knuckles' in: catalog.
	weapon := self instanceNamed: 'Police M4' in: catalog.
	build := CGGearSet
			equippedItems: {glove.
					weapon}.
	context := CGWeaponStatContext sourceItem: weapon recipient: #wearer.
	initialWeapons := self
			stat: 'Weapon Damage'
			base: 100
			in: build
			catalog: catalog
			context: context.
	initialMelee := self
			stat: 'Melee Damage'
			base: 100
			in: build
			catalog: catalog
			context: context.
	self
		assert: (build
				receiveConfirmedEvent: (CGGrenadeImpactEvent
						confirmedOn: #enemy
						from: #flashbang
						at: 1)) isEmpty.
	hit := CGGrenadeDamageEvent
			confirmed: 15
			to: #enemy
			from: #grenade
			at: 2.
	started := self
			effect: #seeingRedActivated
			in: (build receiveConfirmedEvent: hit).
	self assert: started event identicalTo: hit.
	self assert: started durationSeconds equals: 20.
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: initialWeapons * 1.25
		in: build
		catalog: catalog
		context: context.
	self
		assertStat: 'Melee Damage'
		base: 100
		equals: initialMelee * 2
		in: build
		catalog: catalog
		context: context.
	self
		assert: (build
				receiveConfirmedEvent: (CGGrenadeImpactEvent
						confirmedOn: #enemy
						from: #flashbang
						at: 21)) isEmpty.
	build receiveConfirmedTimeTickAt: 22.
	self
		assertStat: 'Melee Damage'
		base: 100
		equals: initialMelee
		in: build
		catalog: catalog
		context: context.
	cleared := build
			receiveConfirmedEvent: (CGGrenadeImpactEvent
					confirmedOn: #enemy
					from: #flashbang
					at: 23).
	self
		assert: (cleared collect: #kind) asArray
		equals: #(seeingRedCooldownCleared).
	started := self
			effect: #seeingRedActivated
			in: (build
					receiveConfirmedEvent: (CGWeaponMeleeHitEvent
							confirmedFrom: weapon
							target: #enemy
							elite: false
							at: 24)).
	self assert: started durationSeconds equals: 20
]

{ #category : 'tests' }
CGTGExoticGlovesTest >> testSmokeScreenOnlyRespondsToWearerAndUsesDistinctModes [
	| catalog glove pve pvp armor context smoke confirmation |
	catalog := ThatGameCatalog buildCatalog.
	glove := self instanceNamed: 'Exodus Gloves' in: catalog.
	pve := CGGearSet equippedItems: {glove}.
	pvp := CGGearSet equippedItems: {glove}.
	pvp receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 0).
	armor := CGArmorSnapshot
			of: #wearer
			current: 1000
			maximum: 1000.
	context := CGStatContext sourceItem: nil recipient: #wearer.
	self
		assert: (pve
				receiveConfirmedEvent: (CGArmorBrokenEvent
						confirmedFor: #ally
						wearerArmor: armor
						at: 1)) isEmpty.
	smoke := self
			effect: #deploySmokeScreen
			in: (pve
					receiveConfirmedEvent: (CGArmorBrokenEvent
							confirmedFor: #wearer
							wearerArmor: armor
							at: 2)).
	self assert: smoke value equals: #conceal.
	self assert: smoke durationSeconds equals: 3.
	confirmation := smoke confirmedAt: 2.
	pve receiveConfirmedEvent: confirmation.
	self assert: pve gameplayOutcomes last event cause identicalTo: smoke.
	self
		assert: (pve
				receiveConfirmedEvent: (CGArmorBrokenEvent
						confirmedFor: #wearer
						wearerArmor: armor
						at: 41.999)) isEmpty.
	self
		assert: (pve
				receiveConfirmedEvent: (CGArmorBrokenEvent
						confirmedFor: #wearer
						wearerArmor: armor
						at: 42)) notEmpty.
	smoke := self
			effect: #deploySmokeScreen
			in: (pvp
					receiveConfirmedEvent: (CGArmorBrokenEvent
							confirmedFor: #wearer
							wearerArmor: armor
							at: 2)).
	self assert: smoke value equals: #hideNameplate.
	self assert: smoke durationSeconds equals: 5.
	self
		assertStat: 'Pulse Resistance'
		base: 0
		equals: 1
		in: pvp
		catalog: catalog
		context: context.
	pvp receiveConfirmedTimeTickAt: 7.
	self
		assertStat: 'Pulse Resistance'
		base: 0
		equals: 0
		in: pvp
		catalog: catalog
		context: context.
	self
		assert: (pvp
				receiveConfirmedEvent: (CGArmorBrokenEvent
						confirmedFor: #wearer
						wearerArmor: armor
						at: 36.999)) isEmpty.
	self
		assert: (pvp
				receiveConfirmedEvent: (CGArmorBrokenEvent
						confirmedFor: #wearer
						wearerArmor: armor
						at: 37)) notEmpty
]

{ #category : 'tests' }
CGTGExoticGlovesTest >> testTransferenceAllyLockoutAppliesAcrossDifferentWearers [
	| catalog glove otherGlove hive otherHive drone sender otherSender recipient first early ready received reset |
	catalog := ThatGameCatalog buildCatalog.
	glove := self instanceNamed: 'BTSU Datagloves' in: catalog.
	otherGlove := self instanceNamed: 'BTSU Datagloves' in: catalog.
	hive := self instanceNamed: 'Reviver Hive' in: catalog.
	otherHive := self instanceNamed: 'Stinger Hive' in: catalog.
	drone := self instanceNamed: 'Striker Drone' in: catalog.
	sender := CGGearSet
			equippedItems: {glove.
					hive}
			confirmedAt: 0.
	otherSender := CGGearSet
			equippedItems: {otherGlove.
					otherHive}
			confirmedAt: 0.
	recipient := CGGearSet equippedItems: {drone} confirmedAt: 0.
	first := self
			effect: #offerAlliedOverclock
			in: (self
					detonate: hive
					in: sender
					tier: 6
					premade: false
					at: 1000).
	recipient
		receiveConfirmedEvent: (CGGadgetCooldownStartedEvent
				confirmedFor: drone
				tier: 3
				haste: 0
				at: 1000).
	received := first confirmedAt: 1000.
	reset := self
			effect: #resetGadgetCooldown
			in: (recipient receiveConfirmedEvent: received).
	self assert: reset event identicalTo: received.
	self assert: (received factAt: #overclockInvitation) identicalTo: first.
	recipient receiveConfirmedEvent: (reset confirmedAt: 1001).
	self assert: (recipient isGadgetReady: drone).
	early := self
			effect: #offerAlliedOverclock
			in: (self
					detonate: otherHive
					in: otherSender
					tier: 6
					premade: false
					at: 1119).
	self
		assert: (recipient receiveConfirmedEvent: (early confirmedAt: 1119)) isEmpty.
	ready := self
			effect: #offerAlliedOverclock
			in: (self
					detonate: hive
					in: sender
					tier: 6
					premade: false
					at: 1120).
	self
		assert: (recipient receiveConfirmedEvent: (ready confirmedAt: 1120)) first
				durationSeconds
		equals: 15.
	self
		assert: (recipient receiveConfirmedEvent: (first confirmedAt: 1240)) isEmpty
]

{ #category : 'tests' }
CGTGExoticGlovesTest >> testTransferenceHasteUsesTheEffectiveTierAndCanonicalHive [
	| catalog glove hive drone build context base droneBase |
	catalog := ThatGameCatalog buildCatalog.
	glove := self instanceNamed: 'BTSU Datagloves' in: catalog.
	hive := self instanceNamed: 'Reviver Hive' in: catalog.
	drone := self instanceNamed: 'Striker Drone' in: catalog.
	build := CGGearSet
			equippedItems: {glove.
					hive.
					drone}
			confirmedAt: 0.
	context := CGGadgetStatContext
			sourceItem: hive
			recipient: #wearer
			effectiveTier: 0.
	base := self
			stat: 'Gadget Haste'
			base: 0
			in: build
			catalog: catalog
			context: context.
	context := CGGadgetStatContext
			sourceItem: hive
			recipient: #wearer
			effectiveTier: 6.
	self
		assertStat: 'Gadget Haste'
		base: 0
		equals: base + 0.9
		in: build
		catalog: catalog
		context: context.
	context := CGGadgetStatContext
			sourceItem: drone
			recipient: #wearer
			effectiveTier: 0.
	droneBase := self
			stat: 'Gadget Haste'
			base: 0
			in: build
			catalog: catalog
			context: context.
	context := CGGadgetStatContext
			sourceItem: drone
			recipient: #wearer
			effectiveTier: 6.
	self
		assertStat: 'Gadget Haste'
		base: 0
		equals: droneBase
		in: build
		catalog: catalog
		context: context
]

{ #category : 'tests' }
CGTGExoticGlovesTest >> testTransferenceRequiresDeploymentAndResetsConfirmedCooldownTokens [
	| catalog glove hive drone build detonation effects reset |
	catalog := ThatGameCatalog buildCatalog.
	glove := self instanceNamed: 'BTSU Datagloves' in: catalog.
	hive := self instanceNamed: 'Reviver Hive' in: catalog.
	drone := self instanceNamed: 'Striker Drone' in: catalog.
	build := CGGearSet
			equippedItems: {glove.
					hive.
					drone}
			confirmedAt: 0.
	detonation := CGGadgetDetonatedEvent
			confirmedFrom: hive
			wearer: #wearer
			effectiveTier: 5
			allies: #(ally)
			premadeParty: true
			at: 1002.
	self should: [ build receiveConfirmedEvent: detonation ] raise: Error.
	build
		receiveConfirmedEvent: (CGGadgetDeployedEvent
				confirmedFor: hive
				at: 1000
				nearby: nil).
	build
		receiveConfirmedEvent: (CGGadgetCooldownStartedEvent
				confirmedFor: hive
				tier: 5
				haste: 0
				at: 1001).
	build
		receiveConfirmedEvent: (CGGadgetCooldownStartedEvent
				confirmedFor: drone
				tier: 5
				haste: 0
				at: 1001).
	effects := build receiveConfirmedEvent: detonation.
	self assert: effects size equals: 3.
	self deny: (build isGadgetDeployed: hive).
	self
		assert: (self effect: #overchargeGadgets in: effects) durationSeconds
		equals: 15.
	{hive.
		drone}
		do: [ :gadget | 
			reset := effects
					detect: [ :effect | effect kind == #resetGadgetCooldown and: [ effect target == gadget ] ].
			self deny: (build isGadgetReady: gadget).
			self assert: reset event identicalTo: detonation.
			build receiveConfirmedEvent: (reset confirmedAt: 1003).
			self assert: (build isGadgetReady: gadget).
			self assert: build gameplayOutcomes last event cause identicalTo: reset ].
	self assert: (build receiveConfirmedEvent: detonation) isEmpty
]

{ #category : 'tests' }
CGTGExoticGlovesTest >> testTransferenceSharesInPvpOnlyWithPremadeAlliesAndWithoutOvercharge [
	| catalog glove hive drone build recipient effects offer |
	catalog := ThatGameCatalog buildCatalog.
	glove := self instanceNamed: 'BTSU Datagloves' in: catalog.
	hive := self instanceNamed: 'Reviver Hive' in: catalog.
	drone := self instanceNamed: 'Striker Drone' in: catalog.
	build := CGGearSet
			equippedItems: {glove.
					hive}
			confirmedAt: 0.
	recipient := CGGearSet equippedItems: {drone} confirmedAt: 0.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 0).
	recipient
		receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 0).
	self
		assert: (self
				detonate: hive
				in: build
				tier: 6
				premade: false
				at: 1000) isEmpty.
	effects := self
			detonate: hive
			in: build
			tier: 6
			premade: true
			at: 1001.
	self assert: (effects collect: #kind) asArray equals: #(offerAlliedOverclock).
	offer := effects first.
	recipient
		receiveConfirmedEvent: (CGGadgetCooldownStartedEvent
				confirmedFor: drone
				tier: 3
				haste: 0
				at: 1001).
	effects := recipient receiveConfirmedEvent: (offer confirmedAt: 1002).
	self assert: (effects collect: #kind) asArray equals: #(resetGadgetCooldown).
	recipient receiveConfirmedEvent: (effects first confirmedAt: 1003).
	self assert: (recipient isGadgetReady: drone)
]

{ #category : 'tests' }
CGTGExoticGlovesTest >> testWeakestLinkUsesCurrentLowestRankAndExcludesPvpAgents [
	| catalog glove weapon build context initial roster |
	catalog := ThatGameCatalog buildCatalog.
	glove := self instanceNamed: 'Overdogs' in: catalog.
	weapon := self instanceNamed: 'Police M4' in: catalog.
	build := CGGearSet
			equippedItems: {glove.
					weapon}.
	context := CGWeaponStatContext sourceItem: weapon recipient: #wearer.
	context target: #support.
	initial := self
			stat: 'Weapon Damage'
			base: 100
			in: build
			catalog: catalog
			context: context.
	roster := {CGCombatEnemy
				actor: #support
				role: #support
				playerAgent: false.
			CGCombatEnemy
				actor: #tank
				role: #tank
				playerAgent: false.
			CGCombatEnemy
				actor: #agent
				role: #other
				playerAgent: true}.
	build
		receiveConfirmedEvent: (CGCombatRosterEvent
				confirmedEnemies: roster
				for: #wearer
				at: 1).
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: initial
		in: build
		catalog: catalog
		context: context.
	context target: #agent.
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: initial * 1.30
		in: build
		catalog: catalog
		context: context.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 2).
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: initial
		in: build
		catalog: catalog
		context: context.
	context target: #support.
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: initial * 1.18
		in: build
		catalog: catalog
		context: context.
	build
		receiveConfirmedEvent: (CGCombatRosterEvent
				confirmedEnemies: #()
				for: #wearer
				at: 3).
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: initial
		in: build
		catalog: catalog
		context: context
]
