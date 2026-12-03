Class {
	#name : 'CGTGSpecializationSituationalPerksTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests-ThatGame',
	#package : 'BVC-Gear-Tests',
	#tag : 'ThatGame'
}

{ #category : 'fixtures' }
CGTGSpecializationSituationalPerksTest >> buildFor: aName selecting: names in: catalog [
	| specialization build |
	specialization := catalog named: aName among: catalog specializations.
	build := CGGearSet equippedItems: #().
	build
		selectSpecialization: specialization
		perks: (names collect: [ :label | specialization perkNamed: label ])
		confirmedAt: 0.
	^ build
]

{ #category : 'fixtures' }
CGTGSpecializationSituationalPerksTest >> cover: position at: aTime [
	^ CGCombatCoverEvent
		confirmedFor: #owner
		state: position
		allies: #()
		inCombat: true
		premadeParty: false
		combatMode: #pve
		at: aTime
]

{ #category : 'fixtures' }
CGTGSpecializationSituationalPerksTest >> instanceNamed: aLabel in: catalog [
	^ (catalog named: aLabel among: catalog items)
		newInstanceAtLevel: 100
		tier: CGItemTier highEnd
		using: (Random seed: 197)
		requests: #()
]

{ #category : 'fixtures' }
CGTGSpecializationSituationalPerksTest >> stat: aLabel base: base context: context in: aBuild catalog: aCatalog [
	| attribute |
	attribute := aCatalog named: aLabel among: aCatalog attributes.
	^ (aBuild
		calculateStat: (aCatalog statRuleFor: attribute)
		base: base
		context: context) value
]

{ #category : 'tests' }
CGTGSpecializationSituationalPerksTest >> testCoverPerksUseTheConfirmedCoverPosition [
	| catalog context |
	catalog := ThatGameCatalog buildCatalog.
	context := CGStatContext sourceItem: nil recipient: #owner.
	#(#('Sharpshooter' 'My Home is My Castle' inCover 0.05) #('Firewall' 'Bull Rush' coverToCover 0.30))
		do: [ :row | 
			| build |
			build := self
					buildFor: row first
					selecting: {row second}
					in: catalog.
			build receiveConfirmedEvent: (self cover: row third at: 1).
			self
				assert: (self
						stat: 'Situational Bonus Armor'
						base: 0
						context: context
						in: build
						catalog: catalog)
				closeTo: row fourth.
			build receiveConfirmedEvent: (self cover: #exposed at: 2).
			self
				assert: (self
						stat: 'Situational Bonus Armor'
						base: 0
						context: context
						in: build
						catalog: catalog)
				equals: 0 ]
]

{ #category : 'tests' }
CGTGSpecializationSituationalPerksTest >> testCrunchTimeCombinesConfirmedCoverHasteWithExternalHasteAtCooldownStart [
	| catalog gadget build ready |
	catalog := ThatGameCatalog buildCatalog.
	gadget := self instanceNamed: 'Mender Seeker' in: catalog.
	build := self
			buildFor: 'Survivalist'
			selecting: #('Crunch Time' 'Triage Specialist')
			in: catalog.
	build equippedItems: {gadget} confirmedAt: 0.
	self
		assert: (self
				stat: 'Outgoing Healing'
				base: 0
				context: (CGStatContext sourceItem: gadget recipient: #owner)
				in: build
				catalog: catalog)
		closeTo: 0.15.
	ready := gadget item cooldownDuration.
	self assert: (build gadgetCooldownRemainingFor: gadget at: 0) closeTo: ready.
	build receiveConfirmedEvent: (self cover: #inCover at: 1).
	build
		receiveConfirmedEvent: (CGGadgetCooldownStartedEvent
				confirmedFor: gadget
				tier: 0
				haste: 0.10
				at: ready).
	self
		assert: (build gadgetCooldownRemainingFor: gadget at: ready)
		closeTo: ready / 1.20.
	build receiveConfirmedEvent: (self cover: #exposed at: ready + 1).
	self
		assert: (build gadgetCooldownRemainingFor: gadget at: ready + 1)
		closeTo: ready / 1.20 - 1
]

{ #category : 'tests' }
CGTGSpecializationSituationalPerksTest >> testDismantlingAmplifiesDamageToConfirmedHostileDevices [
	| catalog weapon build context damage |
	catalog := ThatGameCatalog buildCatalog.
	weapon := self instanceNamed: 'Police M4' in: catalog.
	build := self
			buildFor: 'Technician'
			selecting: #('Dismantling')
			in: catalog.
	build equippedItems: {weapon} confirmedAt: 0.
	context := CGWeaponStatContext sourceItem: weapon recipient: #owner.
	damage := self
			stat: 'Weapon Damage'
			base: 100
			context: context
			in: build
			catalog: catalog.
	#(drone skillProxy robotics)
		do: [ :each | 
			context targetKind: each.
			self
				assert: (self
						stat: 'Weapon Damage'
						base: 100
						context: context
						in: build
						catalog: catalog)
				closeTo: damage * 1.12 ].
	context targetKind: #enemy.
	self
		assert: (self
				stat: 'Weapon Damage'
				base: 100
				context: context
				in: build
				catalog: catalog)
		equals: damage
]

{ #category : 'tests' }
CGTGSpecializationSituationalPerksTest >> testFaradayFieldRequiresADeployedUndisruptedGadgetAndCurrentPartyRange [
	| catalog gadget build ready |
	catalog := ThatGameCatalog buildCatalog.
	gadget := self instanceNamed: 'Assault Turret' in: catalog.
	build := self
			buildFor: 'Technician'
			selecting: #('Faraday Field')
			in: catalog.
	build equippedItems: {gadget} confirmedAt: 0.
	build
		receiveConfirmedEvent: (CGGadgetFieldEvent
				confirmedFor: gadget
				disrupted: false
				partyDistances: {#near -> 2}
				at: 1).
	self assertEmpty: (build gadgetStatusImmunitiesFor: #near).
	ready := gadget item cooldownDuration.
	build
		receiveConfirmedEvent: (CGGadgetDeployedEvent
				confirmedFor: gadget
				at: ready
				nearby: nil).
	build
		receiveConfirmedEvent: (CGGadgetFieldEvent
				confirmedFor: gadget
				disrupted: false
				partyDistances: {#near -> 5.
						#far -> 6}
				at: ready + 1).
	self
		assert: (build gadgetStatusImmunitiesFor: #near) asSet
		equals: #(shock disrupt) asSet.
	self assertEmpty: (build gadgetStatusImmunitiesFor: #far).
	build
		receiveConfirmedEvent: (CGGadgetFieldEvent
				confirmedFor: gadget
				disrupted: true
				partyDistances: {#near -> 1}
				at: ready + 2).
	self assertEmpty: (build gadgetStatusImmunitiesFor: #near).
	build
		receiveConfirmedEvent: (CGGadgetFieldEvent
				confirmedFor: gadget
				disrupted: false
				partyDistances: {#near -> 5}
				at: ready + 3).
	build
		receiveConfirmedEvent: (CGGadgetBrokenEvent confirmedFor: gadget at: ready + 4).
	self assertEmpty: (build gadgetStatusImmunitiesFor: #near)
]

{ #category : 'tests' }
CGTGSpecializationSituationalPerksTest >> testTechnomancyRequiresAnEquippedGadgetAndConfirmedAim [
	| catalog gadget build context |
	catalog := ThatGameCatalog buildCatalog.
	gadget := self instanceNamed: 'Assault Turret' in: catalog.
	build := self
			buildFor: 'Technician'
			selecting: #('Technomancy')
			in: catalog.
	context := CGStatContext sourceItem: gadget recipient: #owner.
	build equippedItems: {gadget} confirmedAt: 0.
	build
		receiveConfirmedEvent: (CGGadgetAimStateEvent
				confirmedFrom: gadget
				by: #owner
				aiming: true
				at: 1).
	self
		assert: (self
				stat: 'Situational Bonus Armor'
				base: 0
				context: context
				in: build
				catalog: catalog)
		closeTo: 0.15.
	build
		receiveConfirmedEvent: (CGGadgetAimStateEvent
				confirmedFrom: gadget
				by: #owner
				aiming: false
				at: 2).
	self
		assert: (self
				stat: 'Situational Bonus Armor'
				base: 0
				context: context
				in: build
				catalog: catalog)
		equals: 0.
	build
		receiveConfirmedEvent: (CGGadgetAimStateEvent
				confirmedFrom: gadget
				by: #owner
				aiming: true
				at: 3).
	build equippedItems: #() confirmedAt: 4.
	build equippedItems: {gadget} confirmedAt: 5.
	self
		assert: (self
				stat: 'Situational Bonus Armor'
				base: 0
				context: context
				in: build
				catalog: catalog)
		equals: 0
]
