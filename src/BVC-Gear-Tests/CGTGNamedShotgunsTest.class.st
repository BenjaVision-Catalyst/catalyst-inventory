"
Verifies named Shotgun generation, Auxiliary equipment, and the named gameplay effects.
"
Class {
	#name : 'CGTGNamedShotgunsTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGNamedShotgunsTest >> definitionNamed: aName [
	^ catalog named: aName among: catalog items
]

{ #category : 'support' }
CGTGNamedShotgunsTest >> fixedStat: aLabel from: aWeapon [
	^ (aWeapon fixedAttributes detect: [ :v | v attribute label = aLabel ])
		magnitude
]

{ #category : 'support' }
CGTGNamedShotgunsTest >> generate: aName [
	^ release
		generateItem: (self definitionNamed: aName)
		atLevel: 40
		tier: CGItemTier highEnd
		using: (Random seed: 17)
		requests: #()
]

{ #category : 'support' }
CGTGNamedShotgunsTest >> hitFrom: aWeapon damage: aDamage defeat: isDefeat at: aTime [
	^ CGWeaponHitEvent
		confirmedFrom: aWeapon
		target: #enemy
		at: aTime
		facts: {#damage -> aDamage.
				#defeatedTarget -> isDefeat}
]

{ #category : 'running' }
CGTGNamedShotgunsTest >> setUp [
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	release := CGCatalogServer new publish: catalog
]

{ #category : 'support' }
CGTGNamedShotgunsTest >> statRuleNamed: aLabel [
	^ catalog statRuleFor: (catalog named: aLabel among: catalog attributes)
]

{ #category : 'tests' }
CGTGNamedShotgunsTest >> testBackupBoomstickPresetsItsMajorCoreAndUsesAuxiliary [
	| weapon stock build damageRoll |
	weapon := self generate: 'Backup Boomstick'.
	stock := self generate: 'Sawed-Off Double Barrel'.
	damageRoll := weapon majorAttributeRolls first.
	self assert: damageRoll value attribute label equals: 'Weapon Damage Bonus'.
	self assert: damageRoll value magnitude equals: 0.17.
	self assert: damageRoll slot presetValue identicalTo: damageRoll value.
	self
		assert: (damageRoll slot hardMaximumFor: damageRoll value attribute)
		equals: 0.17.
	self assert: weapon majorAttributeRolls size equals: 2.
	self assert: weapon minorAttributeRolls size equals: 1.
	self assert: weapon talents isEmpty.
	self assert: (CGEquipmentSlot auxiliary acceptsItem: weapon).
	self deny: (CGEquipmentSlot primary acceptsItem: weapon).
	self deny: (CGEquipmentSlot secondary acceptsItem: weapon).
	self deny: (CGEquipmentSlot auxiliary acceptsItem: stock).
	build := CGGearSet equippedItems: {weapon}.
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				from: weapon
				in: build)
		closeTo: 117
]

{ #category : 'tests' }
CGTGNamedShotgunsTest >> testFirestarterRequiresFirewallAndReturnsToItsAuxiliaryAssignment [
	| weapon slot build firewall |
	weapon := self generate: 'Firestarter'.
	slot := CGEquipmentSlot auxiliary.
	build := CGGearSet equipmentSlots: {slot} catalogRelease: release.
	firewall := catalog named: 'Firewall' among: catalog specializations.
	build selectSpecialization: firewall confirmedAt: 1.
	build replaceEquipmentAssignments: {slot -> weapon} asDictionary confirmedAt: 1.
	self assert: (build equippedItemAt: slot) identicalTo: weapon.
	build selectSpecialization: nil confirmedAt: 2.
	self assert: (build equippedItemAt: slot) isNil.
	self assert: (build configuredItemAt: slot) identicalTo: weapon.
	build selectSpecialization: firewall confirmedAt: 3.
	self assert: (build equippedItemAt: slot) identicalTo: weapon
]

{ #category : 'tests' }
CGTGNamedShotgunsTest >> testPrimerRoundsRefreshesTheTargetDebuffAcrossSources [
	| first second slot firstBuild secondBuild firewall defender context rule older newer result |
	first := self generate: 'Firestarter'.
	second := self generate: 'Firestarter'.
	slot := CGEquipmentSlot auxiliary.
	firewall := catalog named: 'Firewall' among: catalog specializations.
	firstBuild := CGGearSet equipmentSlots: {slot} catalogRelease: release.
	secondBuild := CGGearSet equipmentSlots: {slot} catalogRelease: release.
	firstBuild selectSpecialization: firewall confirmedAt: 1.
	secondBuild selectSpecialization: firewall confirmedAt: 1.
	firstBuild
		replaceEquipmentAssignments: {slot -> first} asDictionary
		confirmedAt: 1.
	secondBuild
		replaceEquipmentAssignments: {slot -> second} asDictionary
		confirmedAt: 1.
	self
		assert: (firstBuild
				receiveConfirmedEvent: (self
						hitFrom: first
						damage: 0
						defeat: false
						at: 1)) isEmpty.
	older := (firstBuild
			receiveConfirmedEvent: (self
					hitFrom: first
					damage: 10
					defeat: false
					at: 2)) first.
	newer := (secondBuild
			receiveConfirmedEvent: (self
					hitFrom: second
					damage: 10
					defeat: false
					at: 4)) first.
	defender := CGGearSet equippedItems: #().
	defender advanceConfirmedTimeTo: 5.
	context := CGStatContext sourceItem: nil recipient: #enemy.
	rule := self statRuleNamed: 'Burn Resistance'.
	result := defender
			calculateStat: rule
			base: 0.8
			context: context
			applyingTimedEffects: {newer.
					older}.
	self assert: result value closeTo: 0.4.
	self assert: result contributions first origin identicalTo: second.
	self
		assert: (defender
				calculateStat: rule
				base: 0.8
				context: (CGStatContext sourceItem: nil recipient: #otherEnemy)
				applyingTimedEffects: {newer.
						older}) value
		closeTo: 0.8.
	defender advanceConfirmedTimeTo: 9.
	self
		assert: (defender
				calculateStat: rule
				base: 0.8
				context: context
				applyingTimedEffects: {newer.
						older}) value
		closeTo: 0.8
]

{ #category : 'tests' }
CGTGNamedShotgunsTest >> testPrintedDerivedStatsAreAppliedOnlyOnce [
	| rock sendOff cuelebre build speed |
	rock := self generate: 'Rock n'' Roll'.
	sendOff := self generate: 'The Send-Off'.
	cuelebre := self generate: 'Cuélebre'.
	build := CGGearSet
			equippedItems: {rock.
					sendOff.
					cuelebre}.
	self assert: (self fixedStat: 'Magazine Capacity' from: rock) equals: 20.
	self
		assert: (self
				valueOf: 'Magazine Capacity'
				base: 20
				from: rock
				in: build)
		closeTo: 30.
	self assert: (self fixedStat: 'Optimal Range' from: sendOff) equals: 16.
	self
		assert: (self
				valueOf: 'Optimal Range'
				base: 16
				from: sendOff
				in: build)
		closeTo: 32.
	self assert: (self fixedStat: 'Reload Time' from: cuelebre) closeTo: 3.35.
	speed := self
			valueOf: 'Reload Speed'
			base: 0
			from: cuelebre
			in: build.
	self assert: speed closeTo: 0.50.
	self assert: (3.35 / (1 + speed) roundTo: 0.01) closeTo: 2.23
]

{ #category : 'tests' }
CGTGNamedShotgunsTest >> testTheMopPresetsItsMinorAndRestoresArmourOnItsOwnDefeats [
	| mop other build value effect confirmation |
	mop := self generate: 'The Mop'.
	other := self generate: 'Stack Broker'.
	build := CGGearSet
			equippedItems: {mop.
					other}.
	self assert: mop minorAttributeRolls size equals: 1.
	value := mop minorAttributeRolls first value.
	self assert: value attribute label equals: 'Armour on Kill'.
	self assert: value magnitude equals: 0.1.
	self assert: mop minorAttributeRolls first slot presetValue identicalTo: value.
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: mop
						damage: 10
						defeat: false
						at: 1)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: other
						damage: 10
						defeat: true
						at: 2)) isEmpty.
	effect := (build
			receiveConfirmedEvent: (self
					hitFrom: mop
					damage: 10
					defeat: true
					at: 3)) first.
	self assert: effect kind equals: #restoreArmor.
	self assert: effect value equals: 0.1.
	self assert: effect target identicalTo: build.
	self assert: effect origin identicalTo: mop.
	confirmation := effect confirmedAt: 4.
	self assert: confirmation cause identicalTo: effect.
	self assert: (build receiveConfirmedEvent: confirmation) isEmpty
]

{ #category : 'support' }
CGTGNamedShotgunsTest >> valueOf: aLabel base: aBase from: aWeapon in: build [
	^ (build
		calculateStat: (self statRuleNamed: aLabel)
		base: aBase
		context: (CGStatContext sourceItem: aWeapon recipient: #attacker)) value
]
