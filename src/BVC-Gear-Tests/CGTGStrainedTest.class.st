"
Checks confirmed firing, interval boundaries and independent maximums for Strained.
"
Class {
	#name : 'CGTGStrainedTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGStrainedTest >> confirm: aKind from: aWeapon at: aTime in: aBuild [
	^ aBuild
		receiveConfirmedEvent: (CGGameplayEvent
				confirmed: aKind
				source: aWeapon
				target: nil
				at: aTime)
]

{ #category : 'support' }
CGTGStrainedTest >> criticalDamageFor: aWeapon in: aBuild [
	| attribute |
	attribute := catalog named: 'Critical Hit Damage' among: catalog attributes.
	^ (aBuild
		calculateStat: (catalog statRuleFor: attribute)
		base: 0
		context: (CGStatContext sourceItem: aWeapon recipient: #player)) value
]

{ #category : 'running' }
CGTGStrainedTest >> setUp [
	| talent |
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	talent := catalog named: 'Perfectly Strained' among: catalog talents.
	catalog
		define: CGWeapon
		named: 'Test Perfectly Strained Weapon'
		configure: [ :item | 
			item
				type: (catalog named: 'Submachine Gun' among: catalog itemTypes);
				talentSlots: {CGTalentSlot fixed: talent} ].
	release := CGCatalogServer new publish: catalog
]

{ #category : 'tests' }
CGTGStrainedTest >> testFiringStateBelongsToTheCarriedWeaponAndEncounter [
	| weapon other build otherBuild |
	weapon := self weaponNamed: 'ACR' withTalent: 'Strained'.
	other := self weaponNamed: 'ACR' withTalent: 'Strained'.
	build := CGGearSet
			equippedItems: {weapon.
					other}.
	otherBuild := CGGearSet equippedItems: {weapon}.
	self
		confirm: #weaponFiringStarted
		from: weapon
		at: 0
		in: build.
	build advanceConfirmedTimeTo: 0.5.
	self assert: (self criticalDamageFor: other in: build) equals: 0.
	self
		confirm: #weaponFiringStarted
		from: other
		at: 1
		in: build.
	self
		confirm: #weaponFiringStopped
		from: other
		at: 2
		in: build.
	self assert: (self criticalDamageFor: other in: build) equals: 0.
	self assert: (self criticalDamageFor: weapon in: build) closeTo: 0.40.
	otherBuild advanceConfirmedTimeTo: 2.
	self assert: (self criticalDamageFor: weapon in: otherBuild) equals: 0
]

{ #category : 'tests' }
CGTGStrainedTest >> testPerfectReachesEightStacksAndRebuildsAfterStopping [
	| weapon build |
	weapon := self
			weaponNamed: 'Test Perfectly Strained Weapon'
			withTalent: 'Perfectly Strained'.
	build := CGGearSet equippedItems: {weapon}.
	self
		confirm: #weaponFiringStarted
		from: weapon
		at: 2
		in: build.
	build advanceConfirmedTimeTo: 5.99.
	self assert: (self criticalDamageFor: weapon in: build) closeTo: 0.70.
	build advanceConfirmedTimeTo: 6.
	self assert: (self criticalDamageFor: weapon in: build) closeTo: 0.80.
	build advanceConfirmedTimeTo: 8.
	self assert: (self criticalDamageFor: weapon in: build) closeTo: 0.80.
	self
		confirm: #weaponFiringStopped
		from: weapon
		at: 9
		in: build.
	self assert: (self criticalDamageFor: weapon in: build) equals: 0.
	self
		confirm: #weaponFiringStarted
		from: weapon
		at: 10
		in: build.
	build advanceConfirmedTimeTo: 10.5.
	self assert: (self criticalDamageFor: weapon in: build) closeTo: 0.10
]

{ #category : 'tests' }
CGTGStrainedTest >> testStandardCountsCompleteHalfSecondsAndDoesNotRestartDuringFiring [
	| weapon build |
	weapon := self weaponNamed: 'ACR' withTalent: 'Strained'.
	build := CGGearSet equippedItems: {weapon}.
	self
		confirm: #weaponFiringStarted
		from: weapon
		at: 0.2
		in: build.
	self
		confirm: #weaponFiringStarted
		from: weapon
		at: 0.4
		in: build.
	build advanceConfirmedTimeTo: 0.699.
	self assert: (self criticalDamageFor: weapon in: build) equals: 0.
	build advanceConfirmedTimeTo: 0.7.
	self assert: (self criticalDamageFor: weapon in: build) closeTo: 0.10.
	build advanceConfirmedTimeTo: 2.699.
	self assert: (self criticalDamageFor: weapon in: build) closeTo: 0.40.
	build advanceConfirmedTimeTo: 2.7.
	self assert: (self criticalDamageFor: weapon in: build) closeTo: 0.50.
	build advanceConfirmedTimeTo: 10.
	self assert: (self criticalDamageFor: weapon in: build) closeTo: 0.50
]

{ #category : 'support' }
CGTGStrainedTest >> weaponNamed: aLabel withTalent: talentLabel [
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
