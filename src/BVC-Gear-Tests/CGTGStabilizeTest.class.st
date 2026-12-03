"
Checks Stabilize shot attribution, stack caps and confirmed reset timing.
"
Class {
	#name : 'CGTGStabilizeTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGStabilizeTest >> assertBonuses: expected from: aWeapon in: aBuild [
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

{ #category : 'running' }
CGTGStabilizeTest >> setUp [
	| talent |
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	talent := catalog named: 'Perfect Stabilize' among: catalog talents.
	catalog
		define: CGWeapon
		named: 'Test Perfect Stabilize Weapon'
		configure: [ :item | 
			item
				type: (catalog named: 'Assault Rifle' among: catalog itemTypes);
				talentSlots: {CGTalentSlot fixed: talent} ].
	release := CGCatalogServer new publish: catalog
]

{ #category : 'support' }
CGTGStabilizeTest >> shotFrom: aWeapon at: aTime [
	^ CGWeaponShotEvent
		confirmedFrom: aWeapon
		target: nil
		hit: false
		inCover: false
		at: aTime
]

{ #category : 'support' }
CGTGStabilizeTest >> stopFiringFrom: aWeapon at: aTime in: aBuild [
	^ aBuild
		receiveConfirmedEvent: (CGGameplayEvent
				confirmed: #weaponFiringStopped
				source: aWeapon
				target: nil
				at: aTime)
]

{ #category : 'tests' }
CGTGStabilizeTest >> testEachVariantHasItsOwnCapAndResetDelay [
	| standard perfect build |
	standard := self weaponNamed: 'ACR' withTalent: 'Stabilize'.
	perfect := self
			weaponNamed: 'Test Perfect Stabilize Weapon'
			withTalent: 'Perfect Stabilize'.
	build := CGGearSet
			equippedItems: {standard.
					perfect}.
	76
		timesRepeat: [ build receiveConfirmedEvent: (self shotFrom: standard at: 1).
			build receiveConfirmedEvent: (self shotFrom: perfect at: 1) ].
	self
		assertBonuses: 0.60
		from: standard
		in: build.
	self
		assertBonuses: 0.75
		from: perfect
		in: build.
	self
		stopFiringFrom: standard
		at: 2
		in: build.
	self
		stopFiringFrom: perfect
		at: 2
		in: build.
	build advanceConfirmedTimeTo: 6.
	self
		assertBonuses: 0
		from: standard
		in: build.
	self
		assertBonuses: 0.75
		from: perfect
		in: build.
	build advanceConfirmedTimeTo: 7.99.
	self
		assertBonuses: 0.75
		from: perfect
		in: build.
	build advanceConfirmedTimeTo: 8.
	self
		assertBonuses: 0
		from: perfect
		in: build
]

{ #category : 'tests' }
CGTGStabilizeTest >> testOnlyOncePerConfirmedShotAndPerCarriedWeapon [
	| weapon other build shot |
	weapon := self weaponNamed: 'ACR' withTalent: 'Stabilize'.
	other := self weaponNamed: 'ACR' withTalent: 'Stabilize'.
	build := CGGearSet
			equippedItems: {weapon.
					other}.
	self
		stopFiringFrom: weapon
		at: 1
		in: build.
	shot := self shotFrom: weapon at: 2.
	build receiveConfirmedEvent: shot.
	build receiveConfirmedEvent: shot.
	build
		receiveConfirmedEvent: (CGWeaponHitEvent
				confirmedFrom: weapon
				target: #enemy
				at: 3
				facts: #()).
	build receiveConfirmedEvent: (self shotFrom: other at: 3).
	self
		stopFiringFrom: other
		at: 4
		in: build.
	self
		assertBonuses: 0.01
		from: weapon
		in: build.
	build advanceConfirmedTimeTo: 8.
	self
		assertBonuses: 0.01
		from: weapon
		in: build.
	self
		assertBonuses: 0
		from: other
		in: build
]

{ #category : 'tests' }
CGTGStabilizeTest >> testOriginalStopDeadlineSurvivesResumedFireAndRepeatedStops [
	| weapon build |
	weapon := self weaponNamed: 'ACR' withTalent: 'Stabilize'.
	build := CGGearSet equippedItems: {weapon}.
	build receiveConfirmedEvent: (self shotFrom: weapon at: 1).
	self
		stopFiringFrom: weapon
		at: 2.5
		in: build.
	build
		receiveConfirmedEvent: (CGGameplayEvent
				confirmed: #weaponFiringStarted
				source: weapon
				target: nil
				at: 3).
	build receiveConfirmedEvent: (self shotFrom: weapon at: 3).
	self
		stopFiringFrom: weapon
		at: 4
		in: build.
	build advanceConfirmedTimeTo: 6.499.
	self
		assertBonuses: 0.02
		from: weapon
		in: build.
	build advanceConfirmedTimeTo: 6.5.
	self
		assertBonuses: 0
		from: weapon
		in: build.
	build receiveConfirmedEvent: (self shotFrom: weapon at: 6.5).
	self
		assertBonuses: 0.01
		from: weapon
		in: build
]

{ #category : 'support' }
CGTGStabilizeTest >> weaponNamed: aLabel withTalent: talentLabel [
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
