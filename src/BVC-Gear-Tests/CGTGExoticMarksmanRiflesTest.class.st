Class {
	#name : 'CGTGExoticMarksmanRiflesTest',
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
CGTGExoticMarksmanRiflesTest >> chargedShotFrom: aWeapon fraction: fraction at: aTime [
	^ CGWeaponShotEvent
		confirmedFrom: aWeapon
		target: #enemy
		hit: true
		inCover: false
		at: aTime
		facts: {#targetIsEnemy -> true.
				#triggerEdge -> #release.
				#chargedDamageFraction -> fraction}
]

{ #category : 'private' }
CGTGExoticMarksmanRiflesTest >> crosshairFor: aWeapon enemy: anEnemy endsAt: aTime [
	^ CGWeaponCrosshairEvent
		confirmedFor: aWeapon
		target: anEnemy
		since: aTime - 1
		at: aTime
]

{ #category : 'private' }
CGTGExoticMarksmanRiflesTest >> gadgetEvent: aKind for: aGadget at: aTime [
	^ CGGameplayEvent
		confirmed: aKind
		source: aGadget
		target: nil
		at: aTime
]

{ #category : 'private' }
CGTGExoticMarksmanRiflesTest >> gadgetNamed: aLabel cooldown: aDuration [
	^ CGGadget new
		type: (catalog named: aLabel among: catalog itemTypes);
		cooldownDuration: aDuration;
		newInstance
]

{ #category : 'private' }
CGTGExoticMarksmanRiflesTest >> generate: aLabel [
	| item |
	item := catalog named: aLabel among: catalog items.
	^ release
		generateItem: item
		atLevel: 40
		tier: CGItemTier exotic
		using: (Random seed: 46)
		requests: {CGAttributeRollRequest
					slot: item attributeLayout majorSlots first
					minimum: 0
					maximum: 0}
]

{ #category : 'private' }
CGTGExoticMarksmanRiflesTest >> mantisDefeatFrom: aWeapon at: aTime [
	^ CGWeaponHitEvent
		confirmedFrom: aWeapon
		target: #enemy
		at: aTime
		facts: {#headshot -> true.
				#defeatedTarget -> true}
]

{ #category : 'private' }
CGTGExoticMarksmanRiflesTest >> ownerDefeatOf: anEnemy headshot: isHeadshot mode: mode at: aTime [
	^ CGEnemyDefeatEvent
		confirmed: anEnemy
		at: aTime
		nearby: nil
		facts: {#wearerDefeat -> true.
				#headshot -> isHeadshot.
				#combatMode -> mode}
		cause: nil
]

{ #category : 'running' }
CGTGExoticMarksmanRiflesTest >> setUp [
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	release := CGCatalogServer new publish: catalog
]

{ #category : 'private' }
CGTGExoticMarksmanRiflesTest >> shotDamage: aShot in: aBuild [
	^ (aBuild
		calculateStat: (self stat: 'Weapon Damage')
		base: 100
		context: (CGStatContext sourceItem: aShot source recipient: #wearer)
		forShot: aShot) value
]

{ #category : 'private' }
CGTGExoticMarksmanRiflesTest >> shotFrom: aWeapon at: aTime [
	^ CGWeaponShotEvent
		confirmedFrom: aWeapon
		target: #enemy
		hit: true
		inCover: false
		at: aTime
		facts: {#targetIsEnemy -> true}
]

{ #category : 'private' }
CGTGExoticMarksmanRiflesTest >> shotFrom: aWeapon target: anEnemy facts: someFacts at: aTime [
	^ CGWeaponShotEvent
		confirmedFrom: aWeapon
		target: anEnemy
		hit: true
		inCover: false
		at: aTime
		facts: {#targetIsEnemy -> true} , someFacts
]

{ #category : 'private' }
CGTGExoticMarksmanRiflesTest >> stat: aLabel [
	^ catalog statRuleFor: (catalog named: aLabel among: catalog attributes)
]

{ #category : 'tests' }
CGTGExoticMarksmanRiflesTest >> testDreadEdictSnapshotsBothBonusesAndConvertsStacksOnlyOnReload [
	| weapon build context damage head shot first refill reload armor |
	weapon := self generate: 'Dread Edict'.
	build := CGGearSet equippedItems: {weapon}.
	context := CGStatContext sourceItem: weapon recipient: #wearer.
	damage := self stat: 'Weapon Damage'.
	head := self stat: 'Headshot Damage'.
	first := self shotFrom: weapon at: 1.
	build receiveConfirmedEvent: first.
	build
		receiveConfirmedEvent: (CGWeaponHitEvent
				confirmedFrom: weapon
				target: #enemy
				at: 1
				facts: #()).
	self
		assert: (build
				calculateStat: damage
				base: 100
				context: context) value
		closeTo: 102.
	10
		timesRepeat: [ build
				receiveConfirmedEvent: (CGWeaponHitEvent
						confirmedFrom: weapon
						target: #enemy
						at: 2
						facts: {#headshot -> true}) ].
	shot := self shotFrom: weapon at: 3.
	build receiveConfirmedEvent: shot.
	self
		assert: (build
				calculateStat: damage
				base: 100
				context: context
				forShot: first) value
		closeTo: 100.
	self
		assert: (build
				calculateStat: head
				base: 0
				context: context
				forShot: first) value
		closeTo: 0.40.
	self
		assert: (build
				calculateStat: damage
				base: 100
				context: context
				forShot: shot) value
		closeTo: 140.
	self
		assert: (build
				calculateStat: head
				base: 0
				context: context
				forShot: shot) value
		closeTo: 1.40.
	refill := (build
			receiveConfirmedEvent: (CGWeaponHitEvent
					confirmedFrom: weapon
					target: #enemy
					at: 4
					facts: {#defeatedTarget -> true.
							#hitZone -> #head.
							#roundsRemaining -> 4})) first.
	self assert: refill kind equals: #restoreMagazineRounds.
	self assert: refill value equals: 6.
	self assert: (build receiveConfirmedEvent: (refill confirmedAt: 4)) isEmpty.
	self
		assert: (build
				calculateStat: damage
				base: 100
				context: context) value
		closeTo: 140.
	reload := CGWeaponReloadEvent
			confirmedFrom: weapon
			at: 5
			facts: {#roundsBeforeReload -> 5.
					#roundsAfterReload -> 10.
					#magazineCapacity -> 10.
					#wearer -> #wearer}.
	armor := (build receiveConfirmedEvent: reload) first.
	self assert: armor kind equals: #grantBonusArmor.
	self assert: armor armorFraction equals: 1.
	self assert: armor durationSeconds equals: 10.
	self assert: armor target identicalTo: #wearer.
	self
		assert: (build
				calculateStat: damage
				base: 100
				context: context) value
		closeTo: 100.
	self
		assert: (build
				calculateStat: damage
				base: 100
				context: context
				forShot: shot) value
		closeTo: 140
]

{ #category : 'tests' }
CGTGExoticMarksmanRiflesTest >> testMantisDelayedConfirmationDoesNotResetALaterDecoyCooldown [
	| weapon decoy build effect newEffect |
	weapon := self generate: 'Mantis'.
	decoy := self gadgetNamed: 'Decoy' cooldown: 10.
	build := CGGearSet
			equippedItems: {weapon.
					decoy}
			confirmedAt: 0.
	effect := (build receiveConfirmedEvent: (self mantisDefeatFrom: weapon at: 2))
			first.
	build
		receiveConfirmedEvent: (CGGadgetDeployedEvent
				confirmedFor: decoy
				at: 10
				nearby: nil).
	build
		receiveConfirmedEvent: (self
				gadgetEvent: #gadgetDeploymentEnded
				for: decoy
				at: 11).
	build
		receiveConfirmedEvent: (self
				gadgetEvent: #gadgetCooldownStarted
				for: decoy
				at: 11).
	build receiveConfirmedEvent: (effect confirmedAt: 12).
	self assert: (build gadgetCooldownRemainingFor: decoy) equals: 9.
	newEffect := (build
			receiveConfirmedEvent: (self mantisDefeatFrom: weapon at: 13)) first.
	build receiveConfirmedEvent: (newEffect confirmedAt: 13).
	self assert: (build gadgetCooldownRemainingFor: decoy) equals: 0
]

{ #category : 'tests' }
CGTGExoticMarksmanRiflesTest >> testMantisImmediatelyResetsTheCoolingDecoyAndLeavesAnotherGadgetAlone [
	| weapon decoy shield build effect |
	weapon := self generate: 'Mantis'.
	decoy := self gadgetNamed: 'Decoy' cooldown: 10.
	shield := self gadgetNamed: 'Shield' cooldown: 10.
	build := CGGearSet
			equippedItems: {weapon.
					decoy.
					shield}
			confirmedAt: 0.
	effect := (build receiveConfirmedEvent: (self mantisDefeatFrom: weapon at: 2))
			first.
	self assert: effect kind equals: #resetGadgetCooldown.
	self assert: effect target identicalTo: decoy.
	self assert: (build gadgetCooldownRemainingFor: decoy) equals: 8.
	self assert: (build receiveConfirmedEvent: (effect confirmedAt: 2)) isEmpty.
	self assert: (build gadgetCooldownRemainingFor: decoy) equals: 0.
	self assert: (build gadgetCooldownRemainingFor: shield) equals: 8.
	self
		assert: (build receiveConfirmedEvent: (self mantisDefeatFrom: weapon at: 3)) isEmpty
]

{ #category : 'tests' }
CGTGExoticMarksmanRiflesTest >> testMantisKeepsOneDeferredResetAfterUnequippingTheRifle [
	| weapon decoy build start effect |
	weapon := self generate: 'Mantis'.
	decoy := self gadgetNamed: 'Decoy' cooldown: 5.
	build := CGGearSet
			equippedItems: {weapon.
					decoy}
			confirmedAt: 0.
	build
		receiveConfirmedEvent: (CGGadgetDeployedEvent
				confirmedFor: decoy
				at: 5
				nearby: nil).
	self
		assert: (build receiveConfirmedEvent: (self mantisDefeatFrom: weapon at: 6)) isEmpty.
	self
		assert: (build receiveConfirmedEvent: (self mantisDefeatFrom: weapon at: 7)) isEmpty.
	build equippedItems: {decoy} confirmedAt: 7.
	build
		receiveConfirmedEvent: (self
				gadgetEvent: #gadgetDeploymentEnded
				for: decoy
				at: 8).
	start := self
			gadgetEvent: #gadgetCooldownStarted
			for: decoy
			at: 8.
	effect := (build receiveConfirmedEvent: start) first.
	self assert: effect kind equals: #resetGadgetCooldown.
	self assert: effect value identicalTo: start.
	self assert: (build gadgetCooldownRemainingFor: decoy) equals: 5.
	self assert: (build receiveConfirmedEvent: (effect confirmedAt: 8)) isEmpty.
	self assert: (build gadgetCooldownRemainingFor: decoy) equals: 0.
	build
		receiveConfirmedEvent: (CGGadgetDeployedEvent
				confirmedFor: decoy
				at: 8
				nearby: nil).
	build
		receiveConfirmedEvent: (self
				gadgetEvent: #gadgetDeploymentEnded
				for: decoy
				at: 9).
	self
		assert: (build
				receiveConfirmedEvent: (self
						gadgetEvent: #gadgetCooldownStarted
						for: decoy
						at: 9)) isEmpty.
	self assert: (build gadgetCooldownRemainingFor: decoy) equals: 5
]

{ #category : 'tests' }
CGTGExoticMarksmanRiflesTest >> testMantisReportsScopedFocusAndAmplifiesPrecisionOutsideHeadhunter [
	| weapon build shot indicators |
	weapon := self generate: 'Mantis'.
	build := CGGearSet equippedItems: {weapon}.
	self
		assert: (build
				receiveConfirmedEvent: (CGWeaponFocusEvent
						confirmedFor: weapon
						enemy: #enemy
						targetingWearer: true
						at: 1)) isEmpty.
	build
		receiveConfirmedEvent: (CGGameplayEvent
				confirmed: #weaponScoped
				source: weapon
				target: nil
				at: 1).
	indicators := #(true false)
			collect: [ :each | 
				(build
					receiveConfirmedEvent: (CGWeaponFocusEvent
							confirmedFor: weapon
							enemy: #enemy
							targetingWearer: each
							at: 2)) first value ].
	self assert: indicators equals: #(red orange).
	shot := self
			shotFrom: weapon
			target: #enemy
			facts: {#targetingWearer -> false.
					#headshot -> true.
					#headhunterBonus -> 40}
			at: 3.
	build receiveConfirmedEvent: shot.
	self assert: (self shotDamage: shot in: build) closeTo: 190.
	shot := self
			shotFrom: weapon
			target: #enemy
			facts: {#targetingWearer -> true.
					#weakpoint -> true.
					#headhunterBonus -> 40}
			at: 4.
	build receiveConfirmedEvent: shot.
	self assert: (self shotDamage: shot in: build) closeTo: 140.
	shot := self
			shotFrom: weapon
			target: #enemy
			facts: {#targetingWearer -> false.
					#weakpoint -> true.
					#headhunterBonus -> 40}
			at: 5.
	build receiveConfirmedEvent: shot.
	self assert: (self shotDamage: shot in: build) closeTo: 190.
	shot := self
			shotFrom: weapon
			target: #enemy
			facts: {#targetingWearer -> false.
					#headhunterBonus -> 40}
			at: 6.
	build receiveConfirmedEvent: shot.
	self assert: (self shotDamage: shot in: build) closeTo: 140.
	self
		assert: (build
				receiveConfirmedEvent: (CGGameplayEvent
						confirmed: #weaponUnscoped
						source: weapon
						target: nil
						at: 7)) first kind
		equals: #clearMantisFocus.
	self
		assert: (build
				receiveConfirmedEvent: (CGWeaponFocusEvent
						confirmedFor: weapon
						enemy: #enemy
						targetingWearer: false
						at: 8)) isEmpty
]

{ #category : 'tests' }
CGTGExoticMarksmanRiflesTest >> testNemesisRejectsOutOfRangeChargeAndCancelsOnSwap [
	| weapon other build |
	weapon := self generate: 'Nemesis'.
	other := self generate: 'Dread Edict'.
	build := CGGearSet
			equippedItems: {weapon.
					other}.
	self
		should: [ self
				chargedShotFrom: weapon
				fraction: 1.01
				at: 1 ]
		raise: Error.
	self
		should: [ self
				chargedShotFrom: weapon
				fraction: -0.01
				at: 1 ]
		raise: Error.
	build
		receiveConfirmedEvent: (CGGameplayEvent
				confirmed: #weaponChargeStarted
				source: weapon
				target: nil
				at: 1).
	build
		receiveConfirmedEvent: (CGWeaponSwapEvent
				confirmedFrom: weapon
				to: other
				at: 2).
	self deny: (build canFireOnTriggerEdge: #release of: weapon).
	self
		should: [ build
				receiveConfirmedEvent: (self
						chargedShotFrom: weapon
						fraction: 1
						at: 3) ]
		raise: Error
]

{ #category : 'tests' }
CGTGExoticMarksmanRiflesTest >> testNemesisReleasesOnlyWhenChargingAndUsesBothDamageEndpoints [
	| weapon build context stat shot |
	weapon := self generate: 'Nemesis'.
	build := CGGearSet equippedItems: {weapon}.
	context := CGStatContext sourceItem: weapon recipient: #wearer.
	stat := self stat: 'Weapon Damage'.
	self deny: (build canFireOnTriggerEdge: #pull of: weapon).
	self deny: (build canFireOnTriggerEdge: #release of: weapon).
	#(0 0.4 1)
		withIndexDo: [ :fraction :time | 
			build
				receiveConfirmedEvent: (CGGameplayEvent
						confirmed: #weaponChargeStarted
						source: weapon
						target: nil
						at: time).
			self assert: (build canFireOnTriggerEdge: #release of: weapon).
			shot := self
					chargedShotFrom: weapon
					fraction: fraction
					at: time.
			self assert: (build receiveConfirmedEvent: shot) size equals: 1.
			self
				assert: (build
						calculateStat: stat
						base: 100
						context: context
						forShot: shot) value
				closeTo: fraction * 100.
			self deny: (build canFireOnTriggerEdge: #release of: weapon) ]
]

{ #category : 'tests' }
CGTGExoticMarksmanRiflesTest >> testShroudAmplifiesTheHighestTierAndIncludesResolvedHeadhunter [
	| weapon build roster shot cases |
	weapon := self generate: 'Shroud'.
	build := CGGearSet equippedItems: {weapon}.
	roster := CGHostileRoster
			enemiesAndRoles: {#medic -> #medic.
					#tank -> #tank.
					#engineer -> #engineer.
					#drone -> #gadgetProxy}.
	cases := {#medic -> 315.
			#tank -> 315.
			#engineer -> 140.
			#drone -> 140.
			#absent -> 140}.
	cases
		do: [ :entry | 
			shot := self
					shotFrom: weapon
					target: entry key
					facts: {#hostilesInCombat -> roster.
							#headhunterBonus -> 40}
					at: 1.
			build receiveConfirmedEvent: shot.
			self assert: (self shotDamage: shot in: build) closeTo: entry value ].
	roster := CGHostileRoster
			enemiesAndRoles: {#engineer -> #engineer.
					#drone -> #gadgetProxy}.
	shot := self
			shotFrom: weapon
			target: #engineer
			facts: {#hostilesInCombat -> roster.
					#headhunterBonus -> 40}
			at: 2.
	build receiveConfirmedEvent: shot.
	self assert: (self shotDamage: shot in: build) closeTo: 315.
	roster := CGHostileRoster
			enemiesAndRoles: {#drone -> #gadgetProxy.
					#other -> #assault}.
	shot := self
			shotFrom: weapon
			target: #drone
			facts: {#hostilesInCombat -> roster}
			at: 3.
	build receiveConfirmedEvent: shot.
	self assert: (self shotDamage: shot in: build) closeTo: 225
]

{ #category : 'tests' }
CGTGExoticMarksmanRiflesTest >> testTrapKeepsAtMostTenTagsAndRequiresAFullScopedSecond [
	| weapon build enemies effects burn |
	weapon := self generate: 'Sacrum Imperium'.
	build := CGGearSet equippedItems: {weapon}.
	self
		assert: (build
				receiveConfirmedEvent: (CGWeaponCrosshairEvent
						confirmedFor: weapon
						target: #tooSoon
						since: 0
						at: 0.999)) isEmpty.
	enemies := #(one two three four five six seven eight nine ten).
	enemies
		withIndexDo: [ :enemy :index | 
			effects := build
					receiveConfirmedEvent: (self
							crosshairFor: weapon
							enemy: enemy
							endsAt: index + 1).
			self assert: effects size equals: 1.
			self assert: effects first kind equals: #markTrapTarget ].
	self
		assert: (build
				receiveConfirmedEvent: (self
						crosshairFor: weapon
						enemy: #two
						endsAt: 12)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						crosshairFor: weapon
						enemy: #atCap
						endsAt: 13)) isEmpty.
	effects := build
			receiveConfirmedEvent: (CGEnemyDefeatEvent
					confirmed: #three
					at: 14
					nearby: nil).
	self assert: effects first kind equals: #clearTrapTarget.
	self
		assert: (build
				receiveConfirmedEvent: (self
						crosshairFor: weapon
						enemy: #nowTagged
						endsAt: 15)) size
		equals: 1.
	effects := build
			receiveConfirmedEvent: (self
					ownerDefeatOf: #one
					headshot: true
					mode: #pve
					at: 16).
	burn := effects select: [ :effect | effect kind == #applyStatus ].
	self assert: burn size equals: 9.
	self
		assert: (burn collect: #target) asArray
		equals: #(two four five six seven eight nine ten nowTagged).
	self
		assert: (burn
				allSatisfy: [ :effect | effect value == #burn and: [ effect durationSeconds = 10 ] ])
]

{ #category : 'tests' }
CGTGExoticMarksmanRiflesTest >> testTrapUsesCombatModeAndCutsCooldownWithHeadshotDefeatsFromOtherSources [
	| weapon other build firstReport effects timed context speed ready |
	weapon := self generate: 'Sacrum Imperium'.
	other := self generate: 'Dread Edict'.
	build := CGGearSet
			equippedItems: {weapon.
					other}.
	speed := self stat: 'Movement Speed'.
	context := CGStatContext sourceItem: nil recipient: #survivor.
	build
		receiveConfirmedEvent: (self
				crosshairFor: weapon
				enemy: #marked
				endsAt: 1).
	build
		receiveConfirmedEvent: (self
				crosshairFor: weapon
				enemy: #survivor
				endsAt: 2).
	firstReport := CGWeaponHitEvent
			confirmedFrom: other
			target: #marked
			at: 3
			facts: {#defeatedTarget -> true.
					#hitZone -> #head.
					#roundsRemaining -> 4.
					#combatMode -> #pve}.
	effects := build receiveConfirmedEvent: firstReport.
	timed := (effects select: [ :effect | effect kind == #grantTimedStatBonus ])
			asOrderedCollection.
	self
		assert: (build
				calculateStat: speed
				base: 100
				context: context
				applyingTimedEffects: timed) value
		closeTo: 50.
	self
		assert: (effects detect: [ :effect | effect kind == #trapReadyAtChanged ]) value
		equals: 33.
	build
		receiveConfirmedEvent: (self
				crosshairFor: weapon
				enemy: #next
				endsAt: 4).
	#(5 6 7)
		with: #(23 13 7)
		do: [ :time :expected | 
			ready := build
					receiveConfirmedEvent: (self
							ownerDefeatOf: 'outside' , time asString
							headshot: true
							mode: #pvp
							at: time).
			self assert: ready size equals: 1.
			self assert: ready first kind equals: #trapReadyAtChanged.
			self assert: ready first value equals: expected ].
	effects := build
			receiveConfirmedEvent: (self
					ownerDefeatOf: #next
					headshot: true
					mode: #pvp
					at: 7).
	timed
		addAll: (effects select: [ :effect | effect kind == #grantTimedStatBonus ]).
	self
		assert: (build
				calculateStat: speed
				base: 100
				context: context
				applyingTimedEffects: timed) value
		closeTo: 20.
	build advanceConfirmedTimeTo: 17.
	self
		assert: (build
				calculateStat: speed
				base: 100
				context: context
				applyingTimedEffects: timed) value
		closeTo: 100.
	self
		assert: (build receiveConfirmedTimeTickAt: 37) first kind
		equals: #trapReady.
	self assert: (build receiveConfirmedTimeTickAt: 38) isEmpty
]
