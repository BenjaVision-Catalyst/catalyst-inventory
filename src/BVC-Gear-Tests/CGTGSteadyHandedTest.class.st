"
Checks handling stacks, magazine refill effects, and hit attribution for Steady Handed.
"
Class {
	#name : 'CGTGSteadyHandedTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGSteadyHandedTest >> assertBonuses: expected from: aWeapon in: aBuild [
	| context |
	context := CGStatContext sourceItem: aWeapon recipient: #player.
	#('Accuracy' 'Stability')
		do: [ :name | 
			| attribute result |
			attribute := catalog named: name among: catalog attributes.
			result := aBuild
					calculateStat: (catalog statRuleFor: attribute)
					base: 0
					context: context.
			self assert: result value closeTo: expected ]
]

{ #category : 'support' }
CGTGSteadyHandedTest >> hitFrom: aWeapon at: aTime [
	^ CGWeaponHitEvent
		confirmedFrom: aWeapon
		target: #enemy
		at: aTime
		facts: #()
]

{ #category : 'running' }
CGTGSteadyHandedTest >> setUp [
	| talent |
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	talent := catalog named: 'Perfectly Steady Handed' among: catalog talents.
	catalog
		define: CGWeapon
		named: 'Test Perfectly Steady Handed Weapon'
		configure: [ :item | 
			item
				type: (catalog named: 'Light Machine Gun' among: catalog itemTypes);
				talentSlots: {CGTalentSlot fixed: talent} ].
	release := CGCatalogServer new publish: catalog
]

{ #category : 'tests' }
CGTGSteadyHandedTest >> testBothVariantsSpendTheirStacksOnOneRefillEffect [
	#(#('ACR' 'Steady Handed' 100 0.99) #('Test Perfectly Steady Handed Weapon' 'Perfectly Steady Handed' 75 0.74))
		do: [ :example | 
			| weapon build hit effects refill confirmation |
			weapon := self weaponNamed: example first withTalent: example second.
			build := CGGearSet equippedItems: {weapon}.
			example third - 1
				timesRepeat: [ self
						assert: (build receiveConfirmedEvent: (self hitFrom: weapon at: 1)) isEmpty ].
			self
				assertBonuses: example fourth
				from: weapon
				in: build.
			hit := self hitFrom: weapon at: 2.
			effects := build receiveConfirmedEvent: hit.
			self assert: effects size equals: 1.
			refill := effects first.
			self assert: refill kind equals: #refillMagazine.
			self assert: refill target identicalTo: weapon.
			self assert: refill origin identicalTo: weapon.
			self assert: refill event identicalTo: hit.
			self
				assertBonuses: 0
				from: weapon
				in: build.
			self assert: (build receiveConfirmedEvent: hit) isEmpty.
			confirmation := refill confirmedAt: 3.
			self assert: confirmation kind equals: #magazineRefilled.
			self assert: confirmation cause identicalTo: refill.
			self assert: (build receiveConfirmedEvent: confirmation) isEmpty.
			self assert: build gameplayOutcomes last event identicalTo: confirmation.
			self
				assertBonuses: 0
				from: weapon
				in: build.
			self
				assert: (build receiveConfirmedEvent: (self hitFrom: weapon at: 4)) isEmpty.
			self
				assertBonuses: 0.01
				from: weapon
				in: build ]
]

{ #category : 'tests' }
CGTGSteadyHandedTest >> testShotReloadAndElapsedTimeLeaveTheExistingHitCount [
	| weapon build |
	weapon := self weaponNamed: 'ACR' withTalent: 'Steady Handed'.
	build := CGGearSet equippedItems: {weapon}.
	build receiveConfirmedEvent: (self hitFrom: weapon at: 1).
	build
		receiveConfirmedEvent: (CGWeaponShotEvent
				confirmedFrom: weapon
				target: #enemy
				hit: true
				inCover: false
				at: 2).
	build
		receiveConfirmedEvent: (CGWeaponReloadEvent
				confirmedFrom: weapon
				roundsBeforeReload: 0
				at: 3).
	build advanceConfirmedTimeTo: 90.
	self
		assertBonuses: 0.01
		from: weapon
		in: build
]

{ #category : 'tests' }
CGTGSteadyHandedTest >> testStacksBelongToTheirCarriedWeaponAndEncounter [
	| weapon other build otherBuild hit |
	weapon := self weaponNamed: 'ACR' withTalent: 'Steady Handed'.
	other := self weaponNamed: 'ACR' withTalent: 'Steady Handed'.
	build := CGGearSet
			equippedItems: {weapon.
					other}.
	otherBuild := CGGearSet equippedItems: {weapon}.
	hit := self hitFrom: weapon at: 1.
	build receiveConfirmedEvent: hit.
	build receiveConfirmedEvent: hit.
	self
		assertBonuses: 0.01
		from: weapon
		in: build.
	self
		assertBonuses: 0
		from: other
		in: build.
	build receiveConfirmedEvent: (self hitFrom: other at: 2).
	build receiveConfirmedEvent: (self hitFrom: other at: 3).
	self
		assertBonuses: 0.01
		from: weapon
		in: build.
	self
		assertBonuses: 0.02
		from: other
		in: build.
	self
		assertBonuses: 0
		from: weapon
		in: otherBuild
]

{ #category : 'support' }
CGTGSteadyHandedTest >> weaponNamed: aLabel withTalent: talentLabel [
	| definition talent |
	definition := catalog named: aLabel among: catalog items.
	talent := catalog named: talentLabel among: catalog talents.
	^ release
		generateItem: definition
		atLevel: 40
		tier: CGItemTier highEnd
		using: (Random seed: 19)
		requests: {CGTalentSelectionRequest
					slot: definition talentSlots first
					talent: talent}
]
