Class {
	#name : 'CGTGExoticSubmachineGunsTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests-Weapons',
	#package : 'BVC-Gear-Tests',
	#tag : 'Weapons'
}

{ #category : 'private' }
CGTGExoticSubmachineGunsTest >> enemyShotWith: aWeapon duringCombat: inCombat at: time [
	^ CGWeaponShotEvent
		confirmedFrom: aWeapon
		target: #enemy
		hit: true
		inCover: false
		at: time
		facts: {#targetIsEnemy -> true.
				#inCombat -> inCombat}
]

{ #category : 'private' }
CGTGExoticSubmachineGunsTest >> generate: aName [
	| item |
	item := catalog named: aName among: catalog items.
	^ release
		generateItem: item
		atLevel: 40
		tier: CGItemTier exotic
		using: (Random seed: 43)
		requests: {CGAttributeRollRequest
					slot: item attributeLayout majorSlots first
					minimum: 0
					maximum: 0}
]

{ #category : 'private' }
CGTGExoticSubmachineGunsTest >> hit: aWeapon facts: someFacts at: aTime [
	^ CGWeaponHitEvent
		confirmedFrom: aWeapon
		target: #enemy
		at: aTime
		facts: someFacts
]

{ #category : 'private' }
CGTGExoticSubmachineGunsTest >> magazineLoadFor: aWeapon capacity: aCapacity rounds: rounds duringCombat: inCombat at: time [
	^ CGWeaponReloadEvent
		confirmedFrom: aWeapon
		at: time
		facts: {#roundsBeforeReload -> 0.
				#magazineCapacity -> aCapacity.
				#roundsAfterReload -> rounds.
				#inCombat -> inCombat}
]

{ #category : 'private' }
CGTGExoticSubmachineGunsTest >> reload: aWeapon capacity: capacity enemies: enemies at: aTime [
	^ CGWeaponReloadEvent
		confirmedFrom: aWeapon
		at: aTime
		facts: {#roundsBeforeReload -> 0.
				#magazineCapacity -> capacity.
				#roundsAfterReload -> capacity.
				#nearbyEnemies -> enemies}
]

{ #category : 'running' }
CGTGExoticSubmachineGunsTest >> setUp [
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	release := CGCatalogServer new publish: catalog
]

{ #category : 'private' }
CGTGExoticSubmachineGunsTest >> shield [
	^ CGGadget new
		type: (catalog named: 'Shield' among: catalog itemTypes);
		cooldownDuration: 1;
		newInstance
]

{ #category : 'private' }
CGTGExoticSubmachineGunsTest >> shot: aWeapon at: aTime [
	^ CGWeaponShotEvent
		confirmedFrom: aWeapon
		target: nil
		hit: false
		inCover: false
		at: aTime
]

{ #category : 'private' }
CGTGExoticSubmachineGunsTest >> stat: aLabel [
	^ catalog statRuleFor: (catalog named: aLabel among: catalog attributes)
]

{ #category : 'private' }
CGTGExoticSubmachineGunsTest >> status: aStatus on: target duringCombat: inCombat at: time [
	^ CGStatusAppliedEvent
		confirmed: aStatus
		from: #applier
		target: target
		at: time
		wearer: #wearer
		inCombat: inCombat
		cause: nil
]

{ #category : 'tests' }
CGTGExoticSubmachineGunsTest >> testBackfireKeepsTheOriginalExpiryAtItsStackCap [
	| weapon build context rule |
	weapon := self generate: 'Backfire'.
	build := CGGearSet equippedItems: {weapon}.
	context := CGStatContext sourceItem: weapon recipient: #wearer.
	rule := self stat: 'Critical Hit Damage'.
	100
		timesRepeat: [ build
				receiveConfirmedEvent: (self
						hit: weapon
						facts: {#damage -> 1}
						at: 1) ].
	build
		receiveConfirmedEvent: (self
				hit: weapon
				facts: {#damage -> 1}
				at: 2).
	self
		assert: (build
				calculateStat: rule
				base: 0
				context: context) value
		closeTo: 2.15.
	build receiveConfirmedTimeTickAt: 11.
	self
		assert: (build
				calculateStat: rule
				base: 0
				context: context) value
		closeTo: 0.15
]

{ #category : 'tests' }
CGTGExoticSubmachineGunsTest >> testBackfireSnapshotsCriticalDamageAndBleedWithoutSpendingStacks [
	| weapon build rule context shot reload effects bleed applied |
	weapon := self generate: 'Backfire'.
	build := CGGearSet equippedItems: {weapon}.
	rule := self stat: 'Critical Hit Damage'.
	context := CGStatContext sourceItem: weapon recipient: #wearer.
	build
		receiveConfirmedEvent: (self
				hit: weapon
				facts: {#damage -> 1}
				at: 1).
	build
		receiveConfirmedEvent: (self
				hit: weapon
				facts: {#damage -> 2}
				at: 3).
	build
		receiveConfirmedEvent: (self
				hit: weapon
				facts: {#damage -> 0}
				at: 4).
	build
		receiveConfirmedEvent: (self
				hit: weapon
				facts: {#damage -> 2.
						#targetIsEnemy -> false}
				at: 4).
	shot := self shot: weapon at: 4.
	build receiveConfirmedEvent: shot.
	reload := CGWeaponReloadEvent
			confirmedFrom: weapon
			at: 5
			facts: {#roundsBeforeReload -> 0.
					#magazineCapacity -> 50.
					#roundsAfterReload -> 50.
					#wearer -> #wearer}.
	effects := build receiveConfirmedEvent: reload.
	self assert: effects size equals: 1.
	bleed := effects first.
	self assert: bleed value equals: #bleed.
	self assert: bleed durationSeconds equals: 10.
	self assert: bleed armorDamageFraction equals: 1 / 100.
	self assert: bleed target identicalTo: #wearer.
	self assert: bleed event identicalTo: reload.
	applied := CGStatusAppliedEvent
			confirmed: #bleed
			from: #wearer
			target: #wearer
			at: 5
			cause: bleed.
	self assert: (build receiveConfirmedEvent: applied) isEmpty.
	reload := CGWeaponReloadEvent
			confirmedFrom: weapon
			at: 6
			facts: {#roundsBeforeReload -> 0.
					#magazineCapacity -> 50.
					#roundsAfterReload -> 50.
					#viaParkour -> true}.
	self assert: (build receiveConfirmedEvent: reload) isEmpty.
	self
		assert: (build
				calculateStat: rule
				base: 0
				context: context) value
		closeTo: 0.19.
	build advanceConfirmedTimeTo: 11.
	self
		assert: (build
				calculateStat: rule
				base: 0
				context: context) value
		closeTo: 0.17.
	build advanceConfirmedTimeTo: 13.
	self
		assert: (build
				calculateStat: rule
				base: 0
				context: context) value
		closeTo: 0.15.
	self
		assert: (build
				calculateStat: rule
				base: 0
				context: context
				forShot: shot) value
		closeTo: 0.19
]

{ #category : 'tests' }
CGTGExoticSubmachineGunsTest >> testChatterboxCountsNearbyEnemiesAndPreservesItsBonusThroughARefill [
	| weapon build rate context neighbours effect |
	weapon := self generate: 'The Chatterbox'.
	build := CGGearSet equippedItems: {weapon}.
	context := CGStatContext sourceItem: weapon recipient: #wearer.
	rate := self stat: 'Rate of Fire'.
	self
		assert: (build fittedMagazineCapacityFor: weapon rule: (self stat: 'Magazine Capacity'))
		equals: 60.
	neighbours := {#a -> 5.
			#b -> 10.
			#c -> 15.
			#outside -> 15.001}.
	build
		receiveConfirmedEvent: (self
				reload: weapon
				capacity: 60
				enemies: neighbours
				at: 1).
	self
		assert: (build
				calculateStat: rate
				base: 100
				context: context) value
		closeTo: 175.
	neighbours := neighbours
			, {#d -> 8.
					#e -> 3.
					#f -> 1}.
	build
		receiveConfirmedEvent: (self
				reload: weapon
				capacity: 60
				enemies: neighbours
				at: 2).
	self
		assert: (build
				calculateStat: rate
				base: 100
				context: context) value
		closeTo: 225.
	effect := (build
			receiveConfirmedEvent: (self
					hit: weapon
					facts: {#defeatedTarget -> true.
							#roundsRemaining -> 46}
					at: 3)) first.
	self assert: effect kind equals: #restoreMagazineRounds.
	self assert: effect value equals: 14.
	self assert: (build receiveConfirmedEvent: (effect confirmedAt: 3)) isEmpty.
	self
		assert: (build
				calculateStat: rate
				base: 100
				context: context) value
		closeTo: 225.
	effect := (build
			receiveConfirmedEvent: (self
					hit: weapon
					facts: {#defeatedTarget -> true.
							#roundsRemaining -> 0.
							#magazineCapacity -> 61}
					at: 4)) first.
	self assert: effect value equals: 30.
	build
		receiveConfirmedEvent: (CGGameplayEvent
				confirmed: #weaponMagazineEnded
				source: weapon
				target: nil
				at: 5).
	self
		assert: (build
				calculateStat: rate
				base: 100
				context: context) value
		closeTo: 100.
	build
		receiveConfirmedEvent: (self
				reload: weapon
				capacity: 60
				enemies: #()
				at: 6).
	self
		assert: (build
				calculateStat: rate
				base: 100
				context: context) value
		closeTo: 100
]

{ #category : 'tests' }
CGTGExoticSubmachineGunsTest >> testGanglandHitCommitsMarksAcrossBuildsAndKeepsTheOldMarkWhenTargetIsFull [
	| weapons builds marks agents first full next context rule |
	agents := #(first second third fourth fifth).
	weapons := agents collect: [ :each | self generate: 'Underboss (PTS)' ].
	builds := weapons collect: [ :weapon | CGGearSet equippedItems: {weapon} ].
	marks := CGTGGanglandMarks new.
	rule := self stat: 'Weapon Damage'.
	context := CGStatContext sourceItem: weapons first recipient: agents first.
	first := marks
			confirmHitFrom: weapons first
			agent: agents first
			target: #previous
			inCover: false
			at: 1
			in: builds first.
	self assert: (marks markedTargetOf: agents first) identicalTo: #previous.
	self
		assert: (builds first
				calculateStat: rule
				base: 100
				context: context
				forShot: first event) value
		closeTo: 120.
	(2 to: 5)
		do: [ :index | 
			| result weapon agent build |
			weapon := weapons at: index.
			agent := agents at: index.
			build := builds at: index.
			result := marks
					confirmHitFrom: weapon
					agent: agent
					target: #marked
					inCover: false
					at: index
					in: build.
			self
				assert: (build
						calculateStat: rule
						base: 100
						context: (CGStatContext sourceItem: weapon recipient: agent)
						forShot: result event) value
				closeTo: 120 + ((index - 2) * 5) ].
	full := marks
			confirmHitFrom: weapons first
			agent: agents first
			target: #marked
			inCover: false
			at: 6
			in: builds first.
	self assert: full effects size equals: 1.
	self assert: (marks markedTargetOf: agents first) identicalTo: #previous.
	self assert: (marks agentsMarking: #marked) size equals: 4.
	self
		assert: (builds first
				calculateStat: rule
				base: 100
				context: context
				forShot: full event) value
		closeTo: 140.
	next := marks
			confirmHitFrom: weapons first
			agent: agents first
			target: #new
			inCover: false
			at: 7
			in: builds first.
	self assert: next effects size equals: 2.
	self assert: (marks agentsMarking: #previous) isEmpty.
	self assert: (marks markedTargetOf: agents first) identicalTo: #new.
	self
		assert: (builds first
				calculateStat: rule
				base: 100
				context: context
				forShot: full event) value
		closeTo: 140.
	marks
		receiveConfirmedDefeat: (CGEnemyDefeatEvent
				confirmed: #marked
				at: 8
				nearby: nil).
	self assert: (marks agentsMarking: #marked) isEmpty
]

{ #category : 'tests' }
CGTGExoticSubmachineGunsTest >> testLadyDeathAccruesFractionalChargeAndSpendsItOnMisses [
	| weapon build context damage shot charged overlap |
	weapon := self generate: 'Lady Death'.
	build := CGGearSet equippedItems: {weapon}.
	context := CGStatContext sourceItem: weapon recipient: #wearer.
	damage := self stat: 'Weapon Damage'.
	build
		receiveConfirmedEvent: (CGWeaponMovementEvent
				confirmedFrom: weapon
				mode: #moving
				since: 1
				at: 1.125).
	shot := self shot: weapon at: 1.125.
	self assert: (build receiveConfirmedEvent: shot) isEmpty.
	build
		receiveConfirmedEvent: (CGWeaponMovementEvent
				confirmedFrom: weapon
				mode: #sprinting
				since: 1.125
				at: 1.25).
	charged := self shot: weapon at: 1.25.
	self assert: (build receiveConfirmedEvent: charged) size equals: 1.
	self
		assert: (build receiveConfirmedEvent: (self shot: weapon at: 1.25)) isEmpty.
	overlap := CGWeaponMovementEvent
			confirmedFrom: weapon
			mode: #moving
			since: 1.125
			at: 1.375.
	self should: [ build receiveConfirmedEvent: overlap ] raise: Error.
	build
		receiveConfirmedEvent: (CGWeaponMovementEvent
				confirmedFrom: weapon
				mode: #moving
				since: 1.25
				at: 1.375).
	self
		assert: (build receiveConfirmedEvent: (self shot: weapon at: 1.375)) size
		equals: 1.
	self
		assert: (build
				calculateStat: damage
				base: 100
				context: context
				forShot: shot) value
		closeTo: 100.
	self
		assert: (build
				calculateStat: damage
				base: 100
				context: context
				forShot: charged) value
		closeTo: 175
]

{ #category : 'tests' }
CGTGExoticSubmachineGunsTest >> testLadyDeathCapsAtFittedCapacityAndRefreshesMovementSpeed [
	| weapon build context speed melee |
	weapon := self generate: 'Lady Death'.
	build := CGGearSet equippedItems: {weapon}.
	context := CGStatContext sourceItem: nil recipient: #wearer.
	speed := self stat: 'Movement Speed'.
	melee := self stat: 'Melee Damage'.
	self
		assert: (build
				calculateStat: melee
				base: 100
				context: (CGStatContext sourceItem: weapon recipient: #wearer)) value
		closeTo: 600.
	build
		receiveConfirmedEvent: (CGWeaponMovementEvent
				confirmedFrom: weapon
				mode: #sprinting
				since: 0
				at: 10).
	32
		timesRepeat: [ self
				assert: (build receiveConfirmedEvent: (self shot: weapon at: 10)) size
				equals: 1 ].
	self assert: (build receiveConfirmedEvent: (self shot: weapon at: 10)) isEmpty.
	build
		receiveConfirmedEvent: (self
				hit: weapon
				facts: {#defeatedTarget -> true}
				at: 11).
	self
		assert: (build
				calculateStat: speed
				base: 100
				context: context) value
		closeTo: 120.
	build
		receiveConfirmedEvent: (self
				hit: weapon
				facts: {#defeatedTarget -> true}
				at: 19).
	build advanceConfirmedTimeTo: 28.999.
	self
		assert: (build
				calculateStat: speed
				base: 100
				context: context) value
		closeTo: 120.
	build advanceConfirmedTimeTo: 29.
	self
		assert: (build
				calculateStat: speed
				base: 100
				context: context) value
		closeTo: 100
]

{ #category : 'tests' }
CGTGExoticSubmachineGunsTest >> testOuroborosRecordsTheFirstCombatStatusAndSpendsLoadedRoundsOnMisses [
	| weapon build effects notice first |
	weapon := self generate: 'Ouroboros'.
	build := CGGearSet equippedItems: {weapon}.
	build
		receiveConfirmedEvent: (self
				status: #burn
				on: #anotherPlayer
				duringCombat: true
				at: 1).
	build
		receiveConfirmedEvent: (self
				status: #burn
				on: #wearer
				duringCombat: false
				at: 1).
	build
		receiveConfirmedEvent: (self
				status: #disrupt
				on: #wearer
				duringCombat: true
				at: 2).
	build
		receiveConfirmedEvent: (self
				status: #burn
				on: #wearer
				duringCombat: true
				at: 3).
	effects := build
			receiveConfirmedEvent: (self
					magazineLoadFor: weapon
					capacity: 50
					rounds: 50
					duringCombat: true
					at: 4).
	self assert: effects size equals: 1.
	notice := effects first.
	self assert: notice kind equals: #chargeMagazineStatus.
	self assert: notice value loadedStatus equals: #disrupt.
	self assert: notice value chargedRounds equals: 25.
	self assert: (build receiveConfirmedEvent: (self shot: weapon at: 5)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						enemyShotWith: weapon
						duringCombat: false
						at: 6)) isEmpty.
	23
		timesRepeat: [ first := (build
					receiveConfirmedEvent: (self
							enemyShotWith: weapon
							duringCombat: true
							at: 7)) first.
			self assert: first kind equals: #applyStatus.
			self assert: first value equals: #disrupt.
			self assert: first durationSeconds isNil ].
	self
		assert: (build
				receiveConfirmedEvent: (self
						enemyShotWith: weapon
						duringCombat: true
						at: 8)) isEmpty
]

{ #category : 'tests' }
CGTGExoticSubmachineGunsTest >> testOuroborosReplacesTheCurrentMagazineAndFloorsThePartialLoad [
	| weapon build effects |
	weapon := self generate: 'Ouroboros'.
	build := CGGearSet equippedItems: {weapon}.
	build
		receiveConfirmedEvent: (self
				status: #shock
				on: #wearer
				duringCombat: true
				at: 1).
	effects := build
			receiveConfirmedEvent: (self
					magazineLoadFor: weapon
					capacity: 50
					rounds: 7
					duringCombat: true
					at: 2).
	self assert: effects first value chargedRounds equals: 3.
	build
		receiveConfirmedEvent: (self
				status: #burn
				on: #wearer
				duringCombat: true
				at: 3).
	self
		assert: (build
				receiveConfirmedEvent: (self
						magazineLoadFor: weapon
						capacity: 50
						rounds: 50
						duringCombat: false
						at: 4)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						enemyShotWith: weapon
						duringCombat: true
						at: 5)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						magazineLoadFor: weapon
						capacity: 50
						rounds: 50
						duringCombat: true
						at: 6)) isEmpty
]

{ #category : 'tests' }
CGTGExoticSubmachineGunsTest >> testOxpeckerKeepsADeploymentIntervalSingleWhenTwoCopiesAreEquipped [
	| first second shield build effects |
	first := self generate: 'Oxpecker'.
	second := self generate: 'Oxpecker'.
	shield := self shield.
	build := CGGearSet
			equippedItems: {first.
					second.
					shield}
			confirmedAt: 0.
	build
		receiveConfirmedEvent: (CGGadgetDeployedEvent
				confirmedFor: shield
				at: 1
				nearby: nil).
	effects := build
			receiveConfirmedEvent: (CGShieldDeploymentIntervalEvent
					confirmedFor: shield
					withWeapon: first
					since: 1
					at: 2).
	self assert: effects size equals: 1.
	self assert: effects first origin identicalTo: first.
	self
		should: [ build
				receiveConfirmedEvent: (CGShieldDeploymentIntervalEvent
						confirmedFor: shield
						withWeapon: second
						since: 1
						at: 2) ]
		raise: Error.
	effects := build
			receiveConfirmedEvent: (CGShieldDeploymentIntervalEvent
					confirmedFor: shield
					withWeapon: second
					since: 2
					at: 3).
	self assert: effects size equals: 1.
	self assert: effects first origin identicalTo: second
]

{ #category : 'tests' }
CGTGExoticSubmachineGunsTest >> testOxpeckerSettlesFractionalShieldDrainAndDamageBasedRepair [
	| weapon shield build effects drain repair |
	weapon := self generate: 'Oxpecker'.
	shield := self shield.
	build := CGGearSet
			equippedItems: {weapon.
					shield}
			confirmedAt: 0.
	build
		receiveConfirmedEvent: (CGGadgetDeployedEvent
				confirmedFor: shield
				at: 1
				nearby: nil).
	self
		should: [ build
				receiveConfirmedEvent: (CGShieldDeploymentIntervalEvent
						confirmedFor: shield
						withWeapon: weapon
						since: 0
						at: 2) ]
		raise: Error.
	effects := build
			receiveConfirmedEvent: (CGShieldDeploymentIntervalEvent
					confirmedFor: shield
					withWeapon: weapon
					since: 1
					at: 3.5).
	self assert: effects size equals: 1.
	drain := effects first.
	self assert: drain kind equals: #drainShieldHealth.
	self assert: drain value closeTo: 0.25.
	self assert: drain target identicalTo: shield.
	self assert: (build receiveConfirmedEvent: (drain confirmedAt: 3.5)) isEmpty.
	self
		should: [ build
				receiveConfirmedEvent: (CGShieldDeploymentIntervalEvent
						confirmedFor: shield
						withWeapon: weapon
						since: 3
						at: 4) ]
		raise: Error.
	self
		assert: (build
				receiveConfirmedEvent: (self
						hit: weapon
						facts: {#damage -> 0}
						at: 4)) isEmpty.
	repair := (build
			receiveConfirmedEvent: (self
					hit: weapon
					facts: {#damage -> 200}
					at: 4)) first.
	self assert: repair kind equals: #repairShieldHealth.
	self assert: repair value equals: 50.
	self assert: repair target identicalTo: shield.
	self assert: (build receiveConfirmedEvent: (repair confirmedAt: 4)) isEmpty.
	build
		receiveConfirmedEvent: (CGGameplayEvent
				confirmed: #gadgetDeploymentEnded
				source: shield
				target: nil
				at: 5).
	self
		assert: (build
				receiveConfirmedEvent: (self
						hit: weapon
						facts: {#damage -> 200}
						at: 6)) isEmpty
]
