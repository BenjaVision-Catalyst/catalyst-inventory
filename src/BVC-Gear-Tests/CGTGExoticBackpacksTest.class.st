Class {
	#name : 'CGTGExoticBackpacksTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'helpers' }
CGTGExoticBackpacksTest >> assertStat: name base: base equals: expected in: build catalog: catalog context: context [
	| actual |
	actual := self
			stat: name
			base: base
			in: build
			catalog: catalog
			context: context.
	self
		assert: (actual closeTo: expected)
		description: [ name , ' expected ' , expected printString , ', received '
				, actual printString ]
]

{ #category : 'helpers' }
CGTGExoticBackpacksTest >> attributeNamed: name in: aCatalog [
	^ aCatalog named: name among: aCatalog attributes
]

{ #category : 'helpers' }
CGTGExoticBackpacksTest >> contextInMode: mode from: item for: actor [
	^ (CGStatContext sourceItem: item recipient: actor)
		combatMode: mode;
		yourself
]

{ #category : 'helpers' }
CGTGExoticBackpacksTest >> damageTakenIn: aBuild at: aTime by: anActor mode: mode with: effects catalog: aCatalog [
	^ (aBuild
		calculateStat: (aCatalog
				statRuleFor: (self attributeNamed: 'Damage Taken' in: aCatalog))
		base: 100
		context: (self
				contextInMode: mode
				from: nil
				for: anActor)
		applyingShotEffects: #()
		applyingTimedEffects: effects
		at: aTime) value
]

{ #category : 'helpers' }
CGTGExoticBackpacksTest >> effectNamed: name in: effects [
	^ effects detect: [ :effect | effect kind == name ]
]

{ #category : 'helpers' }
CGTGExoticBackpacksTest >> instanceNamed: aLabel in: aCatalog [
	^ (aCatalog named: aLabel among: aCatalog items)
		newInstanceUsing: (Random seed: 23)
		requests: #()
]

{ #category : 'helpers' }
CGTGExoticBackpacksTest >> stat: aLabel base: aBase in: aBuild catalog: aCatalog context: aContext [
	^ (aBuild
		calculateStat: (aCatalog
				statRuleFor: (self attributeNamed: aLabel in: aCatalog))
		base: aBase
		context: aContext) value
]

{ #category : 'tests' }
CGTGExoticBackpacksTest >> testAcostaRefundsOnThrowAndStartsTheConfirmedCooldown [
	| catalog bag build pvpBuild context pvp effects refund |
	catalog := ThatGameCatalog buildCatalog.
	bag := self instanceNamed: 'Acosta''s Go-Bag' in: catalog.
	build := CGGearSet equippedItems: {bag}.
	pvpBuild := CGGearSet equippedItems: {bag}.
	context := self
			contextInMode: #pve
			from: nil
			for: #wearer.
	pvp := self
			contextInMode: #pvp
			from: nil
			for: #wearer.
	self
		assertStat: 'Armour Kit Capacity'
		base: 0
		equals: 1
		in: build
		catalog: catalog
		context: context.
	self
		assertStat: 'Grenade Capacity'
		base: 0
		equals: 3
		in: build
		catalog: catalog
		context: context.
	self
		assertStat: 'Ammunition Capacity'
		base: 100
		equals: 125
		in: build
		catalog: catalog
		context: context.
	self
		assertStat: 'Status Effects'
		base: 0
		equals: 0.10
		in: build
		catalog: catalog
		context: context.
	self
		assertStat: 'Gadget Repair'
		base: 100
		equals: 110
		in: build
		catalog: catalog
		context: context.
	effects := self
			throwIn: build
			at: 10
			tier: 4
			mode: #pve.
	self assert: effects size equals: 2.
	refund := self effectNamed: #refundGrenade in: effects.
	self assert: refund value identicalTo: #concussion.
	self assert: refund confirmationKind identicalTo: #grenadeRefunded.
	self
		assert: (self effectNamed: #gadgetTierBonusActivated in: effects) durationSeconds
		equals: 15.
	self
		assertStat: 'Gadget Tier'
		base: 0
		equals: 2
		in: build
		catalog: catalog
		context: context.
	build receiveConfirmedTimeTickAt: 25.
	self
		assertStat: 'Gadget Tier'
		base: 0
		equals: 1
		in: build
		catalog: catalog
		context: context.
	self
		assert: (self
				throwIn: build
				at: 69
				tier: 5
				mode: #pve) isEmpty.
	effects := self
			throwIn: build
			at: 70
			tier: 6
			mode: #pve.
	self
		assert: (self effectNamed: #overchargeGadgets in: effects) durationSeconds
		equals: 15.
	self
		assertStat: 'Armour Kit Capacity'
		base: 0
		equals: 2
		in: pvpBuild
		catalog: catalog
		context: pvp.
	self
		assertStat: 'Ammunition Capacity'
		base: 100
		equals: 120
		in: pvpBuild
		catalog: catalog
		context: pvp.
	self
		assertStat: 'Status Effects'
		base: 0
		equals: 0.06
		in: pvpBuild
		catalog: catalog
		context: pvp.
	effects := self
			throwIn: pvpBuild
			at: 0
			tier: 3
			mode: #pvp.
	self
		assert: (self effectNamed: #gadgetTierBonusActivated in: effects) durationSeconds
		equals: 10.
	effects := self
			throwIn: pvpBuild
			at: 60
			tier: 6
			mode: #pvp.
	self assert: (effects collect: #kind) asArray equals: #(refundGrenade)
]

{ #category : 'tests' }
CGTGExoticBackpacksTest >> testCombatMedicEndsHiveProtectionOnInterruptAndUsesPvpTimings [
	| catalog bag build hive first started ended second completed effects |
	catalog := ThatGameCatalog buildCatalog.
	bag := self instanceNamed: 'Birdie''s Quick Fix Pack' in: catalog.
	build := CGGearSet equippedItems: {bag}.
	hive := CGReviveAttempt
			reviver: #ally
			revived: #wearer
			method: #hive.
	started := build
			receiveConfirmedEvent: (CGReviveEvent
					started: hive
					wearer: #wearer
					combatMode: #pvp
					at: 1).
	self
		assert: ((self
				damageTakenIn: build
				at: 1
				by: #wearer
				mode: #pvp
				with: started
				catalog: catalog) closeTo: 70).
	ended := build
			receiveConfirmedEvent: (CGReviveEvent
					interrupted: hive
					wearer: #wearer
					at: 2).
	self
		assert: (self
				damageTakenIn: build
				at: 2
				by: #wearer
				mode: #pvp
				with: started , ended
				catalog: catalog)
		equals: 100.
	first := CGReviveEvent
			succeeded: hive
			wearer: #wearer
			gadgetTier: 6
			combatMode: #pvp
			at: 3.
	self assert: (build receiveConfirmedEvent: first) isEmpty.
	second := CGReviveAttempt
			reviver: #ally
			revived: #wearer
			method: #hive.
	started := build
			receiveConfirmedEvent: (CGReviveEvent
					started: second
					wearer: #wearer
					combatMode: #pvp
					at: 4).
	completed := build
			receiveConfirmedEvent: (CGReviveEvent
					succeeded: second
					wearer: #wearer
					gadgetTier: 6
					combatMode: #pvp
					at: 5).
	self assert: completed size equals: 2.
	effects := started , completed.
	self
		assert: ((self
				damageTakenIn: build
				at: 7.999
				by: #ally
				mode: #pvp
				with: effects
				catalog: catalog) closeTo: 70).
	self
		assert: (self
				damageTakenIn: build
				at: 8
				by: #ally
				mode: #pvp
				with: effects
				catalog: catalog)
		equals: 100
]

{ #category : 'tests' }
CGTGExoticBackpacksTest >> testCombatMedicProtectsBothReviveParticipantsAndUsesHiveScope [
	| catalog bag hive build context hiveContext manual started succeeded result allEffects |
	catalog := ThatGameCatalog buildCatalog.
	bag := self instanceNamed: 'Birdie''s Quick Fix Pack' in: catalog.
	hive := self instanceNamed: 'Reviver Hive' in: catalog.
	build := CGGearSet
			equippedItems: {bag.
					hive}.
	context := self
			contextInMode: #pve
			from: nil
			for: #wearer.
	hiveContext := self
			contextInMode: #pve
			from: hive
			for: #wearer.
	self
		assertStat: 'Manual Revive Speed'
		base: 0
		equals: 0.80
		in: build
		catalog: catalog
		context: context.
	self
		assertStat: 'Weakened Duration'
		base: 20
		equals: 10
		in: build
		catalog: catalog
		context: context.
	self
		assertStat: 'Gadget Efficiency'
		base: 0
		equals: 0
		in: build
		catalog: catalog
		context: context.
	self
		assertStat: 'Gadget Efficiency'
		base: 0
		equals: 0.45
		in: build
		catalog: catalog
		context: hiveContext.
	manual := CGReviveAttempt
			reviver: #wearer
			revived: #ally
			method: #manual.
	started := build
			receiveConfirmedEvent: (CGReviveEvent
					started: manual
					wearer: #wearer
					at: 1).
	self assert: (started collect: #target) asArray equals: #(wearer ally).
	self
		assert: (self
				damageTakenIn: build
				at: 1
				by: #ally
				mode: #pve
				with: started
				catalog: catalog)
		equals: 50.
	self
		assert: (self
				damageTakenIn: build
				at: 1
				by: #other
				mode: #pve
				with: started
				catalog: catalog)
		equals: 100.
	succeeded := CGReviveEvent
			succeeded: manual
			wearer: #wearer
			gadgetTier: 4
			combatMode: #pve
			at: 2.
	result := build receiveConfirmedEvent: succeeded.
	self assert: result size equals: 3.
	self
		assert: (self effectNamed: #gadgetTierBonusActivated in: result) durationSeconds
		equals: 5.
	self
		assertStat: 'Gadget Tier'
		base: 0
		equals: 2
		in: build
		catalog: catalog
		context: context.
	allEffects := started , result.
	self
		assert: (self
				damageTakenIn: build
				at: 11.999
				by: #ally
				mode: #pve
				with: allEffects
				catalog: catalog)
		equals: 50.
	self
		assert: (self
				damageTakenIn: build
				at: 12
				by: #ally
				mode: #pve
				with: allEffects
				catalog: catalog)
		equals: 100.
	build receiveConfirmedTimeTickAt: 7.
	self
		assertStat: 'Gadget Tier'
		base: 0
		equals: 1
		in: build
		catalog: catalog
		context: context.
	self assert: (build receiveConfirmedEvent: succeeded) isEmpty
]

{ #category : 'tests' }
CGTGExoticBackpacksTest >> testExoticBackpacksHaveCanonicalTypesTalentsAndSocketLayouts [
	| catalog type definitions exotic |
	catalog := ThatGameCatalog buildCatalog.
	type := catalog named: 'Backpack' among: catalog itemTypes.
	exotic := CGItemTier exotic.
	definitions := (catalog itemsOfType: type)
			select: [ :definition | definition allowsTier: exotic ].
	self assert: definitions size equals: 5.
	#(#('Acosta''s Go-Bag' 'One in the Hand… Two in the Bag' 0 2) #('Birdie''s Quick Fix Pack' 'Combat Medic' 0 2) #('Memento' 'Kill Confirmed' 2 0) #('NinjaBike Messenger Backpack' 'Resourceful' 2 0) #('Harrier Pride' 'Harrier Pride' 2 0))
		do: [ :row | 
			| definition instance talent |
			definition := catalog named: row first among: definitions.
			instance := definition newInstanceAtLevel: 100 tier: exotic.
			talent := catalog named: row second among: catalog talents.
			self assert: instance item identicalTo: definition.
			self assert: instance tier identicalTo: exotic.
			self assert: instance type identicalTo: type.
			self assert: instance talents asArray equals: {talent}.
			self assert: instance majorAttributeRolls size equals: row third.
			self assert: instance minorAttributeRolls size equals: row fourth.
			self
				assert: instance fixedAttributes first attribute
				identicalTo: (self attributeNamed: 'Utility' in: catalog).
			self assert: instance sockets size equals: 1.
			self assert: instance sockets first interface label equals: 'Gear Mod'.
			self assert: instance setMembership isNil ]
]

{ #category : 'tests' }
CGTGExoticBackpacksTest >> testGrenadeDefeatsDropDistinctTrophiesAndAddEachHarrierKill [
	| catalog memento harrier grenade trophies effects |
	catalog := ThatGameCatalog buildCatalog.
	memento := CGGearSet equippedItems: {self instanceNamed: 'Memento' in: catalog}.
	harrier := CGGearSet
			equippedItems: {self instanceNamed: 'Harrier Pride' in: catalog}.
	grenade := CGGrenadeResolvedEvent
			confirmedFor: #grenade
			thrownBy: #wearer
			defeatedEnemies: #(enemyOne enemyTwo)
			combatMode: #pvp
			at: 1.
	trophies := memento receiveConfirmedEvent: grenade.
	self assert: (trophies collect: #target) asArray equals: #(enemyOne enemyTwo).
	self
		assert: (trophies
				allSatisfy: [ :trophy | trophy collector == #wearer and: [ trophy event == grenade ] ]).
	effects := harrier receiveConfirmedEvent: grenade.
	self
		assert: (self effectNamed: #harrierStacks in: effects) value
		equals: #(2 0 0 0).
	effects := harrier
			receiveConfirmedEvent: (CGGrenadeResolvedEvent
					confirmedFor: #grenade
					thrownBy: #wearer
					defeats: 60
					combatMode: #pvp
					at: 2).
	self
		assert: (self effectNamed: #harrierStacks in: effects) value
		equals: #(2 0 60 0)
]

{ #category : 'tests' }
CGTGExoticBackpacksTest >> testHarrierConvertsStacksAtTheCapAndReplacesThePreviousConversion [
	| catalog bag weapon build context effects baseline |
	catalog := ThatGameCatalog buildCatalog.
	bag := self instanceNamed: 'Harrier Pride' in: catalog.
	weapon := self
			weaponNamed: 'ACR'
			talent: 'Steady Handed'
			in: catalog.
	build := CGGearSet
			equippedItems: {bag.
					weapon}.
	context := self
			contextInMode: #pve
			from: nil
			for: #wearer.
	baseline := self
			stat: 'Weapon Damage'
			base: 100
			in: build
			catalog: catalog
			context: context.
	1
		to: 45
		do: [ :time | 
			effects := build
					receiveConfirmedEvent: (CGWeaponHitEvent
							confirmedFrom: weapon
							target: #enemy
							at: time
							facts: {#defeatedTarget -> true}) ].
	self
		assert: (self effectNamed: #harrierStacks in: effects) value
		equals: #(60 0 0 0).
	46
		to: 105
		do: [ :time | 
			effects := build
					receiveConfirmedEvent: (CGWearerDamagedEvent
							confirmedFor: #wearer
							amount: 5
							from: #enemy
							at: time) ].
	self
		assert: (self effectNamed: #harrierStacks in: effects) value
		equals: #(0 0 60 20).
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: baseline + 10
		in: build
		catalog: catalog
		context: context.
	self
		assertStat: 'Damage Taken'
		base: 100
		equals: 70
		in: build
		catalog: catalog
		context: context.
	106
		to: 108
		do: [ :time | 
			effects := build
					receiveConfirmedEvent: (CGWearerDamagedEvent
							confirmedFor: #wearer
							amount: 5
							from: #enemy
							at: time) ].
	self
		assert: (self effectNamed: #harrierStacks in: effects) value
		equals: #(0 1 60 20).
	self
		assertStat: 'Damage Taken'
		base: 100
		equals: 69.5
		in: build
		catalog: catalog
		context: context.
	109
		to: 345
		do: [ :time | 
			effects := build
					receiveConfirmedEvent: (CGWearerDamagedEvent
							confirmedFor: #wearer
							amount: 5
							from: #enemy
							at: time) ].
	self
		assert: (self effectNamed: #harrierStacks in: effects) value
		equals: #(0 0 0 80).
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: baseline + 40
		in: build
		catalog: catalog
		context: context.
	self
		assertStat: 'Damage Taken'
		base: 100
		equals: 100
		in: build
		catalog: catalog
		context: context
]

{ #category : 'tests' }
CGTGExoticBackpacksTest >> testHarrierPvpUsesItsSeparateThresholdsAndRegularStackValues [
	| catalog bag weapon build context effects baseline |
	catalog := ThatGameCatalog buildCatalog.
	bag := self instanceNamed: 'Harrier Pride' in: catalog.
	weapon := self
			weaponNamed: 'ACR'
			talent: 'Steady Handed'
			in: catalog.
	build := CGGearSet
			equippedItems: {bag.
					weapon}.
	context := self
			contextInMode: #pvp
			from: nil
			for: #wearer.
	baseline := self
			stat: 'Weapon Damage'
			base: 100
			in: build
			catalog: catalog
			context: context.
	1
		to: 2
		do: [ :time | 
			effects := build
					receiveConfirmedEvent: (CGWeaponHitEvent
							confirmedFrom: weapon
							target: #enemy
							at: time
							facts: {#combatMode -> #pvp}) ].
	self
		assert: (self effectNamed: #harrierStacks in: effects) value
		equals: #(1 0 0 0).
	3
		to: 4
		do: [ :time | 
			effects := build
					receiveConfirmedEvent: (CGWearerDamagedEvent
							confirmedFor: #wearer
							amount: 5
							from: #enemy
							combatMode: #pvp
							at: time) ].
	self
		assert: (self effectNamed: #harrierStacks in: effects) value
		equals: #(1 1 0 0).
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: baseline + 0.4
		in: build
		catalog: catalog
		context: context.
	self
		assertStat: 'Damage Taken'
		base: 100
		equals: 99.7
		in: build
		catalog: catalog
		context: context.
	5
		to: 120
		do: [ :time | 
			effects := build
					receiveConfirmedEvent: (CGWearerDamagedEvent
							confirmedFor: #wearer
							amount: 5
							from: #enemy
							combatMode: #pvp
							at: time) ].
	self
		assert: (self effectNamed: #harrierStacks in: effects) value
		equals: #(0 0 1 59).
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: baseline + 29.5
		in: build
		catalog: catalog
		context: context.
	self
		assertStat: 'Damage Taken'
		base: 100
		equals: 99.5
		in: build
		catalog: catalog
		context: context
]

{ #category : 'tests' }
CGTGExoticBackpacksTest >> testMementoTrophiesCountEquippedCoresAndKeepTheirCause [
	| catalog bag mask weapon build context trophy first second effects armor baseline |
	catalog := ThatGameCatalog buildCatalog.
	bag := self instanceNamed: 'Memento' in: catalog.
	mask := self instanceNamed: 'Gila Guard Mask' in: catalog.
	weapon := self
			weaponNamed: 'ACR'
			talent: 'Steady Handed'
			in: catalog.
	build := CGGearSet
			equippedItems: {bag.
					mask.
					weapon}.
	context := self
			contextInMode: #pve
			from: nil
			for: #wearer.
	baseline := self
			stat: 'Weapon Damage'
			base: 100
			in: build
			catalog: catalog
			context: context.
	trophy := self
			trophyFrom: weapon
			in: build
			at: 1
			mode: #pve.
	self assert: trophy collector identicalTo: #wearer.
	self assert: trophy target identicalTo: #enemy.
	self should: [ trophy collectedBy: #other at: 2 ] raise: Error.
	first := trophy collectedBy: #wearer at: 2.
	effects := build receiveConfirmedEvent: first.
	armor := self effectNamed: #grantBonusArmor in: effects.
	self assert: armor event identicalTo: first.
	self assert: armor armorFraction equals: 0.20.
	self assert: armor durationSeconds equals: 10.
	self
		assert: (self effectNamed: #mementoTrophyStacks in: effects) value
		equals: 1.
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: baseline + 6
		in: build
		catalog: catalog
		context: context.
	self
		assertStat: 'Gadget Efficiency'
		base: 0
		equals: 0.06
		in: build
		catalog: catalog
		context: context.
	self assert: (build receiveConfirmedEvent: first) isEmpty.
	self
		should: [ build receiveConfirmedEvent: (trophy collectedBy: #wearer at: 3) ]
		raise: Error.
	build receiveConfirmedTimeTickAt: 12.
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: baseline + 1
		in: build
		catalog: catalog
		context: context.
	self
		assertStat: 'Armour Regeneration Rate'
		base: 0
		equals: 0.001
		in: build
		catalog: catalog
		context: context.
	second := self
			trophyFrom: weapon
			in: build
			at: 101
			mode: #pve.
	effects := build receiveConfirmedEvent: (second collectedBy: #wearer at: 102).
	self
		assert: (self effectNamed: #mementoTrophyStacks in: effects) value
		equals: 2.
	build receiveConfirmedTimeTickAt: 302.
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: baseline + 2
		in: build
		catalog: catalog
		context: context.
	build receiveConfirmedTimeTickAt: 402.
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: baseline
		in: build
		catalog: catalog
		context: context
]

{ #category : 'tests' }
CGTGExoticBackpacksTest >> testMementoUsesPvpCapAndTrophiesFromTheCurrentEquipmentPeriod [
	| catalog bag weapon build context trophy effects baseline |
	catalog := ThatGameCatalog buildCatalog.
	bag := self instanceNamed: 'Memento' in: catalog.
	weapon := self
			weaponNamed: 'ACR'
			talent: 'Steady Handed'
			in: catalog.
	build := CGGearSet
			equippedItems: {bag.
					weapon}.
	context := self
			contextInMode: #pvp
			from: nil
			for: #wearer.
	baseline := self
			stat: 'Weapon Damage'
			base: 100
			in: build
			catalog: catalog
			context: context.
	1
		to: 18
		do: [ :index | 
			trophy := self
					trophyFrom: weapon
					in: build
					at: index * 2
					mode: #pvp.
			effects := build
					receiveConfirmedEvent: (trophy collectedBy: #wearer at: index * 2 + 1) ].
	self
		assert: (self effectNamed: #mementoTrophyStacks in: effects) value
		equals: 15.
	self
		assert: (self effectNamed: #mementoTrophyStacks in: effects) durationSeconds
		equals: 120.
	self
		assert: (self effectNamed: #grantBonusArmor in: effects) armorFraction
		equals: 0.06.
	self
		assert: (self effectNamed: #grantBonusArmor in: effects) durationSeconds
		equals: 8.
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: baseline + 19
		in: build
		catalog: catalog
		context: context.
	trophy := self
			trophyFrom: weapon
			in: build
			at: 38
			mode: #pvp.
	build equippedItems: {weapon} confirmedAt: 39.
	build
		equippedItems: {bag.
				weapon}
		confirmedAt: 40.
	self
		assert: (build receiveConfirmedEvent: (trophy collectedBy: #wearer at: 41)) isEmpty.
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: baseline
		in: build
		catalog: catalog
		context: context
]

{ #category : 'tests' }
CGTGExoticBackpacksTest >> testResourcefulAddsOnePieceToEachRepresentedSet [
	| catalog bag mask brand otherBrand classified pieces activation threshold build |
	catalog := ThatGameCatalog buildCatalog.
	bag := self instanceNamed: 'NinjaBike Messenger Backpack' in: catalog.
	mask := self instanceNamed: 'Gila Guard Mask' in: catalog.
	brand := mask setMembership.
	otherBrand := (self instanceNamed: 'Wyvern Wear Mask' in: catalog)
			setMembership.
	threshold := CGSetBonus
			pieces: 4
			attributes: #()
			talents: #().
	classified := CGClassifiedSet new
			pieceBonuses: {threshold};
			yourself.
	pieces := (1 to: 3)
			collect: [ :each | 
				CGGear new
					type: CGGearType new;
					setMembership: classified;
					newInstance ].
	build := CGGearSet
			equippedItems: {mask.
					bag} , pieces.
	activation := build activationFor: brand.
	self assert: activation equippedPieces equals: {mask}.
	self assert: activation substitutingPieces equals: {bag}.
	self assert: activation pieceCount equals: 2.
	activation := build activationFor: classified.
	self assert: activation equippedPieces equals: pieces asArray.
	self assert: activation substitutingPieces equals: {bag}.
	self assert: activation pieceCount equals: 4.
	self assert: activation activeBonuses equals: {threshold}.
	self assert: (build activationFor: otherBrand) pieceCount equals: 0.
	self assert: build setActivations size equals: 2.
	self assert: bag setMembership isNil.
	build equippedItems: {mask} , pieces.
	self assert: (build activationFor: brand) pieceCount equals: 1.
	self assert: (build activationFor: classified) activeBonuses isEmpty
]

{ #category : 'helpers' }
CGTGExoticBackpacksTest >> throwIn: aBuild at: time tier: tier mode: mode [
	^ aBuild
		receiveConfirmedEvent: (CGGrenadeThrownEvent
				confirmedFor: #wearer
				grenade: #concussion
				gadgetTier: tier
				combatMode: mode
				at: time)
]

{ #category : 'helpers' }
CGTGExoticBackpacksTest >> trophyFrom: weapon in: aBuild at: time mode: mode [
	| defeat effects |
	defeat := CGWeaponHitEvent
			confirmedFrom: weapon
			target: #enemy
			at: time
			facts: {#attacker -> #wearer.
					#combatMode -> mode.
					#defeatedTarget -> true}.
	effects := aBuild receiveConfirmedEvent: defeat.
	^ self effectNamed: #dropTrophy in: effects
]

{ #category : 'helpers' }
CGTGExoticBackpacksTest >> weaponNamed: aLabel talent: aTalentLabel in: aCatalog [
	| definition talent |
	definition := aCatalog named: aLabel among: aCatalog items.
	talent := aCatalog named: aTalentLabel among: aCatalog talents.
	^ definition
		newInstanceUsing: (Random seed: 23)
		requests: {CGTalentSelectionRequest slot: definition talentSlots first talent: talent}
]
