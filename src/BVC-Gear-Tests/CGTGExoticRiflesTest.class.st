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
