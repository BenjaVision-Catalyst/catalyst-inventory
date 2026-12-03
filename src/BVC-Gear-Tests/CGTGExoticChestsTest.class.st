Class {
	#name : 'CGTGExoticChestsTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'helpers' }
CGTGExoticChestsTest >> assertStat: name base: base equals: expected in: build catalog: catalog context: context [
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
CGTGExoticChestsTest >> attributeNamed: name in: aCatalog [
	^ aCatalog named: name among: aCatalog attributes
]

{ #category : 'helpers' }
CGTGExoticChestsTest >> exposureFor: count within: distance at: time [
	| enemies |
	enemies := (#(one two three four five six) first: count)
			collect: [ :target | 
				target
					-> {distance.
							#(bleed)} ].
	^ CGStatusExposureEvent
		confirmedFor: #wearer
		statuses: #()
		enemies: enemies
				, {#outside
							-> {distance + 0.01.
									#(bleed)}.
						#otherStatus
							-> {1.
									#(burn)}}
		at: time
]

{ #category : 'helpers' }
CGTGExoticChestsTest >> instanceNamed: aLabel in: aCatalog [
	^ (aCatalog named: aLabel among: aCatalog items)
		newInstanceUsing: (Random seed: 23)
		requests: #()
]

{ #category : 'helpers' }
CGTGExoticChestsTest >> only: aCollection [
	self assert: aCollection size equals: 1.
	^ aCollection first
]

{ #category : 'helpers' }
CGTGExoticChestsTest >> stat: aLabel base: aBase in: aBuild catalog: aCatalog context: aContext [
	^ (aBuild
		calculateStat: (aCatalog
				statRuleFor: (self attributeNamed: aLabel in: aCatalog))
		base: aBase
		context: aContext) value
]

{ #category : 'helpers' }
CGTGExoticChestsTest >> teamStat: aLabel for: recipient mode: mode effects: effects at: time catalog: catalog [
	| build context rule |
	build := CGGearSet equippedItems: #() confirmedAt: time.
	context := (CGStatContext sourceItem: nil recipient: recipient)
			combatMode: mode;
			yourself.
	rule := catalog statRuleFor: (self attributeNamed: aLabel in: catalog).
	^ (build
		calculateStat: rule
		base: 0
		context: context
		applyingTimedEffects: effects) value
]

{ #category : 'tests' }
CGTGExoticChestsTest >> testBondChoosesOneProfileRevokesOldGrantsAndKeepsModeValues [
	| catalog vest build observation effects changed |
	catalog := ThatGameCatalog buildCatalog.
	vest := self instanceNamed: 'Beacon' in: catalog.
	build := CGGearSet equippedItems: {vest}.
	observation := CGProximityChangedEvent
			confirmedFor: #wearer
			allies: {#near -> 10.
					#far -> 30}
			nearestEligibleGadgetMetres: 2
			at: 1.
	effects := build receiveConfirmedEvent: observation.
	self assert: (effects collect: #target) asArray equals: #(wearer near far).
	self
		assert: ((self
				teamStat: 'Critical Hit Damage'
				for: #far
				mode: #pve
				effects: effects
				at: 1
				catalog: catalog) closeTo: 0.30).
	self
		assert: ((self
				teamStat: 'Gadget Efficiency'
				for: #wearer
				mode: #pve
				effects: effects
				at: 1
				catalog: catalog) closeTo: 0.15).
	self
		assert: ((self
				teamStat: 'Armour Regeneration Rate'
				for: #near
				mode: #pve
				effects: effects
				at: 1
				catalog: catalog) closeTo: 0.02).
	observation := CGProximityChangedEvent
			confirmedFor: #wearer
			allies: {#far -> 30.
					#near -> 10}
			nearestEligibleGadgetMetres: 2
			at: 2.
	self assert: (build receiveConfirmedEvent: observation) isEmpty.
	changed := build
			receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 3).
	effects := effects , changed.
	self
		assert: ((self
				teamStat: 'Critical Hit Damage'
				for: #wearer
				mode: #pvp
				effects: effects
				at: 3
				catalog: catalog) closeTo: 0.10).
	self
		assert: ((self
				teamStat: 'Gadget Efficiency'
				for: #wearer
				mode: #pvp
				effects: effects
				at: 3
				catalog: catalog) closeTo: 0.08).
	self
		assert: (self
				teamStat: 'Critical Hit Damage'
				for: #near
				mode: #pvp
				effects: effects
				at: 3
				catalog: catalog)
		equals: 0.
	observation := CGProximityChangedEvent
			confirmedFor: #wearer
			allies: {#near -> 6.
					#far -> 30}
			nearestEligibleGadgetMetres: 2
			at: 4.
	effects := effects , (build receiveConfirmedEvent: observation).
	self
		assert: ((self
				teamStat: 'Critical Hit Damage'
				for: #near
				mode: #pvp
				effects: effects
				at: 4
				catalog: catalog) closeTo: 0.25).
	self
		assert: ((self
				teamStat: 'Gadget Efficiency'
				for: #wearer
				mode: #pvp
				effects: effects
				at: 4
				catalog: catalog) closeTo: 0.06).
	self
		assert: ((self
				teamStat: 'Armour Regeneration Rate'
				for: #far
				mode: #pvp
				effects: effects
				at: 4
				catalog: catalog) closeTo: 0.005).
	build equippedItems: #() confirmedAt: 5.
	changed := build receiveConfirmedTimeTickAt: 5.
	self assert: changed size equals: 3.
	self
		assert: (changed allSatisfy: [ :effect | effect kind == #revokeSustainedStatBonus ]).
	self
		assert: (self
				teamStat: 'Critical Hit Damage'
				for: #wearer
				mode: #pvp
				effects: effects , changed
				at: 5
				catalog: catalog)
		equals: 0
]

{ #category : 'tests' }
CGTGExoticChestsTest >> testChallengerUsesTheActualAttackingEnemyAndMode [
	| catalog build context unknown |
	catalog := ThatGameCatalog buildCatalog.
	build := CGGearSet
			equippedItems: {self instanceNamed: 'Provocator' in: catalog}.
	context := CGIncomingDamageStatContext
			recipient: #wearer
			enemyDistanceMetres: 20.
	unknown := CGStatContext sourceItem: nil recipient: #wearer.
	self
		assertStat: 'Damage Taken'
		base: 100
		equals: 75
		in: build
		catalog: catalog
		context: context.
	context distanceFromAttackingEnemy: 20.001.
	self
		assertStat: 'Damage Taken'
		base: 100
		equals: 100
		in: build
		catalog: catalog
		context: context.
	self
		assertStat: 'Damage Taken'
		base: 100
		equals: 100
		in: build
		catalog: catalog
		context: unknown.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 1).
	context distanceFromAttackingEnemy: 14.
	self
		assertStat: 'Damage Taken'
		base: 100
		equals: 80
		in: build
		catalog: catalog
		context: context.
	context distanceFromAttackingEnemy: 14.001.
	self
		assertStat: 'Damage Taken'
		base: 100
		equals: 100
		in: build
		catalog: catalog
		context: context
]

{ #category : 'tests' }
CGTGExoticChestsTest >> testCollectorCalculatesGrenadeDamageFromTheActualTargetCount [
	| catalog build context |
	catalog := ThatGameCatalog buildCatalog.
	build := CGGearSet equippedItems: {self instanceNamed: 'Collector' in: catalog}.
	context := CGGrenadeStatContext recipient: #wearer targetCount: 3.
	self
		assertStat: 'Grenade Capacity'
		base: 0
		equals: 3
		in: build
		catalog: catalog
		context: context.
	self
		assertStat: 'Grenade Radius'
		base: 10
		equals: 15
		in: build
		catalog: catalog
		context: context.
	self
		assertStat: 'Grenade Damage'
		base: 100
		equals: 185
		in: build
		catalog: catalog
		context: context.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 0).
	self
		assertStat: 'Grenade Radius'
		base: 10
		equals: 13
		in: build
		catalog: catalog
		context: context.
	self
		assertStat: 'Grenade Damage'
		base: 100
		equals: 172
		in: build
		catalog: catalog
		context: context.
	context grenadeTargetCount: 1.
	self
		assertStat: 'Grenade Damage'
		base: 100
		equals: 122
		in: build
		catalog: catalog
		context: context.
	context grenadeTargetCount: 0.
	self
		assertStat: 'Grenade Damage'
		base: 100
		equals: 122
		in: build
		catalog: catalog
		context: context
]

{ #category : 'tests' }
CGTGExoticChestsTest >> testCollectorWaitsForInventoryConfirmationsAndRestartsFromTheThreshold [
	| catalog build first second acknowledgment |
	catalog := ThatGameCatalog buildCatalog.
	build := CGGearSet equippedItems: {self instanceNamed: 'Collector' in: catalog}.
	build
		receiveConfirmedEvent: (CGGrenadeStockEvent
				confirmedCount: 0
				for: #wearer
				at: 0).
	self assert: (build receiveConfirmedTimeTickAt: 29.999) isEmpty.
	first := self only: (build receiveConfirmedTimeTickAt: 30).
	self assert: first kind identicalTo: #restoreGrenade.
	self assert: first target identicalTo: #wearer.
	self assert: first value equals: 1.
	self assert: first confirmationKind identicalTo: #grenadeStockChanged.
	self assert: (build receiveConfirmedTimeTickAt: 31) isEmpty.
	second := self only: (build receiveConfirmedTimeTickAt: 60).
	self assert: (build receiveConfirmedTimeTickAt: 90) isEmpty.
	acknowledgment := CGGrenadeStockEvent
			confirmedCount: 1
			for: #wearer
			at: 91
			cause: first.
	self assert: (build receiveConfirmedEvent: acknowledgment) isEmpty.
	self assert: (build receiveConfirmedEvent: acknowledgment) isEmpty.
	self
		should: [ build
				receiveConfirmedEvent: (CGGrenadeStockEvent
						confirmedCount: 1
						for: #wearer
						at: 91
						cause: first) ]
		raise: Error.
	self
		assert: (build
				receiveConfirmedEvent: (CGGrenadeStockEvent
						confirmedCount: 2
						for: #wearer
						at: 92
						cause: second)) isEmpty.
	self assert: (build receiveConfirmedTimeTickAt: 99) isEmpty.
	build
		receiveConfirmedEvent: (CGGrenadeStockEvent
				confirmedCount: 1
				for: #wearer
				at: 100).
	build
		receiveConfirmedEvent: (CGGrenadeStockEvent
				confirmedCount: 1
				for: #wearer
				at: 120).
	self assert: (build receiveConfirmedTimeTickAt: 129) isEmpty.
	self
		assert: (self only: (build receiveConfirmedTimeTickAt: 130)) value
		equals: 1
]

{ #category : 'tests' }
CGTGExoticChestsTest >> testExoticChestLayoutsAndFixedTalents [
	| catalog chest tier items |
	catalog := ThatGameCatalog buildCatalog.
	chest := catalog named: 'Chest' among: catalog itemTypes.
	tier := CGItemTier exotic.
	items := (catalog itemsOfType: chest)
			select: [ :definition | definition allowsTier: tier ].
	self assert: items size equals: 5.
	#(#('Collector' 'Hoarder' 'Weapon Damage Bonus') #('Provocator' 'Challenger' 'Armour') #('Beacon' 'Bond' 'Weapon Damage Bonus') #('Tardigrade Armor System' 'Ablative Nano-Plating' 'Armour') #('Ridgeway''s Pride' 'Bleeding Edge' 'Weapon Damage Bonus'))
		do: [ :row | 
			| item carried talent |
			item := catalog named: row first among: items.
			talent := catalog named: row second among: catalog talents.
			carried := item newInstanceAtLevel: 100 tier: tier.
			self assert: carried item identicalTo: item.
			self assert: carried type identicalTo: chest.
			self assert: carried tier identicalTo: tier.
			self assert: carried talents asArray equals: {talent}.
			self assert: carried sockets size equals: 1.
			self assert: carried sockets first interface label equals: 'Gear Mod'.
			self
				assert: carried majorAttributeRolls first value attribute label
				equals: row third.
			self assert: carried minorAttributeRolls size equals: 2.
			self assert: carried setMembership isNil ]
]

{ #category : 'tests' }
CGTGExoticChestsTest >> testRidgewayUsesConfirmedBleedAndSeparatePveAndPvpRepairLadders [
	| catalog vest weapon build context unrelated effect |
	catalog := ThatGameCatalog buildCatalog.
	vest := self instanceNamed: 'Ridgeway''s Pride' in: catalog.
	weapon := self
			weaponNamed: 'ACR'
			talent: 'Optimist'
			in: catalog.
	build := CGGearSet
			equippedItems: {vest.
					weapon}.
	context := CGStatContext sourceItem: nil recipient: #wearer.
	unrelated := CGStatContext sourceItem: nil recipient: #ally.
	effect := self
			only: (build
					receiveConfirmedEvent: (CGWeaponHitEvent
							confirmedFrom: weapon
							target: #enemy
							at: 1
							facts: {#distanceMetres -> 15})).
	self assert: effect kind identicalTo: #applyStatus.
	self assert: effect value identicalTo: #bleed.
	self assert: effect target identicalTo: #enemy.
	self assert: effect confirmationKind identicalTo: #statusApplied.
	self
		assert: (build
				receiveConfirmedEvent: (CGWeaponHitEvent
						confirmedFrom: weapon
						target: #enemy
						at: 2
						facts: {#distanceMetres -> 15.001})) isEmpty.
	self
		assertStat: 'Armour Regeneration Rate'
		base: 0
		equals: 0
		in: build
		catalog: catalog
		context: context.
	#(0.03 0.06 0.12 0.24 0.48 0.48)
		withIndexDo: [ :rate :count | 
			build
				receiveConfirmedEvent: (self
						exposureFor: count
						within: 15
						at: count + 2).
			self
				assertStat: 'Armour Regeneration Rate'
				base: 0
				equals: rate
				in: build
				catalog: catalog
				context: context ].
	self
		assertStat: 'Armour Regeneration Rate'
		base: 0
		equals: 0
		in: build
		catalog: catalog
		context: unrelated.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 10).
	self
		assertStat: 'Armour Regeneration Rate'
		base: 0
		equals: 0
		in: build
		catalog: catalog
		context: context.
	effect := self
			only: (build
					receiveConfirmedEvent: (CGWeaponHitEvent
							confirmedFrom: weapon
							target: #enemy
							at: 11
							facts: {#distanceMetres -> 12})).
	self assert: effect value identicalTo: #bleed.
	self
		assert: (build
				receiveConfirmedEvent: (CGWeaponHitEvent
						confirmedFrom: weapon
						target: #enemy
						at: 12
						facts: {#distanceMetres -> 12.001})) isEmpty.
	#(0.02 0.04 0.08 0.16 0.32)
		withIndexDo: [ :rate :count | 
			build
				receiveConfirmedEvent: (self
						exposureFor: count
						within: 12
						at: count + 12).
			self
				assertStat: 'Armour Regeneration Rate'
				base: 0
				equals: rate
				in: build
				catalog: catalog
				context: context ].
	build equippedItems: {weapon} confirmedAt: 18.
	effect := self only: (build receiveConfirmedTimeTickAt: 18).
	self assert: effect kind identicalTo: #bleedingEdgeArmorRepairRate.
	self assert: effect value equals: 0
]

{ #category : 'tests' }
CGTGExoticChestsTest >> testTardigradeTracksRecipientsAndResetsOnlyForTheCanonicalSignature [
	| catalog vest sidearm signature definition specialization weaponType build armor effect |
	catalog := ThatGameCatalog buildCatalog.
	vest := self instanceNamed: 'Tardigrade Armor System' in: catalog.
	sidearm := self instanceNamed: 'Diceros Special' in: catalog.
	specialization := catalog named: 'Demolitionist' among: catalog specializations.
	weaponType := catalog named: 'Assault Rifle' among: catalog itemTypes.
	definition := catalog
			define: CGWeapon
			named: 'Signature Weapon Fixture'
			configure: [ :item | 
				item
					type: weaponType;
					requiredSpecialization: specialization ].
	specialization signatureWeapon: definition.
	CGCatalogServer new publish: catalog.
	signature := definition newInstance.
	build := CGGearSet
			equippedItems: {vest.
					sidearm.
					signature}.
	build selectSpecialization: specialization confirmedAt: 0.
	armor := CGArmorSnapshot
			of: #wearer
			current: 800
			maximum: 1000.
	effect := self
			only: (build
					receiveConfirmedEvent: (CGArmorBrokenEvent
							confirmedFor: #first
							wearerArmor: armor
							at: 1)).
	self assert: effect kind identicalTo: #grantBonusArmorPoints.
	self assert: effect target identicalTo: #first.
	self assert: effect value equals: 800.
	self assert: effect durationSeconds equals: 10.
	self assert: effect confirmationKind identicalTo: #bonusArmorGranted.
	effect := self
			only: (build
					receiveConfirmedEvent: (CGArmorBrokenEvent
							confirmedFor: #second
							wearerArmor: armor
							at: 2)).
	self assert: effect target identicalTo: #second.
	effect := self
			only: (build
					receiveConfirmedEvent: (CGArmorBrokenEvent
							confirmedFor: #wearer
							wearerArmor: armor
							at: 3)).
	self assert: effect target identicalTo: #wearer.
	self
		assert: (build
				receiveConfirmedEvent: (CGArmorBrokenEvent
						confirmedFor: #first
						wearerArmor: armor
						at: 20)) isEmpty.
	build receiveConfirmedEvent: (self weaponDefeatFrom: sidearm at: 21).
	self
		assert: (build
				receiveConfirmedEvent: (CGArmorBrokenEvent
						confirmedFor: #first
						wearerArmor: armor
						at: 22)) isEmpty.
	build receiveConfirmedEvent: (self weaponDefeatFrom: signature at: 23).
	self
		assert: (self
				only: (build
						receiveConfirmedEvent: (CGArmorBrokenEvent
								confirmedFor: #first
								wearerArmor: armor
								at: 24))) value
		equals: 800.
	self
		assert: (self
				only: (build
						receiveConfirmedEvent: (CGArmorBrokenEvent
								confirmedFor: #second
								wearerArmor: armor
								at: 25))) value
		equals: 800.
	self
		assert: (build
				receiveConfirmedEvent: (CGArmorBrokenEvent
						confirmedFor: #first
						wearerArmor: armor
						at: 68.999)) isEmpty.
	self
		assert: (self
				only: (build
						receiveConfirmedEvent: (CGArmorBrokenEvent
								confirmedFor: #first
								wearerArmor: armor
								at: 69))) value
		equals: 800
]

{ #category : 'tests' }
CGTGExoticChestsTest >> testTardigradeUsesThePublishedPvpGrantAndCooldown [
	| catalog vest build armor effect |
	catalog := ThatGameCatalog buildCatalog.
	vest := self instanceNamed: 'Tardigrade Armor System' in: catalog.
	build := CGGearSet equippedItems: {vest}.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 0).
	armor := CGArmorSnapshot
			of: #wearer
			current: 1000
			maximum: 1000.
	effect := self
			only: (build
					receiveConfirmedEvent: (CGArmorBrokenEvent
							confirmedFor: #ally
							wearerArmor: armor
							at: 1)).
	self assert: effect value equals: 300.
	self assert: effect durationSeconds equals: 5.
	self
		assert: (build
				receiveConfirmedEvent: (CGArmorBrokenEvent
						confirmedFor: #ally
						wearerArmor: armor
						at: 30.999)) isEmpty.
	self
		assert: (self
				only: (build
						receiveConfirmedEvent: (CGArmorBrokenEvent
								confirmedFor: #ally
								wearerArmor: armor
								at: 31))) value
		equals: 300
]

{ #category : 'helpers' }
CGTGExoticChestsTest >> weaponDefeatFrom: aWeapon at: aTime [
	^ CGWeaponHitEvent
		confirmedFrom: aWeapon
		target: #enemy
		at: aTime
		facts: {#defeatedTarget -> true}
]

{ #category : 'helpers' }
CGTGExoticChestsTest >> weaponNamed: aLabel talent: aTalentLabel in: aCatalog [
	| definition talent |
	definition := aCatalog named: aLabel among: aCatalog items.
	talent := aCatalog named: aTalentLabel among: aCatalog talents.
	^ definition
		newInstanceUsing: (Random seed: 23)
		requests: {CGTalentSelectionRequest slot: definition talentSlots first talent: talent}
]
