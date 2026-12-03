Class {
	#name : 'CGTGExoticKneepadsTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'assertions' }
CGTGExoticKneepadsTest >> assertStat: aLabel base: aBase equals: expected in: aBuild catalog: aCatalog context: aContext [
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
CGTGExoticKneepadsTest >> effect: aKind in: someEffects [
	^ someEffects detect: [ :effect | effect kind == aKind ]
]

{ #category : 'fixtures' }
CGTGExoticKneepadsTest >> instanceNamed: aLabel in: aCatalog [
	^ (aCatalog named: aLabel among: aCatalog items)
		newInstanceUsing: (Random seed: 23)
		requests: #()
]

{ #category : 'assertions' }
CGTGExoticKneepadsTest >> stat: aLabel base: aBase in: aBuild catalog: aCatalog context: aContext [
	| attribute |
	attribute := aCatalog named: aLabel among: aCatalog attributes.
	^ (aBuild
		calculateStat: (aCatalog statRuleFor: attribute)
		base: aBase
		context: aContext) value
]

{ #category : 'tests' }
CGTGExoticKneepadsTest >> testEscapePlanUsesStrongestTimedBonusAndKeepsItAfterMoving [
	| catalog knee build context |
	catalog := ThatGameCatalog buildCatalog.
	knee := self instanceNamed: 'Acosta Kneepads' in: catalog.
	build := CGGearSet equippedItems: {knee} confirmedAt: 0.
	context := CGMovementStatContext sourceItem: nil recipient: #wearer.
	build
		receiveConfirmedEvent: (CGWearerMotionEvent
				confirmedFor: #wearer
				stationary: true
				at: 0).
	build
		receiveConfirmedEvent: (CGTraversalCompletedEvent
				confirmedFor: #wearer
				action: #climb
				drawnWeapon: nil
				armor: nil
				at: 4).
	self
		assertStat: 'Movement Speed'
		base: 10
		equals: 11
		in: build
		catalog: catalog
		context: context.
	build receiveConfirmedTimeTickAt: 5.
	self
		assertStat: 'Movement Speed'
		base: 10
		equals: 12
		in: build
		catalog: catalog
		context: context.
	build
		receiveConfirmedEvent: (CGWearerMotionEvent
				confirmedFor: #wearer
				stationary: false
				at: 6).
	build
		receiveConfirmedEvent: (CGStatusAppliedEvent
				confirmed: #bleed
				from: #enemy
				target: #wearer
				at: 7
				wearer: #wearer
				inCombat: true
				cause: nil).
	self
		assertStat: 'Movement Speed'
		base: 10
		equals: 12
		in: build
		catalog: catalog
		context: context.
	context otherMovementBonusActive: true.
	self
		assertStat: 'Movement Speed'
		base: 10
		equals: 10
		in: build
		catalog: catalog
		context: context.
	context otherMovementBonusActive: false.
	build receiveConfirmedTimeTickAt: 10.
	self
		assertStat: 'Movement Speed'
		base: 10
		equals: 11
		in: build
		catalog: catalog
		context: context.
	build receiveConfirmedTimeTickAt: 12.
	self
		assertStat: 'Movement Speed'
		base: 10
		equals: 10
		in: build
		catalog: catalog
		context: context.
	self
		assertStat: 'Status Movement Impairment'
		base: 0.4
		equals: 0.2
		in: build
		catalog: catalog
		context: context.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 13).
	self
		assertStat: 'Movement Speed'
		base: 10
		equals: 10.6
		in: build
		catalog: catalog
		context: context.
	self
		assertStat: 'Status Movement Impairment'
		base: 0.4
		equals: 0.28
		in: build
		catalog: catalog
		context: context
]

{ #category : 'tests' }
CGTGExoticKneepadsTest >> testImperviousEmitsDistinctWearerAndAllyGrantsAtTheModeRadius [
	| catalog knee build grant pvp revoke stat context |
	catalog := ThatGameCatalog buildCatalog.
	knee := self instanceNamed: 'Nurse''s Kneepads' in: catalog.
	build := CGGearSet equippedItems: {knee} confirmedAt: 0.
	stat := catalog
			statRuleFor: (catalog named: 'Hazard Protection' among: catalog attributes).
	grant := build
			receiveConfirmedEvent: (CGProximityChangedEvent
					confirmedFor: #wearer
					allies: {#near -> 10.
							#far -> 30.
							#tooFar -> 30.01}
					nearestEligibleGadgetMetres: nil
					at: 1).
	self assert: (grant collect: #target) asSet equals: #(wearer near) asSet.
	context := CGStatContext sourceItem: nil recipient: #near.
	self
		assert: ((build
				calculateStat: stat
				base: 0
				context: context
				applyingTimedEffects: grant) value closeTo: 0.40).
	pvp := build
			receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 2).
	self
		assert: ((pvp select: [ :effect | effect kind == #grantSustainedStatBonus ])
				collect: #target) asSet
		equals: #(wearer near far) asSet.
	context := CGStatContext sourceItem: nil recipient: #far.
	self
		assert: ((build
				calculateStat: stat
				base: 0
				context: context
				applyingTimedEffects: grant , pvp) value closeTo: 0.40).
	revoke := build
			receiveConfirmedEvent: (CGProximityChangedEvent
					confirmedFor: #wearer
					allies: {#near -> 10.
							#far -> 30.01}
					nearestEligibleGadgetMetres: nil
					at: 3).
	self
		assert: (self effect: #revokeSustainedStatBonus in: revoke) target
		identicalTo: #far.
	self
		assert: (build
				calculateStat: stat
				base: 0
				context: context
				applyingTimedEffects: grant , pvp , revoke) value
		equals: 0
]

{ #category : 'tests' }
CGTGExoticKneepadsTest >> testKneepadLayoutsUseCanonicalTalentsAndSeparateAttributePools [
	| catalog type pieces tier |
	catalog := ThatGameCatalog buildCatalog.
	type := catalog named: 'Kneepads' among: catalog itemTypes.
	tier := CGItemTier exotic.
	pieces := (catalog itemsOfType: type) select: [ :item | item allowsTier: tier ].
	self assert: pieces size equals: 5.
	#(#('Sawyer''s Kneepads' 'Stand Your Ground' 'Armour') #('Acosta Kneepads' 'Escape Plan' 'Armour') #('Blacklisters' 'Ostracize' 'Weapon Damage Bonus') #('Nurse''s Kneepads' 'Impervious' 'Weapon Damage Bonus') #('NinjaBike Messenger Kneepads' 'Parkour!' 'Weapon Damage Bonus'))
		do: [ :row | 
			| definition layout carried talent |
			definition := catalog named: row first among: pieces.
			layout := definition attributeLayout.
			carried := definition newInstanceAtLevel: 100 tier: tier.
			talent := catalog named: row second among: catalog talents.
			self assert: carried item identicalTo: definition.
			self assert: carried talents asArray equals: {talent}.
			self assert: carried sockets isEmpty.
			self assert: carried setMembership isNil.
			self assert: layout majorSlots size equals: 1.
			self
				assert: layout majorSlots first rules first attribute label
				equals: row third.
			self assert: layout minorSlots size equals: 2 ].
	type := (catalog named: 'Acosta Kneepads' among: pieces) attributeLayout.
	self
		assert: (type minorSlots first rules collect: [ :rule | rule attribute label ]) asSet
		equals: #('Critical Hit Chance' 'Critical Hit Damage' 'Headshot Damage' 'Weapon Handling')
				asSet.
	self
		assert: (type minorSlots second rules collect: [ :rule | rule attribute label ]) asSet
		equals: #('Armour Regeneration' 'Explosive Resistance' 'Hazard Protection' 'Health')
				asSet
]

{ #category : 'tests' }
CGTGExoticKneepadsTest >> testOstracizePvpUsesPublishedMagnitudesAndFourSecondExpiry [
	| catalog knee weapon build foes outgoing incoming initial effects |
	catalog := ThatGameCatalog buildCatalog.
	knee := self instanceNamed: 'Blacklisters' in: catalog.
	weapon := self instanceNamed: 'Police M4' in: catalog.
	build := CGGearSet
			equippedItems: {knee.
					weapon}.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 0).
	foes := #(firstEnemy secondEnemy)
			collect: [ :actor | 
				CGCombatEnemy
					actor: actor
					role: #other
					playerAgent: true ].
	outgoing := CGWeaponStatContext sourceItem: weapon recipient: #wearer.
	outgoing target: #secondEnemy.
	incoming := CGIncomingDamageStatContext
			recipient: #wearer
			enemyDistanceMetres: 5.
	incoming attackingActor: #firstEnemy.
	initial := self
			stat: 'Weapon Damage'
			base: 100
			in: build
			catalog: catalog
			context: outgoing.
	build
		receiveConfirmedEvent: (CGCombatRosterEvent
				confirmedEnemies: foes
				for: #wearer
				at: 1).
	effects := build
			receiveConfirmedEvent: (CGWeaponHitEvent
					confirmedFrom: weapon
					target: #firstEnemy
					at: 2
					facts: {#damage -> 20}).
	self
		assert: (self effect: #ostracizeMarked in: effects) durationSeconds
		equals: 4.
	self
		assertStat: 'Damage Taken'
		base: 100
		equals: 320
		in: build
		catalog: catalog
		context: incoming.
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: initial * 1.22
		in: build
		catalog: catalog
		context: outgoing.
	effects := build receiveConfirmedTimeTickAt: 6.
	self
		assert: (self effect: #ostracizeMarkCleared in: effects) target
		identicalTo: #firstEnemy.
	self
		assertStat: 'Damage Taken'
		base: 100
		equals: 100
		in: build
		catalog: catalog
		context: incoming
]

{ #category : 'tests' }
CGTGExoticKneepadsTest >> testOstracizeRetainsTheFirstMarkAndClearsWhenOneEnemyRemains [
	| catalog knee weapon build foes outgoing incoming initial hit marked effects |
	catalog := ThatGameCatalog buildCatalog.
	knee := self instanceNamed: 'Blacklisters' in: catalog.
	weapon := self instanceNamed: 'Police M4' in: catalog.
	build := CGGearSet
			equippedItems: {knee.
					weapon}.
	foes := #(firstEnemy secondEnemy)
			collect: [ :actor | 
				CGCombatEnemy
					actor: actor
					role: #other
					playerAgent: false ].
	outgoing := CGWeaponStatContext sourceItem: weapon recipient: #wearer.
	outgoing target: #secondEnemy.
	incoming := CGIncomingDamageStatContext
			recipient: #wearer
			enemyDistanceMetres: 5.
	incoming attackingActor: #firstEnemy.
	initial := self
			stat: 'Weapon Damage'
			base: 100
			in: build
			catalog: catalog
			context: outgoing.
	build
		receiveConfirmedEvent: (CGCombatRosterEvent
				confirmedEnemies: foes
				for: #wearer
				at: 1).
	hit := CGWeaponHitEvent
			confirmedFrom: weapon
			target: #firstEnemy
			at: 2
			facts: {#damage -> 20}.
	marked := self effect: #ostracizeMarked in: (build receiveConfirmedEvent: hit).
	self assert: marked event identicalTo: hit.
	self assert: marked target identicalTo: #firstEnemy.
	self assert: marked durationSeconds equals: 15.
	self
		assertStat: 'Damage Taken'
		base: 100
		equals: 700
		in: build
		catalog: catalog
		context: incoming.
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: initial * 1.20
		in: build
		catalog: catalog
		context: outgoing.
	effects := build
			receiveConfirmedEvent: (CGWeaponHitEvent
					confirmedFrom: weapon
					target: #secondEnemy
					at: 3
					facts: {#damage -> 20}).
	self deny: (effects anySatisfy: [ :effect | effect kind == #ostracizeMarked ]).
	incoming attackingActor: #secondEnemy.
	self
		assertStat: 'Damage Taken'
		base: 100
		equals: 100
		in: build
		catalog: catalog
		context: incoming.
	effects := build
			receiveConfirmedEvent: (CGCombatRosterEvent
					confirmedEnemies: {foes first}
					for: #wearer
					at: 4).
	self
		assert: (self effect: #ostracizeMarkCleared in: effects) target
		identicalTo: #firstEnemy.
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: initial
		in: build
		catalog: catalog
		context: outgoing
]

{ #category : 'tests' }
CGTGExoticKneepadsTest >> testParkourPvpSupportsExistingCoverCompletionAndIgnoresClimbing [
	| catalog knee build armor effects grant |
	catalog := ThatGameCatalog buildCatalog.
	knee := self instanceNamed: 'NinjaBike Messenger Kneepads' in: catalog.
	build := CGGearSet equippedItems: {knee}.
	armor := CGArmorSnapshot
			of: #wearer
			current: 500
			maximum: 1000.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 0).
	effects := build
			receiveConfirmedEvent: (CGTraversalCompletedEvent
					confirmedFor: #wearer
					action: #climb
					drawnWeapon: nil
					armor: armor
					at: 1).
	self assert: effects isEmpty.
	effects := build
			receiveConfirmedEvent: (CGCoverMoveCompletedEvent
					confirmedWithArmor: armor
					nearestEnemyMetres: 12
					allies: #()
					combatMode: #pvp
					at: 2).
	self assert: effects size equals: 1.
	grant := self effect: #grantBonusArmorPoints in: effects.
	self assert: grant value equals: 300.
	self assert: grant durationSeconds equals: 3
]

{ #category : 'tests' }
CGTGExoticKneepadsTest >> testParkourReloadKeepsItsCauseAndDoesNotTriggerBackfireBleed [
	| catalog knee weapon build armor traversal reload effect reloaded normal |
	catalog := ThatGameCatalog buildCatalog.
	knee := self instanceNamed: 'NinjaBike Messenger Kneepads' in: catalog.
	weapon := self instanceNamed: 'Backfire' in: catalog.
	build := CGGearSet
			equippedItems: {knee.
					weapon}.
	armor := CGArmorSnapshot
			of: #wearer
			current: 500
			maximum: 1000.
	build
		receiveConfirmedEvent: (CGWeaponHitEvent
				confirmedFrom: weapon
				target: #enemy
				at: 1
				facts: {#damage -> 20}).
	traversal := CGTraversalCompletedEvent
			confirmedFor: #wearer
			action: #vault
			drawnWeapon: weapon
			armor: armor
			at: 2.
	effect := build receiveConfirmedEvent: traversal.
	reload := self effect: #refillMagazine in: effect.
	self assert: reload event identicalTo: traversal.
	self assert: reload target identicalTo: weapon.
	self assert: (self effect: #grantBonusArmorPoints in: effect) value equals: 250.
	self
		assert: (self effect: #grantBonusArmorPoints in: effect) durationSeconds
		equals: 5.
	reloaded := reload
			confirmedAt: 2
			reloadFacts: {#roundsBeforeReload -> 0.
					#magazineCapacity -> 50.
					#roundsAfterReload -> 50}.
	self assert: reloaded cause identicalTo: reload.
	self assert: (reloaded factAt: #viaParkour) == true.
	self assert: (build receiveConfirmedEvent: reloaded) isEmpty.
	normal := CGWeaponReloadEvent
			confirmedFrom: weapon
			at: 3
			facts: {#wearer -> #wearer.
					#roundsBeforeReload -> 40.
					#magazineCapacity -> 50.
					#roundsAfterReload -> 50}.
	self assert: (build receiveConfirmedEvent: normal) first value equals: #bleed
]

{ #category : 'tests' }
CGTGExoticKneepadsTest >> testStandYourGroundAccruesRetainsAndDecaysStationaryStacks [
	| catalog knee weapon build context initial |
	catalog := ThatGameCatalog buildCatalog.
	knee := self instanceNamed: 'Sawyer''s Kneepads' in: catalog.
	weapon := self instanceNamed: 'Police M4' in: catalog.
	build := CGGearSet
			equippedItems: {knee.
					weapon}
			confirmedAt: 0.
	context := CGWeaponStatContext sourceItem: weapon recipient: #wearer.
	initial := self
			stat: 'Weapon Damage'
			base: 100
			in: build
			catalog: catalog
			context: context.
	self
		assertStat: 'Explosive Stagger Resistance'
		base: 0
		equals: 1
		in: build
		catalog: catalog
		context: context.
	build
		receiveConfirmedEvent: (CGWearerMotionEvent
				confirmedFor: #wearer
				stationary: true
				at: 1).
	build receiveConfirmedTimeTickAt: 5.999.
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: initial * 1.12
		in: build
		catalog: catalog
		context: context.
	build
		receiveConfirmedEvent: (CGWearerMotionEvent
				confirmedFor: #wearer
				stationary: true
				at: 6).
	build receiveConfirmedTimeTickAt: 12.
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: initial * 1.30
		in: build
		catalog: catalog
		context: context.
	build
		receiveConfirmedEvent: (CGWearerMotionEvent
				confirmedFor: #wearer
				stationary: false
				at: 13).
	build receiveConfirmedTimeTickAt: 16.
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: initial * 1.21
		in: build
		catalog: catalog
		context: context.
	build
		receiveConfirmedEvent: (CGWearerMotionEvent
				confirmedFor: #wearer
				stationary: true
				at: 17).
	build receiveConfirmedTimeTickAt: 18.
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: initial * 1.21
		in: build
		catalog: catalog
		context: context.
	build
		receiveConfirmedEvent: (CGWearerMotionEvent
				confirmedFor: #wearer
				stationary: false
				at: 19).
	build receiveConfirmedTimeTickAt: 29.
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: initial
		in: build
		catalog: catalog
		context: context
]
