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
