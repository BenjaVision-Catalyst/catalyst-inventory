"
Exercises named light machine gun talents, fixed mounts, and shot presentation.
"
Class {
	#name : 'CGTGNamedLightMachineGunsTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGNamedLightMachineGunsTest >> coverMoveFrom: aWeapon at: aTime [
	^ CGGameplayEvent
		confirmed: #coverToCoverCompleted
		source: aWeapon
		target: nil
		at: aTime
]

{ #category : 'support' }
CGTGNamedLightMachineGunsTest >> generate: aName [
	| definition |
	definition := self itemNamed: aName.
	^ release
		generateItem: definition
		atLevel: 40
		tier: CGItemTier highEnd
		using: (Random seed: 26)
		requests: {CGAttributeRollRequest
					slot: definition attributeLayout majorSlots first
					minimum: 0
					maximum: 0}
]

{ #category : 'support' }
CGTGNamedLightMachineGunsTest >> hitFrom: aWeapon defeated: isDefeat at: aTime [
	^ CGWeaponHitEvent
		confirmedFrom: aWeapon
		target: #enemy
		at: aTime
		facts: {#defeatedTarget -> isDefeat}
]

{ #category : 'support' }
CGTGNamedLightMachineGunsTest >> itemNamed: aName [
	| type |
	type := catalog named: 'Light Machine Gun' among: catalog itemTypes.
	^ catalog named: aName among: (catalog itemsOfType: type)
]

{ #category : 'running' }
CGTGNamedLightMachineGunsTest >> setUp [
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	release := CGCatalogServer new publish: catalog
]

{ #category : 'support' }
CGTGNamedLightMachineGunsTest >> shotFrom: aWeapon at: aTime [
	^ CGWeaponShotEvent
		confirmedFrom: aWeapon
		target: nil
		hit: false
		inCover: false
		at: aTime
]

{ #category : 'tests' }
CGTGNamedLightMachineGunsTest >> testBellringerEmitsAWeaponLocalCueOnAConfirmedShot [
	| bellringer other build shot effect |
	bellringer := self generate: 'Bellringer'.
	other := self generate: 'Big Show'.
	build := CGGearSet
			equippedItems: {bellringer.
					other}.
	self assert: bellringer talents isEmpty.
	self
		assert: (bellringer fixedAttributes
				detect: [ :each | each attribute label = 'Headshot Damage' ]) magnitude
		closeTo: 0.66.
	self
		assert: (build receiveConfirmedEvent: (self shotFrom: other at: 1)) isEmpty.
	shot := self shotFrom: bellringer at: 2.
	effect := (build receiveConfirmedEvent: shot) first.
	self assert: effect kind equals: #playWeaponCue.
	self assert: effect value equals: #bellringerHolidayMusic.
	self assert: effect target identicalTo: bellringer.
	self assert: effect origin identicalTo: bellringer.
	self assert: effect event identicalTo: shot.
	self assert: (build receiveConfirmedEvent: shot) isEmpty
]

{ #category : 'tests' }
CGTGNamedLightMachineGunsTest >> testBigShowUsesTheFullPerfectThunderStrikeProfile [
	| weapon build context effect |
	weapon := self generate: 'Big Show'.
	build := CGGearSet equippedItems: {weapon}.
	context := CGWeaponStatContext sourceItem: weapon recipient: #wearer.
	context targetStatuses: #(#shock).
	self
		assert: (build
				calculateStat: (catalog
						statRuleFor: (catalog named: 'Weapon Damage' among: catalog attributes))
				base: 100
				context: context) value
		closeTo: 135.
	1
		to: 3
		do: [ :time | 
			self
				assert: (build
						receiveConfirmedEvent: (self
								hitFrom: weapon
								defeated: true
								at: time)) isEmpty ].
	effect := (build
			receiveConfirmedEvent: (self
					hitFrom: weapon
					defeated: false
					at: 4)) first.
	self assert: effect kind equals: #applyStatus.
	self assert: effect value equals: #shock.
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						defeated: false
						at: 5)) isEmpty
]

{ #category : 'tests' }
CGTGNamedLightMachineGunsTest >> testNamedVariantsShareFactoryModDefinitionsAndRetainTheirBonuses [
	#(#('Dare' 'HK GR9' 'Critical Hit Chance' 0.05) #('Cricket' 'HK GR9' 'Critical Hit Chance' 0.05) #('Quiet Roar' 'Stoner LAMG' 'Stability' 0.30))
		do: [ :profile | 
			| weapon socket chassis fitting base other baseContext |
			weapon := self generate: profile first.
			socket := weapon sockets first.
			chassis := self itemNamed: profile second.
			fitting := weapon factoryFittingAt: socket.
			self assert: socket isLocked.
			self assert: socket fixedMod identicalTo: chassis sockets first fixedMod.
			self assert: fitting attributeValues first magnitude closeTo: profile fourth.
			base := CGGearSet equippedItems: {weapon}.
			self
				assert: (self
						valueOf: profile third
						base: 0
						from: weapon
						in: base)
				closeTo: profile fourth.
			other := self generate: 'Bellringer'.
			baseContext := CGGearSet
					equippedItems: {weapon.
							other}.
			self
				assert: (self
						valueOf: profile third
						base: 0
						from: other
						in: baseContext)
				closeTo: 0 ]
]

{ #category : 'tests' }
CGTGNamedLightMachineGunsTest >> testSwiftUsesConfirmedCoverMovesAndKeepsItsOriginalWindow [
	| stinger another build |
	stinger := self generate: 'The Stinger'.
	another := self generate: 'Bellringer'.
	build := CGGearSet
			equippedItems: {stinger.
					another}.
	build receiveConfirmedEvent: (self coverMoveFrom: another at: 2).
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				from: stinger
				in: build)
		closeTo: 100.
	build receiveConfirmedEvent: (self coverMoveFrom: stinger at: 3).
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				from: stinger
				in: build)
		closeTo: 120.
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				from: another
				in: build)
		closeTo: 100.
	build receiveConfirmedEvent: (self coverMoveFrom: stinger at: 22).
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				from: stinger
				in: build)
		closeTo: 120.
	build advanceConfirmedTimeTo: 23.
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				from: stinger
				in: build)
		closeTo: 100.
	build receiveConfirmedEvent: (self coverMoveFrom: stinger at: 23).
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				from: stinger
				in: build)
		closeTo: 120
]

{ #category : 'support' }
CGTGNamedLightMachineGunsTest >> valueOf: aLabel base: aBase from: aWeapon in: aBuild [
	| attribute |
	attribute := catalog named: aLabel among: catalog attributes.
	^ (aBuild
		calculateStat: (catalog statRuleFor: attribute)
		base: aBase
		context: (CGStatContext sourceItem: aWeapon recipient: #wearer)) value
]
