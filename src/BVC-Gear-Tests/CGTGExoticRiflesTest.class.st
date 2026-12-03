Class {
	#name : 'CGTGExoticRiflesTest',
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
CGTGExoticRiflesTest >> armBinaryTrigger: aWeapon in: aBuild at: aTime [
	7
		timesRepeat: [ self
				assert: (aBuild
						receiveConfirmedEvent: (self
								edge: #pull
								from: aWeapon
								target: #enemy
								at: aTime)) isEmpty.
			self
				assert: (aBuild
						receiveConfirmedEvent: (self
								edge: #release
								from: aWeapon
								target: #enemy
								at: aTime)) isEmpty ]
]

{ #category : 'private' }
CGTGExoticRiflesTest >> barrelsFrom: aWeapon targets: targets shoulder: shoulder at: aTime [
	^ CGTwinBarrelShotEvent
		confirmedFrom: aWeapon
		barrelTargets: targets
		at: aTime
		facts: {#shoulder -> shoulder.
				#wearer -> #wearer.
				#weaponDamage -> 100}
]

{ #category : 'private' }
CGTGExoticRiflesTest >> edge: anEdge from: aWeapon target: anEnemy at: aTime [
	^ CGWeaponShotEvent
		confirmedFrom: aWeapon
		target: anEnemy
		hit: anEnemy notNil
		inCover: false
		at: aTime
		facts: {#targetIsEnemy -> anEnemy notNil.
				#triggerEdge -> anEdge}
]

{ #category : 'private' }
CGTGExoticRiflesTest >> generate: aLabel [
	| item |
	item := catalog named: aLabel among: catalog items.
	^ release
		generateItem: item
		atLevel: 40
		tier: CGItemTier exotic
		using: (Random seed: 45)
		requests: {CGAttributeRollRequest
					slot: item attributeLayout majorSlots first
					minimum: 0
					maximum: 0}
]

{ #category : 'private' }
CGTGExoticRiflesTest >> hitFrom: aWeapon target: aTarget at: aTime facts: someFacts [
	^ CGWeaponHitEvent
		confirmedFrom: aWeapon
		target: aTarget
		at: aTime
		facts: someFacts
]

{ #category : 'running' }
CGTGExoticRiflesTest >> setUp [
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	release := CGCatalogServer new publish: catalog
]

{ #category : 'private' }
CGTGExoticRiflesTest >> shotDamage: aShot in: aBuild [
	| rule |
	rule := catalog
			statRuleFor: (catalog named: 'Weapon Damage' among: catalog attributes).
	^ (aBuild
		calculateStat: rule
		base: 100
		context: (CGStatContext sourceItem: aShot source recipient: #wearer)
		forShot: aShot) value
]

{ #category : 'private' }
CGTGExoticRiflesTest >> shotFrom: aWeapon enemy: anEnemy section: aSection at: aTime [
	^ CGWeaponShotEvent
		confirmedFrom: aWeapon
		target: anEnemy
		hit: true
		inCover: false
		at: aTime
		facts: {#targetIsEnemy -> true.
				#bodySection -> aSection}
]

{ #category : 'private' }
CGTGExoticRiflesTest >> shotFrom: aWeapon target: anEnemy at: aTime [
	^ CGWeaponShotEvent
		confirmedFrom: aWeapon
		target: anEnemy
		hit: anEnemy notNil
		inCover: false
		at: aTime
		facts: {#targetIsEnemy -> anEnemy notNil}
]

{ #category : 'tests' }
CGTGExoticRiflesTest >> testBinaryTriggerFiresBothEdgesAndSpendsSevenStacksOnTheNextEnemyHit [
	| weapon other build shot effects explosion |
	weapon := self generate: 'Ruthless'.
	other := self generate: 'Merciless'.
	self assert: weapon talents first identicalTo: other talents first.
	build := CGGearSet
			equippedItems: {weapon.
					other}.
	self assert: (build canFireOnTriggerEdge: #pull of: weapon).
	self deny: (build canFireOnTriggerEdge: #release of: weapon).
	self
		assert: (build
				receiveConfirmedEvent: (self
						edge: #release
						from: weapon
						target: #enemy
						at: 1)) isEmpty.
	build
		receiveConfirmedEvent: (self
				edge: #pull
				from: weapon
				target: #enemy
				at: 2).
	self deny: (build canFireOnTriggerEdge: #pull of: weapon).
	self assert: (build canFireOnTriggerEdge: #release of: weapon).
	build
		receiveConfirmedEvent: (self
				edge: #pull
				from: weapon
				target: #enemy
				at: 2).
	build
		receiveConfirmedEvent: (self
				edge: #release
				from: weapon
				target: #other
				at: 2).
	self
		armBinaryTrigger: weapon
		in: build
		at: 3.
	shot := self
			edge: #pull
			from: weapon
			target: #enemy
			at: 4.
	effects := build receiveConfirmedEvent: shot.
	self
		assert: (effects collect: #kind) asArray
		equals: #(modifyShotDamage weaponExplosion).
	self assert: (self shotDamage: shot in: build) closeTo: 600.
	explosion := effects second.
	self assert: explosion target identicalTo: #enemy.
	self assert: explosion value radiusMetres equals: 7.
	self assert: (explosion value damageForWeaponDamage: 100) equals: 500.
	self assert: (build receiveConfirmedEvent: (explosion confirmedAt: 4)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						edge: #release
						from: weapon
						target: #enemy
						at: 5)) isEmpty
]

{ #category : 'tests' }
CGTGExoticRiflesTest >> testBinaryTriggerPreservesArmedStacksThroughMissesAndDetonatesOnRelease [
	| weapon build shot |
	weapon := self generate: 'Merciless'.
	build := CGGearSet equippedItems: {weapon}.
	self
		armBinaryTrigger: weapon
		in: build
		at: 1.
	self
		assert: (build
				receiveConfirmedEvent: (self
						edge: #pull
						from: weapon
						target: nil
						at: 2)) isEmpty.
	shot := self
			edge: #release
			from: weapon
			target: #enemy
			at: 3.
	self assert: (build receiveConfirmedEvent: shot) size equals: 2.
	self assert: (self shotDamage: shot in: build) closeTo: 600.
	build
		receiveConfirmedEvent: (self
				edge: #pull
				from: weapon
				target: #enemy
				at: 4).
	build
		receiveConfirmedEvent: (CGWeaponReloadEvent
				confirmedFrom: weapon
				roundsBeforeReload: 0
				at: 5).
	self deny: (build canFireOnTriggerEdge: #release of: weapon).
	self assert: (build canFireOnTriggerEdge: #pull of: weapon)
]

{ #category : 'tests' }
CGTGExoticRiflesTest >> testBittersweetBelowCapRepairsWithoutOpeningAHeadshotWindow [
	| weapon build effects |
	weapon := self generate: 'Bittersweet'.
	build := CGGearSet equippedItems: {weapon}.
	build
		receiveConfirmedEvent: (self
				hitFrom: weapon
				target: #ally
				at: 1
				facts: {#repairTargetKind -> #ally.
						#damage -> 50.
						#gadgetRepairBonus -> 0.02.
						#hitZone -> #head}).
	build
		receiveConfirmedEvent: (self
				hitFrom: weapon
				target: #enemy
				at: 1
				facts: {#headshot -> true}).
	effects := build
			receiveConfirmedEvent: (self
					hitFrom: weapon
					target: #gadget
					at: 2
					facts: {#repairTargetKind -> #gadget.
							#damage -> 100}).
	self assert: effects first value equals: 50.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						target: #enemy
						at: 3)) isEmpty
]

{ #category : 'tests' }
CGTGExoticRiflesTest >> testBittersweetRepairsAlliesAndGadgetsAndRefreshesHeadshotsAtEight [
	| weapon build effects shot forced resolved |
	weapon := self generate: 'Bittersweet'.
	build := CGGearSet equippedItems: {weapon}.
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						target: #ally
						at: 1
						facts: {#repairTargetKind -> #ally.
								#damage -> 50.
								#gadgetRepairBonus -> 0.02.
								#hitZone -> #head})) isEmpty.
	9
		timesRepeat: [ build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						target: #enemy
						at: 2
						facts: {#hitZone -> #head}) ].
	effects := build
			receiveConfirmedEvent: (self
					hitFrom: weapon
					target: #ally
					at: 3
					facts: {#repairTargetKind -> #ally.
							#damage -> 100.
							#gadgetRepairBonus -> 0.02}).
	self
		assert: (effects collect: #kind) asArray
		equals: #(repairArmor grantBonusArmor).
	self assert: effects first value equals: 400.
	self assert: effects second armorFraction closeTo: 0.32.
	self assert: effects second durationSeconds equals: 10.
	self
		assert: (build receiveConfirmedEvent: (effects first confirmedAt: 3)) isEmpty.
	shot := self
			shotFrom: weapon
			target: #enemy
			at: 10.999.
	forced := (build receiveConfirmedEvent: shot) first.
	self assert: forced kind equals: #forceHeadshot.
	resolved := CGWeaponHitEvent
			confirmedFrom: weapon
			target: #enemy
			at: 10.999
			facts: {#hitZone -> #head}
			cause: forced.
	self assert: (build receiveConfirmedEvent: resolved) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						target: #enemy
						at: 11)) isEmpty.
	effects := build
			receiveConfirmedEvent: (self
					hitFrom: weapon
					target: #gadget
					at: 12
					facts: {#repairTargetKind -> #gadget.
							#damage -> 50}).
	self assert: effects size equals: 1.
	self assert: effects first kind equals: #repairGadget.
	self assert: effects first target identicalTo: #gadget.
	self assert: effects first value equals: 200.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						target: #enemy
						at: 19.999)) first kind
		equals: #forceHeadshot.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						target: #enemy
						at: 20)) isEmpty
]

{ #category : 'tests' }
CGTGExoticRiflesTest >> testDiamondbackReloadChoosesAnotherMarkWithoutExtendingTheCriticalWindow [
	| weapon build reload effects |
	weapon := self generate: 'Diamondback'.
	build := CGGearSet equippedItems: {weapon}.
	build
		receiveConfirmedEvent: (CGWeaponTargetScanEvent
				confirmedFor: weapon
				enemies: {#one -> 6}
				sample: nil
				at: 1).
	build
		receiveConfirmedEvent: (self
				shotFrom: weapon
				target: #one
				at: 2).
	reload := CGWeaponReloadEvent
			confirmedFrom: weapon
			at: 3
			facts: {#roundsBeforeReload -> 0.
					#magazineCapacity -> 8.
					#roundsAfterReload -> 8.
					#nearbyEnemies
						-> {#two -> 7.
								#three -> 10}.
					#targetSample -> 0.1}.
	effects := build receiveConfirmedEvent: reload.
	self assert: effects first target identicalTo: #two.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						target: #bystander
						at: 6)) first kind
		equals: #guaranteeCriticalHit.
	self assert: (build receiveConfirmedTimeTickAt: 7) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						target: #bystander
						at: 7)) isEmpty.
	effects := build
			receiveConfirmedEvent: (CGEnemyDefeatEvent
					confirmed: #two
					at: 8
					nearby: nil).
	self
		assert: (effects collect: #kind) asArray
		equals: #(clearDiamondbackMark requestTargetScan)
]

{ #category : 'tests' }
CGTGExoticRiflesTest >> testDiamondbackUsesConfirmedSelectionAndExpiresTheCriticalWindowExactly [
	| weapon build scan shot effects |
	weapon := self generate: 'Diamondback'.
	build := CGGearSet equippedItems: {weapon}.
	scan := CGWeaponTargetScanEvent
			confirmedFor: weapon
			enemies: {#near -> 4.
					#boundary -> 20.
					#outside -> 20.01}
			sample: 0.9
			at: 1.
	effects := build receiveConfirmedEvent: scan.
	self assert: effects first kind equals: #markDiamondbackTarget.
	self assert: effects first target identicalTo: #boundary.
	shot := self
			shotFrom: weapon
			target: #boundary
			at: 2.
	effects := build receiveConfirmedEvent: shot.
	self
		assert: (effects collect: #kind) asArray
		equals: #(guaranteeCriticalHit clearDiamondbackMark modifyShotDamage).
	self assert: (self shotDamage: shot in: build) closeTo: 120.
	shot := self
			shotFrom: weapon
			target: #unmarked
			at: 6.999.
	effects := build receiveConfirmedEvent: shot.
	self assert: (effects collect: #kind) asArray equals: #(guaranteeCriticalHit).
	self assert: (self shotDamage: shot in: build) closeTo: 100.
	self
		assert: (build receiveConfirmedTimeTickAt: 7) first kind
		equals: #requestTargetScan.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						target: #near
						at: 7)) isEmpty.
	self assert: (build receiveConfirmedTimeTickAt: 7) isEmpty.
	scan := CGWeaponTargetScanEvent
			confirmedFor: weapon
			enemies: {#farther -> 25.
					#closest -> 24}
			sample: nil
			at: 7.
	self
		assert: (build receiveConfirmedEvent: scan) first target
		identicalTo: #closest
]

{ #category : 'tests' }
CGTGExoticRiflesTest >> testDoctorHomeCollectsOnePickupForThePartyAfterUnequipping [
	| weapon build pickup effects collected |
	weapon := self generate: 'Doctor Home'.
	build := CGGearSet equippedItems: {weapon} confirmedAt: 0.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						target: #enemy
						at: 1)) first value
		equals: 6.
	build
		receiveConfirmedEvent: (self
				shotFrom: weapon
				target: #expires
				at: 2).
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						target: #enemy
						at: 3)) first value
		equals: 8.
	build equippedItems: #() confirmedAt: 4.
	self
		assert: (build
				receiveConfirmedEvent: (CGEnemyDefeatEvent
						confirmed: #expires
						at: 7
						nearby: nil)) isEmpty.
	pickup := (build
			receiveConfirmedEvent: (CGEnemyDefeatEvent
					confirmed: #enemy
					at: 7.5
					nearby: nil)) first.
	self assert: pickup armorRepairFraction equals: 1 / 10.
	self deny: pickup grantsBonusArmor.
	self
		assert: (build
				receiveConfirmedEvent: (CGEnemyDefeatEvent
						confirmed: #enemy
						at: 8
						nearby: nil)) isEmpty.
	collected := CGPartyArmorPickupCollectedEvent
			confirmedPickup: pickup
			collectedBy: #wearer
			partyArmor: {#wearer -> 1000.
					#ally -> 800}
			at: 9.
	effects := build receiveConfirmedEvent: collected.
	self assert: (effects collect: #target) asArray equals: #(#wearer #ally).
	self assert: (effects collect: #value) asArray equals: #(100 80).
	self
		assert: (effects
				allSatisfy: [ :each | 
					each kind == #repairArmor
						and: [ each origin == weapon and: [ each event cause == pickup ] ] ]).
	self
		assert: (build receiveConfirmedEvent: (effects first confirmedAt: 9)) isEmpty.
	self
		should: [ build
				receiveConfirmedEvent: (CGPartyArmorPickupCollectedEvent
						confirmedPickup: pickup
						collectedBy: #wearer
						partyArmor: {#wearer -> 1000}
						at: 10) ]
		raise: Error
]

{ #category : 'tests' }
CGTGExoticRiflesTest >> testRavenousDefensivePrimersOnlyAmplifyArmorPlateShotsInTheirWindow [
	| weapon other build earlyShot trigger effects context rule shot |
	weapon := self generate: 'The Ravenous'.
	other := self generate: 'Doctor Home'.
	build := CGGearSet
			equippedItems: {weapon.
					other}.
	rule := self weaponDamage.
	5
		timesRepeat: [ build
				receiveConfirmedEvent: (self
						barrelsFrom: weapon
						targets: #(#enemy #enemy)
						shoulder: #left
						at: 1) ].
	earlyShot := self
			shotFrom: other
			target: #enemy
			at: 2.
	build receiveConfirmedEvent: earlyShot.
	trigger := self
			barrelsFrom: weapon
			targets: {#enemy.
					nil}
			shoulder: #right
			at: 2.
	effects := build receiveConfirmedEvent: trigger.
	self
		assert: (effects collect: #kind) asArray
		equals: #(grantBonusArmor grantTimedStatBonus).
	self assert: effects first armorFraction equals: 4 / 5.
	self assert: effects first durationSeconds equals: 5.
	self assert: effects second expiresAt equals: 7.
	context := CGWeaponStatContext sourceItem: weapon recipient: #wearer.
	context armorPlateHit: true.
	self
		assert: (build
				calculateStat: rule
				base: 100
				context: context
				forShot: trigger
				applyingTimedEffects: effects) value
		closeTo: 100.
	shot := self
			shotFrom: other
			target: #enemy
			at: 3.
	build receiveConfirmedEvent: shot.
	context := CGWeaponStatContext sourceItem: other recipient: #wearer.
	context armorPlateHit: true.
	self
		assert: (build
				calculateStat: rule
				base: 100
				context: context
				forShot: shot
				applyingTimedEffects: effects) value
		closeTo: 300.
	context armorPlateHit: false.
	self
		assert: (build
				calculateStat: rule
				base: 100
				context: context
				forShot: shot
				applyingTimedEffects: effects) value
		closeTo: 100.
	context armorPlateHit: true.
	build advanceConfirmedTimeTo: 7.
	self
		assert: (build
				calculateStat: rule
				base: 100
				context: context
				applyingTimedEffects: effects) value
		closeTo: 100.
	self
		assert: (build
				calculateStat: rule
				base: 100
				context: context
				forShot: shot
				applyingTimedEffects: effects) value
		closeTo: 300
]

{ #category : 'tests' }
CGTGExoticRiflesTest >> testRavenousDetonatesOppositePrimersOncePerTargetAndDoublesAtTen [
	| weapon build shots effects |
	weapon := self generate: 'The Ravenous'.
	self assert: weapon item roundsPerTrigger equals: 2.
	build := CGGearSet equippedItems: {weapon}.
	self
		assert: (build
				receiveConfirmedEvent: (self
						barrelsFrom: weapon
						targets: #(#first #first)
						shoulder: #right
						at: 1)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						barrelsFrom: weapon
						targets: #(#first #second)
						shoulder: #right
						at: 2)) isEmpty.
	shots := self
			barrelsFrom: weapon
			targets: #(#first #first)
			shoulder: #left
			at: 3.
	effects := build receiveConfirmedEvent: shots.
	self assert: effects size equals: 1.
	self assert: effects first kind equals: #dealPrimerDamage.
	self assert: effects first target identicalTo: #first.
	self assert: effects first value equals: 300.
	effects := build
			receiveConfirmedEvent: (self
					barrelsFrom: weapon
					targets: {nil.
							#second}
					shoulder: #left
					at: 4).
	self assert: effects size equals: 1.
	self assert: effects first value equals: 100.
	5
		timesRepeat: [ self
				assert: (build
						receiveConfirmedEvent: (self
								barrelsFrom: weapon
								targets: #(#third #third)
								shoulder: #right
								at: 5)) isEmpty ].
	effects := build
			receiveConfirmedEvent: (self
					barrelsFrom: weapon
					targets: {nil.
							#third}
					shoulder: #left
					at: 6).
	self assert: effects size equals: 1.
	self assert: effects first value equals: 2000.
	self
		assert: (build receiveConfirmedEvent: (effects first confirmedAt: 6)) isEmpty
]

{ #category : 'tests' }
CGTGExoticRiflesTest >> testTriggerPermissionUsesTheActiveHandheldSlots [
	| primary secondary binary other build |
	primary := CGEquipmentSlot primary.
	secondary := CGEquipmentSlot secondary.
	binary := self generate: 'Merciless'.
	other := self generate: 'Doctor Home'.
	build := CGGearSet
			equipmentSlots: {primary.
					secondary}.
	build
		equip: binary in: primary;
		equip: other in: secondary.
	build activeHandheldSlots: {secondary}.
	self deny: (build canFireOnTriggerEdge: #pull of: binary).
	self assert: (build canFireOnTriggerEdge: #pull of: other).
	self deny: (build canFireOnTriggerEdge: #release of: other).
	build activeHandheldSlots: {primary}.
	self assert: (build canFireOnTriggerEdge: #pull of: binary).
	self deny: (build canFireOnTriggerEdge: #pull of: other)
]

{ #category : 'tests' }
CGTGExoticRiflesTest >> testVindicatorKeepsOneHighlightPerEnemyUntilScopeEnds [
	| weapon other build observed effects shot |
	weapon := self generate: 'Vindicator'.
	other := self generate: 'Doctor Home'.
	build := CGGearSet
			equippedItems: {weapon.
					other}.
	observed := CGWeaponTargetSectionsEvent
			confirmedFor: weapon
			enemy: #first
			sections: #(head torso arms)
			sample: 0.6
			at: 1.
	self assert: (build receiveConfirmedEvent: observed) isEmpty.
	build
		receiveConfirmedEvent: (CGGameplayEvent
				confirmed: #weaponScoped
				source: weapon
				target: nil
				at: 2).
	observed := CGWeaponTargetSectionsEvent
			confirmedFor: weapon
			enemy: #first
			sections: #(head torso arms)
			sample: 0.6
			at: 2.
	effects := build receiveConfirmedEvent: observed.
	self assert: effects first kind equals: #highlightBodySection.
	self assert: effects first value identicalTo: #torso.
	self
		assert: (build
				receiveConfirmedEvent: (CGWeaponTargetSectionsEvent
						confirmedFor: weapon
						enemy: #first
						sections: #(head)
						sample: nil
						at: 3)) isEmpty.
	effects := build
			receiveConfirmedEvent: (CGWeaponTargetSectionsEvent
					confirmedFor: weapon
					enemy: #second
					sections: #(head arms)
					sample: 0.9
					at: 3).
	self assert: effects first value identicalTo: #arms.
	shot := self
			shotFrom: weapon
			enemy: #first
			section: #torso
			at: 4.
	build receiveConfirmedEvent: shot.
	self assert: (self shotDamage: shot in: build) closeTo: 160.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						enemy: #second
						section: #torso
						at: 4)) isEmpty.
	effects := build
			receiveConfirmedEvent: (CGEnemyDefeatEvent
					confirmed: #first
					at: 5
					nearby: nil).
	self assert: effects first kind equals: #clearHighlightedBodySection.
	effects := build
			receiveConfirmedEvent: (CGGameplayEvent
					confirmed: #weaponUnscoped
					source: weapon
					target: nil
					at: 6).
	self assert: effects first kind equals: #clearHighlightedBodySections.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						enemy: #second
						section: #arms
						at: 7)) isEmpty.
	build
		receiveConfirmedEvent: (CGGameplayEvent
				confirmed: #weaponScoped
				source: weapon
				target: nil
				at: 8).
	effects := build
			receiveConfirmedEvent: (CGWeaponTargetSectionsEvent
					confirmedFor: weapon
					enemy: #second
					sections: #(head)
					sample: nil
					at: 8).
	self assert: effects first value identicalTo: #head
]

{ #category : 'private' }
CGTGExoticRiflesTest >> weaponDamage [
	^ catalog
		statRuleFor: (catalog named: 'Weapon Damage' among: catalog attributes)
]
