Class {
	#name : 'CGTGFutureInitiativeTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'fixtures' }
CGTGFutureInitiativeTest >> contextFor: actor armor: points [
	^ (CGStatContext sourceItem: nil recipient: actor)
		wearerArmor: (CGArmorSnapshot
				of: actor
				current: points
				maximum: 1000);
		yourself
]

{ #category : 'fixtures' }
CGTGFutureInitiativeTest >> damageIn: aBuild attribute: aLabel context: aContext effects: effects catalog: catalog [
	^ (aBuild
		calculateStat: (catalog
				statRuleFor: (catalog named: aLabel among: catalog attributes))
		base: 100
		context: aContext
		applyingTimedEffects: effects) value
]

{ #category : 'fixtures' }
CGTGFutureInitiativeTest >> pieces: suffixes in: catalog [
	^ suffixes
		collect: [ :suffix | 
			(catalog named: 'Future Initiative ' , suffix among: catalog items)
				newInstanceAtLevel: 100
				tier: CGItemTier gearSet
				using: (Random seed: 23)
				requests: #() ]
]

{ #category : 'tests' }
CGTGFutureInitiativeTest >> testAllyRepairsShareActualPointsWithinFiveMetresWithoutReentering [
	| catalog pieces build repair effects confirmation |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self pieces: #('Mask' 'Gloves' 'Kneepads' 'Backpack') in: catalog.
	build := CGGearSet equippedItems: pieces confirmedAt: 0.
	build
		receiveConfirmedEvent: (CGProximityChangedEvent
				confirmedFor: #wearer
				allies: {#original -> 7.
						#near -> 5.
						#far -> 5.01}
				nearestEligibleGadgetMetres: nil
				at: 1).
	repair := CGActorRepairedEvent
			confirmedFrom: #wearer
			to: #original
			amount: 100
			allied: true
			tier: 6
			combatMode: #pve
			at: 2.
	effects := build receiveConfirmedEvent: repair.
	self assert: (effects collect: #target) asArray equals: #(wearer near).
	self assert: (effects collect: #value) asArray equals: #(120.0 120.0).
	self assert: effects first event identicalTo: repair.
	confirmation := CGActorRepairedEvent
			confirmedFrom: #wearer
			to: #near
			amount: 120
			allied: true
			tier: 6
			combatMode: #pve
			at: 3
			cause: effects second.
	self assert: (build receiveConfirmedEvent: confirmation) isEmpty.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 4).
	repair := CGActorRepairedEvent
			confirmedFrom: #wearer
			to: #original
			amount: 100
			allied: true
			tier: 6
			combatMode: #pvp
			at: 5.
	effects := build receiveConfirmedEvent: repair.
	self assert: (effects collect: #value) asArray equals: #(60.0 60.0)
]

{ #category : 'tests' }
CGTGFutureInitiativeTest >> testFullArmorDamageAndAllyRevocationWhenTheSetDropsBelowFour [
	| catalog pieces build ally nearby grants revocations |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self pieces: #('Mask' 'Gloves' 'Kneepads' 'Vest') in: catalog.
	build := CGGearSet equippedItems: pieces confirmedAt: 0.
	nearby := CGProximityChangedEvent
			confirmedFor: #wearer
			allies: {#ally -> 8}
			nearestEligibleGadgetMetres: nil
			at: 1.
	grants := build receiveConfirmedEvent: nearby.
	self assert: (grants collect: #kind) asArray equals: #(grantSustainedStatBonus).
	self
		assert: ((self
				damageIn: build
				attribute: 'Weapon Damage'
				context: (self contextFor: #wearer armor: 1000)
				effects: #()
				catalog: catalog) closeTo: 125).
	self
		assert: (self
				damageIn: build
				attribute: 'Weapon Damage'
				context: (self contextFor: #wearer armor: 999)
				effects: #()
				catalog: catalog)
		equals: 100.
	ally := CGGearSet equippedItems: #() confirmedAt: 1.
	self
		assert: ((self
				damageIn: ally
				attribute: 'Gadget Damage'
				context: (self contextFor: #ally armor: 1000)
				effects: grants
				catalog: catalog) closeTo: 125).
	self
		assert: (self
				damageIn: ally
				attribute: 'Gadget Damage'
				context: (self contextFor: #ally armor: 999)
				effects: grants
				catalog: catalog)
		equals: 100.
	build equippedItems: (pieces first: 3) confirmedAt: 2.
	revocations := build receiveConfirmedTimeTickAt: 3.
	self
		assert: (revocations collect: #kind) asArray
		equals: #(revokeSustainedStatBonus).
	self
		assert: revocations first timedStatReplacementKey
		identicalTo: grants first timedStatReplacementKey.
	self assert: (build receiveConfirmedTimeTickAt: 4) isEmpty.
	ally receiveConfirmedTimeTickAt: 3.
	self
		assert: (self
				damageIn: ally
				attribute: 'Gadget Damage'
				context: (self contextFor: #ally armor: 1000)
				effects: grants , revocations
				catalog: catalog)
		equals: 100
]

{ #category : 'tests' }
CGTGFutureInitiativeTest >> testPvpUsesItsDamageProfileAndUpdatesTheGrantWhenTheChestLeaves [
	| catalog pieces build ally grants updated |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self
			pieces: #('Mask' 'Gloves' 'Kneepads' 'Vest' 'Backpack')
			in: catalog.
	build := CGGearSet equippedItems: pieces confirmedAt: 0.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 1).
	grants := build
			receiveConfirmedEvent: (CGProximityChangedEvent
					confirmedFor: #wearer
					allies: {#ally -> 5}
					nearestEligibleGadgetMetres: nil
					at: 2).
	ally := CGGearSet equippedItems: #() confirmedAt: 0.
	ally receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 2).
	self
		assert: ((self
				damageIn: ally
				attribute: 'Weapon Damage'
				context: (self contextFor: #ally armor: 1000)
				effects: grants
				catalog: catalog) closeTo: 114).
	build equippedItems: (pieces first: 3) , {pieces last} confirmedAt: 3.
	updated := build receiveConfirmedTimeTickAt: 4.
	self
		assert: (updated collect: #kind) asArray
		equals: #(grantSustainedStatBonus).
	self
		assert: updated first timedStatReplacementKey
		identicalTo: grants first timedStatReplacementKey.
	ally receiveConfirmedTimeTickAt: 4.
	self
		assert: ((self
				damageIn: ally
				attribute: 'Weapon Damage'
				context: (self contextFor: #ally armor: 1000)
				effects: grants , updated
				catalog: catalog) closeTo: 110)
]

{ #category : 'tests' }
CGTGFutureInitiativeTest >> testTwoPiecesIncreaseActualGadgetRepair [
	| catalog pieces build repair context |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self pieces: #('Mask' 'Gloves') in: catalog.
	build := CGGearSet equippedItems: pieces.
	repair := catalog
			statRuleFor: (catalog named: 'Gadget Repair' among: catalog attributes).
	context := CGStatContext sourceItem: nil recipient: #wearer.
	self
		assert: (build
				calculateStat: repair
				base: 100
				context: context) value >= 130
]
