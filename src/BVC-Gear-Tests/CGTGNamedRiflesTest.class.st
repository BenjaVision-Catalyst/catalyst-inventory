"
Verifies named Rifle generation and confirmed ally-hit effects.
"
Class {
	#name : 'CGTGNamedRiflesTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGNamedRiflesTest >> allyHit: ally from: weapon at: aTime [
	^ CGGameplayEvent
		confirmed: #weaponAllyHit
		source: weapon
		target: ally
		at: aTime
]

{ #category : 'support' }
CGTGNamedRiflesTest >> fixedStat: aLabel from: aWeapon [
	^ (aWeapon fixedAttributes detect: [ :v | v attribute label = aLabel ])
		magnitude
]

{ #category : 'support' }
CGTGNamedRiflesTest >> generate: aName [
	| definition |
	definition := catalog named: aName among: catalog items.
	^ release
		generateItem: definition
		atLevel: 40
		tier: CGItemTier highEnd
		using: (Random seed: 29)
		requests: {CGAttributeRollRequest
					slot: definition attributeLayout majorSlots first
					minimum: 0
					maximum: 0}
]

{ #category : 'support' }
CGTGNamedRiflesTest >> hazardProtectionFor: actor in: build with: effects [
	^ (build
		calculateStat: (self statRuleNamed: 'Hazard Protection')
		base: 0.2
		context: (CGStatContext sourceItem: nil recipient: actor)
		applyingTimedEffects: effects) value
]

{ #category : 'running' }
CGTGNamedRiflesTest >> setUp [
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	release := CGCatalogServer new publish: catalog
]

{ #category : 'support' }
CGTGNamedRiflesTest >> statRuleNamed: aLabel [
	^ catalog statRuleFor: (catalog named: aLabel among: catalog attributes)
]

{ #category : 'tests' }
CGTGNamedRiflesTest >> testBakersDozenAppliesPerfectLuckyShotToTheBaseMagazineOnce [
	| weapon build rule value shot |
	weapon := self generate: 'Baker''s Dozen'.
	build := CGGearSet equippedItems: {weapon}.
	rule := self statRuleNamed: 'Magazine Capacity'.
	value := self fixedStat: 'Magazine Capacity' from: weapon.
	self assert: value equals: 10.
	self
		assert: (build
				calculateStat: rule
				base: value
				context: (CGStatContext sourceItem: weapon recipient: #wearer)) value
		closeTo: 13.
	shot := CGWeaponShotEvent
			confirmedFrom: weapon
			target: nil
			hit: false
			inCover: true
			at: 1.
	self
		assert: (build receiveConfirmedEvent: shot) first kind
		equals: #restoreMagazineRounds
]

{ #category : 'tests' }
CGTGNamedRiflesTest >> testRefreshingGrantsOneProtectionBonusEvenWithDifferentCoolers [
	| one two firstBuild secondBuild first second defender |
	one := self generate: 'Cooler'.
	two := self generate: 'Cooler'.
	firstBuild := CGGearSet equippedItems: {one}.
	secondBuild := CGGearSet equippedItems: {two}.
	first := (firstBuild
			receiveConfirmedEvent: (self
					allyHit: #ally
					from: one
					at: 1)) first.
	second := (secondBuild
			receiveConfirmedEvent: (self
					allyHit: #ally
					from: two
					at: 2)) first.
	self assert: (second stacksAt: 2) equals: 1.
	defender := CGGearSet equippedItems: #().
	defender advanceConfirmedTimeTo: 2.
	self
		assert: (self
				hazardProtectionFor: #ally
				in: defender
				with: {second.
						first})
		closeTo: 0.7.
	defender advanceConfirmedTimeTo: 3.
	self
		assert: (self
				hazardProtectionFor: #ally
				in: defender
				with: {second.
						first})
		closeTo: 0.7.
	defender advanceConfirmedTimeTo: 4.
	self
		assert: (self
				hazardProtectionFor: #ally
				in: defender
				with: {second.
						first})
		closeTo: 0.2
]

{ #category : 'tests' }
CGTGNamedRiflesTest >> testRefreshingPreservesTheDecayScheduleAndCapsAtFiveStacks [
	| cooler ordinary build other earlier latest defender |
	cooler := self generate: 'Cooler'.
	ordinary := self generate: 'Whisper'.
	build := CGGearSet
			equippedItems: {cooler.
					ordinary}.
	self assert: (self fixedStat: 'Weapon Damage' from: cooler) equals: 0.
	self
		assert: (build
				receiveConfirmedEvent: (self
						allyHit: #alpha
						from: ordinary
						at: 0)) isEmpty.
	earlier := (build
			receiveConfirmedEvent: (self
					allyHit: #alpha
					from: cooler
					at: 1)) first.
	2
		to: 5
		do: [ :index | 
			latest := (build
					receiveConfirmedEvent: (self
							allyHit: #alpha
							from: cooler
							at: 1 + (index / 10))) first ].
	self
		assert: (build
				receiveConfirmedEvent: (self
						allyHit: #alpha
						from: cooler
						at: 1.9)) isEmpty.
	other := (build
			receiveConfirmedEvent: (self
					allyHit: #bravo
					from: cooler
					at: 2)) first.
	self assert: latest expiresAt equals: 11.
	self assert: (latest stacksAt: 2) equals: 5.
	self assert: (latest stacksAt: 3) equals: 4.
	self assert: (other stacksAt: 3) equals: 1.
	self assert: (other stacksAt: 4) equals: 0.
	defender := CGGearSet equippedItems: #().
	defender advanceConfirmedTimeTo: 2.
	self
		assert: (self
				hazardProtectionFor: #alpha
				in: defender
				with: {latest.
						earlier.
						other})
		closeTo: 0.7.
	self
		assert: (self
				hazardProtectionFor: #bravo
				in: defender
				with: {latest.
						earlier.
						other})
		closeTo: 0.7.
	defender advanceConfirmedTimeTo: 4.
	self
		assert: (self
				hazardProtectionFor: #bravo
				in: defender
				with: {latest.
						earlier.
						other})
		closeTo: 0.2.
	defender advanceConfirmedTimeTo: 11.
	self
		assert: (self
				hazardProtectionFor: #alpha
				in: defender
				with: {latest.
						earlier.
						other})
		closeTo: 0.2.
	latest := (build
			receiveConfirmedEvent: (self
					allyHit: #alpha
					from: cooler
					at: 11)) first.
	self assert: (latest stacksAt: 11) equals: 1.
	self assert: latest expiresAt equals: 13
]

{ #category : 'tests' }
CGTGNamedRiflesTest >> testWhisperUsesItsOwnTwentyPercentDamageProfile [
	| whisper build context rule |
	whisper := self generate: 'Whisper'.
	build := CGGearSet equippedItems: {whisper}.
	rule := self statRuleNamed: 'Weapon Damage'.
	context := CGWeaponStatContext sourceItem: whisper recipient: #wearer.
	self
		assert: whisper talents first
		identicalTo: (catalog named: 'Perfectly Behind You (Whisper)' among: catalog talents).
	self
		assert: (build
				calculateStat: rule
				base: 100
				context: context) value
		closeTo: 100.
	context targetingWearer: false.
	self
		assert: (build
				calculateStat: rule
				base: 100
				context: context) value
		closeTo: 120
]
