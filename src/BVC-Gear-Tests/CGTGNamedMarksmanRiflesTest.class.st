"
Checks named Marksman Rifle generation, scope compatibility, and authored talents.
"
Class {
	#name : 'CGTGNamedMarksmanRiflesTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGNamedMarksmanRiflesTest >> definitionNamed: aName [
	| type |
	type := catalog named: 'Marksman Rifle' among: catalog itemTypes.
	^ catalog named: aName among: (catalog itemsOfType: type)
]

{ #category : 'support' }
CGTGNamedMarksmanRiflesTest >> generate: aName requests: requests [
	^ release
		generateItem: (self definitionNamed: aName)
		atLevel: 40
		tier: CGItemTier highEnd
		using: (Random seed: 17)
		requests: requests
]

{ #category : 'running' }
CGTGNamedMarksmanRiflesTest >> setUp [
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	release := CGCatalogServer new publish: catalog
]

{ #category : 'support' }
CGTGNamedMarksmanRiflesTest >> shotFrom: aWeapon facts: someFacts hit: hit at: aTime [
	^ CGWeaponShotEvent
		confirmedFrom: aWeapon
		target: (hit ifTrue: [ #enemy ])
		hit: hit
		inCover: false
		at: aTime
		facts: someFacts
]

{ #category : 'tests' }
CGTGNamedMarksmanRiflesTest >> testOhCarolEmitsItsCueOnlyOnItsOwnShotConfirmedAtNight [
	| weapon other build shot effect |
	weapon := self generate: 'Oh Carol' requests: #().
	other := self generate: 'The White Death' requests: #().
	build := CGGearSet
			equippedItems: {weapon.
					other}.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: other
						facts: {#atNight -> true}
						hit: false
						at: 1)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						facts: #()
						hit: false
						at: 2)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						facts: {#atNight -> false}
						hit: false
						at: 3)) isEmpty.
	shot := self
			shotFrom: weapon
			facts: {#atNight -> true}
			hit: false
			at: 4.
	effect := (build receiveConfirmedEvent: shot) first.
	self assert: effect kind equals: #playWeaponCue.
	self assert: effect value equals: #ohCarolTwinklingLights.
	self assert: effect origin identicalTo: weapon.
	self assert: effect event identicalTo: shot
]

{ #category : 'tests' }
CGTGNamedMarksmanRiflesTest >> testPinprickFitsAnEightPowerScopeAndUsesItsConfirmedMagnification [
	| weapon socket scope alternate short fitted attribute power build effects |
	weapon := self generate: 'Pinprick' requests: #().
	socket := weapon sockets first.
	scope := catalog named: 'CQBSS Scope (8x)' among: catalog modifications.
	alternate := catalog named: 'VX1 Scope  (12x)' among: catalog modifications.
	short := catalog named: 'Acog Scope (4x)' among: catalog modifications.
	self assert: (socket acceptsMod: scope).
	self assert: (socket acceptsMod: alternate).
	self deny: (socket acceptsMod: short).
	fitted := weapon fit: scope in: socket.
	attribute := catalog named: 'Scope Magnification' among: catalog attributes.
	power := (fitted attributeValues
			detect: [ :value | value attribute == attribute ]) magnitude.
	self assert: power equals: 8.
	build := CGGearSet equippedItems: {weapon}.
	self assert: (build activeFittingAt: socket in: weapon) identicalTo: fitted.
	build
		receiveConfirmedEvent: (CGGameplayEvent
				confirmed: #weaponStartedOutOfCombat
				source: weapon
				target: nil
				at: 1).
	2
		to: 3
		do: [ :time | 
			effects := build
					receiveConfirmedEvent: (self
							shotFrom: weapon
							facts: {#scopeMagnification -> power.
									#targetIsEnemy -> true}
							hit: true
							at: time).
			self assert: effects first kind equals: #useHeadshotDamage ].
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						facts: {#scopeMagnification -> power.
								#targetIsEnemy -> true}
						hit: true
						at: 4)) isEmpty
]

{ #category : 'tests' }
CGTGNamedMarksmanRiflesTest >> testScalpelUsesTheThreeStackVersionOfFuturePerfection [
	| weapon build rule context |
	weapon := self generate: 'Scalpel' requests: #().
	build := CGGearSet equippedItems: {weapon}.
	self assert: weapon talents first label equals: 'Future Perfection (Scalpel)'.
	rule := catalog
			statRuleFor: (catalog named: 'Gadget Tier' among: catalog attributes).
	context := CGStatContext sourceItem: nil recipient: #wearer.
	1
		to: 4
		do: [ :time | 
			| tier |
			tier := (build
					calculateStat: rule
					base: 0
					context: context) value.
			build
				receiveConfirmedEvent: (CGWeaponHitEvent
						confirmedFrom: weapon
						target: #enemy
						at: time
						facts: {#defeatedTarget -> true.
								#gadgetTierBeforeDefeat -> tier}) ].
	self
		assert: (build
				calculateStat: rule
				base: 0
				context: context) value
		equals: 3.
	build advanceConfirmedTimeTo: 20.
	self
		assert: (build
				calculateStat: rule
				base: 0
				context: context) value
		equals: 2
]

{ #category : 'tests' }
CGTGNamedMarksmanRiflesTest >> testTheTwoNamedHeadshotPresetsKeepTheirDistinctTalentLayouts [
	| definition standard request whiteDeath carol attribute |
	definition := self definitionNamed: 'The White Death'.
	standard := catalog named: 'Ranger' among: catalog talents.
	request := CGTalentSelectionRequest
			slot: definition talentSlots first
			talent: standard.
	whiteDeath := self generate: 'The White Death' requests: {request}.
	carol := self generate: 'Oh Carol' requests: #().
	attribute := catalog named: 'Headshot Damage' among: catalog attributes.
	{whiteDeath.
		carol}
		do: [ :weapon | 
			| roll |
			roll := weapon majorAttributeRolls
					detect: [ :each | each value attribute == attribute ].
			self assert: roll value magnitude equals: 1.37.
			self assert: roll slot presetValue identicalTo: roll value.
			self assert: (roll slot hardMaximumFor: attribute) equals: 1.37.
			self
				should: [ self
						generate: weapon item label
						requests: {CGAttributeRollRequest
									slot: roll slot
									minimum: 0
									maximum: 1.11} ]
				raise: Error ].
	self
		assert: (definition talentSlots first talentPool members collect: #label) asArray
		equals: #('Ranger' 'Preservation' 'In Sync').
	self assert: whiteDeath talents first identicalTo: standard.
	self assert: carol talents isEmpty
]
