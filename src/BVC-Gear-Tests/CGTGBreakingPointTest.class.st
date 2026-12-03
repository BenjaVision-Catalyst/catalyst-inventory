Class {
	#name : 'CGTGBreakingPointTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'assertions' }
CGTGBreakingPointTest >> assertStat: aLabel base: aBase equals: expected in: aBuild catalog: aCatalog context: aContext [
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
CGTGBreakingPointTest >> effect: aKind in: someEffects [
	^ someEffects detect: [ :effect | effect kind == aKind ]
]

{ #category : 'fixtures' }
CGTGBreakingPointTest >> hit: aWeapon capacity: rounds at: aTime [
	^ CGWeaponHitEvent
		confirmedFrom: aWeapon
		target: #enemy
		at: aTime
		facts: {#damage -> 10.
				#magazineCapacity -> rounds}
]

{ #category : 'fixtures' }
CGTGBreakingPointTest >> instanceNamed: aLabel in: aCatalog [
	^ (aCatalog named: aLabel among: aCatalog items)
		newInstanceUsing: (Random seed: 23)
		requests: #()
]

{ #category : 'fixtures' }
CGTGBreakingPointTest >> pieces: suffixes in: catalog [
	^ suffixes
		collect: [ :suffix | 
			(catalog named: 'Breaking Point ' , suffix among: catalog items)
				newInstanceAtLevel: 100
				tier: CGItemTier gearSet
				using: (Random seed: 23)
				requests: #() ]
]

{ #category : 'fixtures' }
CGTGBreakingPointTest >> reload: aWeapon capacity: rounds at: aTime [
	^ CGWeaponReloadEvent
		confirmedFrom: aWeapon
		magazineCapacity: rounds
		roundsBeforeReload: 0
		roundsAfterReload: rounds
		at: aTime
]

{ #category : 'assertions' }
CGTGBreakingPointTest >> stat: aLabel base: aBase in: aBuild catalog: aCatalog context: aContext [
	| attribute |
	attribute := aCatalog named: aLabel among: aCatalog attributes.
	^ (aBuild
		calculateStat: (aCatalog statRuleFor: attribute)
		base: aBase
		context: aContext) value
]

{ #category : 'tests' }
CGTGBreakingPointTest >> testOnPointCapsPveStacksAtTheMagazineAndRefillsOnExpiry [
	| catalog pieces rifle build context baseline handling reload effects started refill |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self pieces: #('Mask' 'Gloves' 'Kneepads' 'Backpack') in: catalog.
	rifle := self instanceNamed: 'Classic M1A' in: catalog.
	build := CGGearSet equippedItems: pieces , {rifle} confirmedAt: 0.
	context := CGStatContext sourceItem: rifle recipient: #wearer.
	baseline := self
			stat: 'Weapon Damage'
			base: 100
			in: build
			catalog: catalog
			context: context.
	handling := self
			stat: 'Weapon Handling'
			base: 0
			in: build
			catalog: catalog
			context: context.
	1
		to: 3
		do: [ :i | 
			self
				assert: (self
						effect: #onPointStacksChanged
						in: (build
								receiveConfirmedEvent: (self
										hit: rifle
										capacity: 3
										at: i))) value
				equals: i ].
	self
		deny: ((build
				receiveConfirmedEvent: (self
						hit: rifle
						capacity: 3
						at: 4)) anySatisfy: [ :effect | effect kind == #onPointStacksChanged ]).
	reload := self
			reload: rifle
			capacity: 3
			at: 5.
	effects := build receiveConfirmedEvent: reload.
	started := self effect: #onPointActivated in: effects.
	self assert: started value equals: 3.
	self assert: started durationSeconds equals: 20.
	refill := self effect: #refillMagazine in: effects.
	self assert: refill event identicalTo: reload.
	self assert: refill target identicalTo: rifle.
	build receiveConfirmedEvent: (refill confirmedAt: 5).
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: baseline + 27
		in: build
		catalog: catalog
		context: context.
	self
		assertStat: 'Weapon Handling'
		base: 0
		equals: handling + 0.06
		in: build
		catalog: catalog
		context: context.
	self
		deny: ((build
				receiveConfirmedEvent: (self
						hit: rifle
						capacity: 3
						at: 6)) anySatisfy: [ :effect | effect kind == #onPointStacksChanged ]).
	self assert: (build receiveConfirmedTimeTickAt: 24.999) isEmpty.
	effects := build receiveConfirmedTimeTickAt: 25.
	self
		assert: (self effect: #refillMagazine in: effects) target
		identicalTo: rifle.
	self assert: (self effect: #onPointEnded in: effects) target identicalTo: rifle.
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: baseline
		in: build
		catalog: catalog
		context: context
]

{ #category : 'tests' }
CGTGBreakingPointTest >> testPveChestOnlyLengthensTheBonusAndASecondReloadCancelsIt [
	| catalog pieces rifle build context baseline activation effects |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self pieces: #('Mask' 'Gloves' 'Kneepads' 'Vest') in: catalog.
	rifle := self instanceNamed: 'Model 700' in: catalog.
	build := CGGearSet equippedItems: pieces , {rifle} confirmedAt: 0.
	context := CGStatContext sourceItem: rifle recipient: #wearer.
	baseline := self
			stat: 'Weapon Damage'
			base: 100
			in: build
			catalog: catalog
			context: context.
	build
		receiveConfirmedEvent: (self
				hit: rifle
				capacity: 5
				at: 1).
	activation := self
			effect: #onPointActivated
			in: (build
					receiveConfirmedEvent: (self
							reload: rifle
							capacity: 5
							at: 2)).
	self assert: activation durationSeconds equals: 40.
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: baseline + 4
		in: build
		catalog: catalog
		context: context.
	effects := build
			receiveConfirmedEvent: (self
					reload: rifle
					capacity: 5
					at: 3).
	self assert: (self effect: #onPointEnded in: effects) target identicalTo: rifle.
	self deny: (effects anySatisfy: [ :effect | effect kind == #refillMagazine ]).
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: baseline
		in: build
		catalog: catalog
		context: context.
	self
		assert: (self
				effect: #onPointStacksChanged
				in: (build
						receiveConfirmedEvent: (self
								hit: rifle
								capacity: 5
								at: 4))) value
		equals: 1
]

{ #category : 'tests' }
CGTGBreakingPointTest >> testPvpUsesItsUpgradesAndClearsTheOutgoingWeaponOnSwap [
	| catalog pieces rifle marksman build context baseline handling effects activation swap |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self
			pieces: #('Mask' 'Gloves' 'Kneepads' 'Vest' 'Backpack')
			in: catalog.
	rifle := self instanceNamed: 'Classic M1A' in: catalog.
	marksman := self instanceNamed: 'Model 700' in: catalog.
	build := CGGearSet
			equippedItems: pieces
					, {rifle.
							marksman}
			confirmedAt: 0.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 0).
	context := CGStatContext sourceItem: rifle recipient: #wearer.
	baseline := self
			stat: 'Weapon Damage'
			base: 100
			in: build
			catalog: catalog
			context: context.
	handling := self
			stat: 'Weapon Handling'
			base: 0
			in: build
			catalog: catalog
			context: context.
	build
		receiveConfirmedEvent: (self
				hit: rifle
				capacity: 4
				at: 1).
	build
		receiveConfirmedEvent: (self
				hit: rifle
				capacity: 4
				at: 2).
	effects := build
			receiveConfirmedEvent: (self
					reload: rifle
					capacity: 4
					at: 3).
	activation := self effect: #onPointActivated in: effects.
	self assert: activation durationSeconds equals: 18.
	self assert: activation value equals: 2.
	self deny: (effects anySatisfy: [ :effect | effect kind == #refillMagazine ]).
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: baseline + 12
		in: build
		catalog: catalog
		context: context.
	self
		assertStat: 'Weapon Handling'
		base: 0
		equals: handling + 0.05
		in: build
		catalog: catalog
		context: context.
	swap := CGWeaponSwapEvent
			confirmedFrom: rifle
			to: marksman
			at: 4.
	effects := build receiveConfirmedEvent: swap.
	self assert: (self effect: #onPointEnded in: effects) target identicalTo: rifle.
	activation := self effect: #refillMagazine in: effects.
	self assert: activation target identicalTo: rifle.
	self assert: activation event identicalTo: swap.
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: baseline
		in: build
		catalog: catalog
		context: context.
	build
		receiveConfirmedEvent: (self
				hit: marksman
				capacity: 4
				at: 5).
	effects := build
			receiveConfirmedEvent: (CGWeaponSwapEvent
					confirmedFrom: marksman
					to: rifle
					at: 6).
	self
		assert: (self effect: #refillMagazine in: effects) target
		identicalTo: marksman.
	self
		deny: ((build
				receiveConfirmedEvent: (self
						reload: marksman
						capacity: 4
						at: 7)) anySatisfy: [ :effect | effect kind == #onPointActivated ])
]

{ #category : 'tests' }
CGTGBreakingPointTest >> testThreePiecesAndUnqualifiedHitsNeverStartOnPoint [
	| catalog pieces rifle assault build |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self pieces: #('Mask' 'Gloves' 'Kneepads' 'Vest') in: catalog.
	rifle := self instanceNamed: 'Classic M1A' in: catalog.
	assault := self instanceNamed: 'Police M4' in: catalog.
	build := CGGearSet
			equippedItems: (pieces first: 3)
					, {rifle.
							assault}
			confirmedAt: 0.
	self
		deny: ((build
				receiveConfirmedEvent: (self
						hit: rifle
						capacity: 5
						at: 1)) anySatisfy: [ :effect | effect kind == #onPointStacksChanged ]).
	build
		equippedItems: pieces
				, {rifle.
						assault}
		confirmedAt: 2.
	self
		deny: ((build
				receiveConfirmedEvent: (self
						hit: assault
						capacity: 5
						at: 3)) anySatisfy: [ :effect | effect kind == #onPointStacksChanged ]).
	self
		deny: ((build
				receiveConfirmedEvent: (self
						reload: rifle
						capacity: 5
						at: 4)) anySatisfy: [ :effect | effect kind == #onPointActivated ])
]
