"
Verifies Exotic Light Machine Gun fittings and firing and magazine behavior.
"
Class {
	#name : 'CGTGExoticLightMachineGunsTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'private' }
CGTGExoticLightMachineGunsTest >> gadgetOfTypeNamed: aLabel [
	^ CGGadget new
		type: (catalog named: aLabel among: catalog itemTypes);
		cooldownDuration: 1;
		newInstance
]

{ #category : 'private' }
CGTGExoticLightMachineGunsTest >> generate: aName tier: aTier [
	| item |
	item := catalog named: aName among: catalog items.
	^ release
		generateItem: item
		atLevel: 40
		tier: aTier
		using: (Random seed: 41)
		requests: {CGAttributeRollRequest
					slot: item attributeLayout majorSlots first
					minimum: 0
					maximum: 0}
]

{ #category : 'private' }
CGTGExoticLightMachineGunsTest >> hitFrom: aWeapon facts: someFacts at: aTime [
	^ CGWeaponHitEvent
		confirmedFrom: aWeapon
		target: #enemy
		at: aTime
		facts: someFacts
]

{ #category : 'private' }
CGTGExoticLightMachineGunsTest >> hitFrom: aWeapon target: aTarget facts: someFacts at: aTime [
	^ CGWeaponHitEvent
		confirmedFrom: aWeapon
		target: aTarget
		at: aTime
		facts: someFacts
]

{ #category : 'private' }
CGTGExoticLightMachineGunsTest >> reloadWeapon: aWeapon capacity: capacity at: aTime [
	^ CGWeaponReloadEvent
		confirmedFrom: aWeapon
		magazineCapacity: capacity
		roundsBeforeReload: 0
		roundsAfterReload: capacity
		at: aTime
]

{ #category : 'running' }
CGTGExoticLightMachineGunsTest >> setUp [
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	release := CGCatalogServer new publish: catalog
]

{ #category : 'private' }
CGTGExoticLightMachineGunsTest >> shotFrom: aWeapon inCover: inCover at: aTime [
	^ CGWeaponShotEvent
		confirmedFrom: aWeapon
		target: nil
		hit: false
		inCover: inCover
		at: aTime
]

{ #category : 'private' }
CGTGExoticLightMachineGunsTest >> statNamed: aLabel [
	^ catalog statRuleFor: (catalog named: aLabel among: catalog attributes)
]

{ #category : 'tests' }
CGTGExoticLightMachineGunsTest >> testArdentBurnsOnEnemyHitsAfterFullHeatAndCoolsOnConfirmation [
	| weapon build enemyShot effects |
	weapon := self generate: 'Iron Lung' tier: CGItemTier exotic.
	build := CGGearSet equippedItems: {weapon}.
	enemyShot := [ :time | 
		CGWeaponShotEvent
			confirmedFrom: weapon
			target: #enemy
			hit: true
			inCover: false
			at: time
			facts: {#targetIsEnemy -> true} ].
	24
		timesRepeat: [ build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						inCover: false
						at: 1) ].
	self assert: (build receiveConfirmedEvent: (enemyShot value: 2)) isEmpty.
	effects := build receiveConfirmedEvent: (enemyShot value: 3).
	self assert: effects size equals: 1.
	self assert: effects first kind equals: #applyStatus.
	self assert: effects first target identicalTo: #enemy.
	self assert: effects first value equals: #burn.
	build
		receiveConfirmedEvent: (CGWeaponCoolingEvent
				confirmedFor: weapon
				heatLost: 2
				at: 4).
	self assert: (build receiveConfirmedEvent: (enemyShot value: 5)) isEmpty.
	self assert: (build receiveConfirmedEvent: (enemyShot value: 6)) isEmpty.
	self assert: (build receiveConfirmedEvent: (enemyShot value: 7)) size equals: 1.
	build
		receiveConfirmedEvent: (self
				reloadWeapon: weapon
				capacity: 85
				at: 8).
	self assert: (build receiveConfirmedEvent: (enemyShot value: 9)) isEmpty
]

{ #category : 'tests' }
CGTGExoticLightMachineGunsTest >> testBulletHellUsesReservesAndCountsOwnEnemyHits [
	| weapon other build facts effects |
	weapon := self generate: 'Bullet King' tier: CGItemTier exotic.
	other := self generate: 'ACR SS' tier: CGItemTier highEnd.
	build := CGGearSet
			equippedItems: {weapon.
					other}.
	self deny: (build usesMagazineFor: weapon).
	self assert: (build usesMagazineFor: other).
	99
		timesRepeat: [ self
				assert: (build
						receiveConfirmedEvent: (self
								hitFrom: weapon
								facts: #()
								at: 1)) isEmpty ].
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: other
						facts: #()
						at: 2)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						facts: {#targetIsEnemy -> false}
						at: 2)) isEmpty.
	facts := {#attacker -> #wearer.
			#allyDistances
				-> {#ally -> 2.
						#wearer -> 0}}.
	effects := build
			receiveConfirmedEvent: (self
					hitFrom: weapon
					facts: facts
					at: 3).
	self assert: (effects collect: #target) asArray equals: #(#wearer #ally).
	effects
		do: [ :effect | 
			self assert: effect kind equals: #replenishAmmoReserves.
			self assert: effect value equals: 100.
			self assert: (effect confirmedAt: 3) cause identicalTo: effect ].
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						facts: facts
						at: 4)) isEmpty
]

{ #category : 'tests' }
CGTGExoticLightMachineGunsTest >> testCoverShooterSnapshotsPriorBonusAndRefreshesAnActiveWindow [
	| weapon build rule context first second |
	weapon := self generate: 'Big Alejandro' tier: CGItemTier exotic.
	build := CGGearSet equippedItems: {weapon}.
	rule := self statNamed: 'Weapon Damage'.
	context := CGStatContext sourceItem: weapon recipient: #wearer.
	first := self
			shotFrom: weapon
			inCover: true
			at: 1.
	second := self
			shotFrom: weapon
			inCover: true
			at: 2.
	build receiveConfirmedEvent: first.
	self
		assert: (build
				calculateStat: rule
				base: 100
				context: context) value
		closeTo: 101.
	build receiveConfirmedEvent: second.
	self
		assert: (build
				calculateStat: rule
				base: 100
				context: context
				forShot: first) value
		closeTo: 100.
	self
		assert: (build
				calculateStat: rule
				base: 100
				context: context
				forShot: second) value
		closeTo: 101.
	build
		receiveConfirmedEvent: (self
				hitFrom: weapon
				facts: {#defeatedTarget -> true.
						#inCover -> true}
				at: 10).
	build advanceConfirmedTimeTo: 24.
	self
		assert: (build
				calculateStat: rule
				base: 100
				context: context) value
		closeTo: 102.
	build advanceConfirmedTimeTo: 25.
	self
		assert: (build
				calculateStat: rule
				base: 100
				context: context) value
		closeTo: 100.
	self
		assert: (build
				calculateStat: rule
				base: 100
				context: context
				forShot: second) value
		closeTo: 101.
	build
		receiveConfirmedEvent: (self
				shotFrom: weapon
				inCover: true
				at: 26).
	build
		receiveConfirmedEvent: (self
				reloadWeapon: weapon
				capacity: 200
				at: 27).
	self
		assert: (build
				calculateStat: rule
				base: 100
				context: context) value
		closeTo: 100
]

{ #category : 'tests' }
CGTGExoticLightMachineGunsTest >> testDisruptorCountsAFatalHitAndOnlyDischargesOnAnExistingMark [
	| weapon gadget build effects |
	weapon := self generate: 'Bluescreen' tier: CGItemTier exotic.
	gadget := self gadgetOfTypeNamed: 'Turret'.
	build := CGGearSet
			equippedItems: {weapon.
					gadget}
			confirmedAt: 0.
	9
		timesRepeat: [ build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						facts: #()
						at: 1) ].
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						target: #unmarked
						facts: {#defeatedTarget -> true}
						at: 2)) isEmpty.
	build
		receiveConfirmedEvent: (self
				hitFrom: weapon
				target: #second
				facts: #()
				at: 3).
	effects := build
			receiveConfirmedEvent: (self
					hitFrom: weapon
					target: #second
					facts: {#defeatedTarget -> true}
					at: 4).
	self assert: (effects collect: #target) asArray equals: #(#enemy #enemy).
	self assert: (effects collect: #value) asArray equals: #(pulse disrupt).
	self
		assert: (build
				receiveConfirmedEvent: (CGGadgetDeployedEvent
						confirmedFor: gadget
						at: 5
						nearby: nil)) isEmpty
]

{ #category : 'tests' }
CGTGExoticLightMachineGunsTest >> testDisruptorDischargesEachThresholdAndConsumesOnlyCharge [
	| weapon gadget |
	weapon := self generate: 'Bluescreen' tier: CGItemTier exotic.
	gadget := self gadgetOfTypeNamed: 'Turret'.
	#(1 10 11 25 26 49)
		with: #(#(pulse) #(pulse) #(pulse disrupt) #(pulse disrupt) #(pulse disrupt disorient) #(pulse disrupt disorient))
		do: [ :count :expected | 
			| build effects |
			build := CGGearSet
					equippedItems: {weapon.
							gadget}
					confirmedAt: 0.
			count
				timesRepeat: [ build
						receiveConfirmedEvent: (self
								hitFrom: weapon
								facts: #()
								at: 1) ].
			effects := build
					receiveConfirmedEvent: (CGGadgetDeployedEvent
							confirmedFor: gadget
							at: 2
							nearby: nil).
			self assert: (effects collect: #value) asArray equals: expected.
			self
				assert: (build
						receiveConfirmedEvent: (CGGadgetDeployedEvent
								confirmedFor: gadget
								at: 3
								nearby: nil)) isEmpty.
			build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						target: #second
						facts: #()
						at: 4).
			effects := build
					receiveConfirmedEvent: (CGGadgetDeployedEvent
							confirmedFor: gadget
							at: 5
							nearby: nil).
			self assert: (effects collect: #target) asArray equals: #(#enemy #second) ]
]

{ #category : 'tests' }
CGTGExoticLightMachineGunsTest >> testDisruptorRefreshSurvivesAnOldExpiryAndTheShieldDoesNotDischarge [
	| weapon shield turret build mark refreshed effects applied |
	weapon := self generate: 'Bluescreen' tier: CGItemTier exotic.
	shield := self gadgetOfTypeNamed: 'Shield'.
	turret := self gadgetOfTypeNamed: 'Turret'.
	build := CGGearSet
			equippedItems: {weapon.
					shield.
					turret}
			confirmedAt: 0.
	mark := (build
			receiveConfirmedEvent: (self
					hitFrom: weapon
					facts: #()
					at: 1)) first.
	refreshed := (build
			receiveConfirmedEvent: (self
					hitFrom: weapon
					facts: #()
					at: 2)) first.
	self assert: mark kind equals: #markDisruptedEnemy.
	self deny: mark value == refreshed value.
	self assert: (build receiveConfirmedEvent: (mark confirmedAt: 3)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (CGGadgetDeployedEvent
						confirmedFor: shield
						at: 4
						nearby: nil)) isEmpty.
	effects := build
			receiveConfirmedEvent: (CGGadgetDeployedEvent
					confirmedFor: turret
					at: 5
					nearby: nil).
	self assert: effects size equals: 1.
	self assert: effects first durationSeconds equals: 5.
	self assert: effects first value equals: #pulse.
	self assert: effects first target identicalTo: #enemy.
	applied := CGStatusAppliedEvent
			confirmed: #pulse
			from: #wearer
			target: #enemy
			at: 5
			cause: effects first.
	self assert: (build receiveConfirmedEvent: applied) isEmpty.
	self assert: (build receiveConfirmedEvent: (refreshed confirmedAt: 6)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (CGEnemyDefeatEvent
						confirmed: #enemy
						at: 7
						nearby: nil)) isEmpty
]

{ #category : 'tests' }
CGTGExoticLightMachineGunsTest >> testFullDisruptorDischargeFromDefeatUsesEachMarkedArea [
	| weapon build distances effects event |
	weapon := self generate: 'Bluescreen' tier: CGItemTier exotic.
	build := CGGearSet equippedItems: {weapon}.
	51
		timesRepeat: [ build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						facts: #()
						at: 1) ].
	build
		receiveConfirmedEvent: (self
				hitFrom: weapon
				target: #stillMarked
				facts: #()
				at: 2).
	event := CGEnemyDefeatEvent
			confirmed: #enemy
			at: 3
			nearby: nil.
	self should: [ build receiveConfirmedEvent: event ] raise: Error.
	distances := CGNearbyEnemies
			groups: {#enemy
						-> {#edge -> 10.
								#outside -> 10.001}.
					#stillMarked
						-> {#edge -> 2.
								#enemy -> 1}}.
	event := CGEnemyDefeatEvent
			confirmed: #enemy
			at: 3
			nearby: distances.
	effects := build receiveConfirmedEvent: event.
	self
		assert: (effects collect: #target) asArray
		equals: #(#stillMarked #stillMarked #stillMarked #edge #edge #edge).
	self
		assert: (effects collect: #value) asArray
		equals: #(pulse disrupt disorient pulse disrupt disorient).
	self
		assert: (effects
				allSatisfy: [ :effect | effect event == event and: [ effect durationSeconds = 5 ] ]).
	self
		assert: (build
				receiveConfirmedEvent: (CGEnemyDefeatEvent
						confirmed: #stillMarked
						at: 4
						nearby: nil)) isEmpty
]

{ #category : 'tests' }
CGTGExoticLightMachineGunsTest >> testPakhanCapsStoredDefeatsAndSpendsThemOnTheNextMagazineLoad [
	| weapon build rule context effect |
	weapon := self generate: 'Pakhan' tier: CGItemTier exotic.
	build := CGGearSet equippedItems: {weapon}.
	rule := self statNamed: 'Magazine Capacity'.
	context := CGStatContext sourceItem: weapon recipient: #wearer.
	self
		assert: (build
				calculateStat: rule
				base: 40
				context: context) value
		equals: 60.
	5
		timesRepeat: [ self
				assert: (build
						receiveConfirmedEvent: (self
								hitFrom: weapon
								facts: {#defeatedTarget -> true}
								at: 1)) isEmpty ].
	effect := (build
			receiveConfirmedEvent: (self
					reloadWeapon: weapon
					capacity: 60
					at: 2)) first.
	self assert: effect kind equals: #setLoadedMagazineCapacity.
	self assert: effect value equals: 180.
	self assert: (effect confirmedAt: 2) kind equals: #loadedMagazineCapacitySet.
	self
		assert: (build
				receiveConfirmedEvent: (self
						reloadWeapon: weapon
						capacity: 60
						at: 3)) isEmpty.
	build
		receiveConfirmedEvent: (self
				hitFrom: weapon
				facts: {#defeatedTarget -> true}
				at: 4).
	effect := (build
			receiveConfirmedEvent: (self
					reloadWeapon: weapon
					capacity: 60
					at: 5)) first.
	self assert: effect value equals: 90
]

{ #category : 'tests' }
CGTGExoticLightMachineGunsTest >> testPestilenceKeepsExistingStacksAndTransfersOnlyTheAvailableCapacity [
	| weapon build effects nearby transferred |
	weapon := self generate: 'Pestilence' tier: CGItemTier exotic.
	build := CGGearSet equippedItems: {weapon}.
	49
		timesRepeat: [ build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						target: #full
						facts: {#weaponDamage -> 10}
						at: 1) ].
	build
		receiveConfirmedEvent: (self
				hitFrom: weapon
				facts: {#weaponDamage -> 20}
				at: 2).
	build
		receiveConfirmedEvent: (self
				hitFrom: weapon
				facts: {#weaponDamage -> 100}
				at: 2).
	nearby := CGNearbyEnemies
			groups: {#enemy
						-> {#full -> 15.
								#other -> 20}}.
	effects := build
			receiveConfirmedEvent: (CGEnemyDefeatEvent
					confirmed: #enemy
					at: 3
					nearby: nearby).
	self assert: (effects collect: #target) asArray equals: #(#enemy #full).
	transferred := effects second value.
	self assert: transferred stackCount equals: 50.
	self assert: (transferred damagePerSecondAt: 3) equals: 51.
	self assert: (transferred damageFrom: 3 to: 12) equals: 410.
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						target: #full
						facts: {#weaponDamage -> 200}
						at: 4)) isEmpty.
	nearby := CGNearbyEnemies groups: {#full -> {#other -> 25.001}}.
	effects := build
			receiveConfirmedEvent: (CGEnemyDefeatEvent
					confirmed: #full
					at: 5
					nearby: nearby).
	self assert: effects size equals: 1.
	self assert: effects first value isEmpty
]

{ #category : 'tests' }
CGTGExoticLightMachineGunsTest >> testPestilenceLethalHitCanTransferItsNewStack [
	| weapon build effects facts |
	weapon := self generate: 'Pestilence' tier: CGItemTier exotic.
	build := CGGearSet equippedItems: {weapon}.
	self
		should: [ build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						facts: #()
						at: 1) ]
		raise: Error.
	facts := {#weaponDamage -> 90.
			#defeatedTarget -> true.
			#nearbyEnemies -> {#other -> 6}}.
	effects := build
			receiveConfirmedEvent: (self
					hitFrom: weapon
					facts: facts
					at: 1).
	self assert: effects size equals: 1.
	self assert: effects first target identicalTo: #other.
	self assert: (effects first value damageFrom: 1 to: 11) equals: 90
]

{ #category : 'tests' }
CGTGExoticLightMachineGunsTest >> testPestilenceTransfersTheRemainingDamageWhenAnotherSourceDefeatsTheTarget [
	| weapon build original refreshed effects replacement defeated choices |
	weapon := self generate: 'Pestilence' tier: CGItemTier exotic.
	build := CGGearSet equippedItems: {weapon}.
	original := (build
			receiveConfirmedEvent: (self
					hitFrom: weapon
					facts: {#weaponDamage -> 100}
					at: 1)) first.
	self assert: (original value damageFrom: 1 to: 11) equals: 100.
	refreshed := (build
			receiveConfirmedEvent: (self
					hitFrom: weapon
					facts: {#weaponDamage -> 80}
					at: 3)) first.
	self assert: refreshed value stackCount equals: 2.
	self assert: (refreshed value damageFrom: 3 to: 13) equals: 160.
	self assert: (build receiveConfirmedEvent: (refreshed confirmedAt: 3)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (CGStatusAppliedEvent
						confirmed: #burn
						from: #eclipse
						target: #other
						at: 4)) isEmpty.
	build equippedItems: #() confirmedAt: 4.
	choices := CGNearbyEnemies
			groups: {#enemy
						-> {#far -> 25.1.
								#recipient -> 25}}.
	defeated := CGEnemyDefeatEvent
			confirmed: #enemy
			at: 6
			nearby: choices.
	effects := build receiveConfirmedEvent: defeated.
	self assert: (effects collect: #target) asArray equals: #(#enemy #recipient).
	self assert: effects first value isEmpty.
	replacement := effects second.
	self assert: replacement event identicalTo: defeated.
	self assert: replacement origin identicalTo: weapon.
	self assert: (replacement value damagePerSecondAt: 5) equals: 0.
	self assert: (replacement value damagePerSecondAt: 6) equals: 18.
	self assert: (replacement value damagePerSecondAt: 11) equals: 8.
	self assert: (replacement value damagePerSecondAt: 13) equals: 0.
	self assert: (replacement value damageFrom: 3 to: 20) equals: 106.
	self assert: (build receiveConfirmedTimeTickAt: 13) isEmpty.
	self
		assert: (build ruleStateFor: weapon talents first gameplayRules first origin: weapon)
				isNil
]
