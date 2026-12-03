"
Checks weapon talent generation, scoped stat calculations, and confirmed shot effects.
"
Class {
	#name : 'CGThatGameWeaponTalentsTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGThatGameWeaponTalentsTest >> generate: aWeapon withTalent: aLabel [
	| talent |
	talent := catalog named: aLabel among: catalog talents.
	^ release
		generateItem: aWeapon
		atLevel: 40
		tier: CGItemTier highEnd
		using: (Random seed: 413)
		requests: {CGAttributeRollRequest
					slot: aWeapon attributeLayout majorSlots first
					minimum: 0
					maximum: 0.
				CGTalentSelectionRequest slot: aWeapon talentSlots first talent: talent}
]

{ #category : 'running' }
CGThatGameWeaponTalentsTest >> setUp [
	super setUp.
	catalog := CGThatGameCatalog buildCatalog.
	release := CGCatalogServer new publish: catalog
]

{ #category : 'tests' }
CGThatGameWeaponTalentsTest >> testGenerationUsesSharedPoolsAndOverrides [
	| acr m249 mp7 shotgun optimist perfect instance |
	acr := self weaponNamed: 'ACR'.
	m249 := self weaponNamed: 'M249 B'.
	mp7 := self weaponNamed: 'MP7'.
	shotgun := self weaponNamed: 'Tactical Super 90 SBS'.
	self
		assert: mp7 talentSlots first talentPool
		identicalTo: shotgun talentSlots first talentPool.
	self
		assert: (self weaponNamed: 'D50') talentSlots first talentPool
		identicalTo: m249 talentSlots first talentPool.
	self
		assert: (acr talentSlots first talentPool members collect: #label) asArray
		equals: #('Optimist' 'Pressure Point' 'Near Sighted').
	self
		assert: (m249 talentSlots first talentPool members collect: #label) asArray
		equals: #('Optimist').
	optimist := catalog named: 'Optimist' among: catalog talents.
	perfect := catalog named: 'Perfect Optimist' among: catalog talents.
	self assert: optimist relatedTalents first identicalTo: perfect.
	self assert: perfect relatedTalents first identicalTo: optimist.
	self should: [ self generate: acr withTalent: perfect label ] raise: Error.
	instance := self generate: acr withTalent: optimist label.
	self assert: instance talents first identicalTo: optimist
]

{ #category : 'tests' }
CGThatGameWeaponTalentsTest >> testLuckyShotReturnsARoundAfterAConfirmedMissFromCover [
	| rifle other build context event effects effect outcome |
	rifle := self generate: (self weaponNamed: 'ACR SS') withTalent: 'Lucky Shot'.
	other := self generate: (self weaponNamed: 'ACR') withTalent: 'Optimist'.
	build := CGGearSet
			equippedItems: {rifle.
					other}.
	context := CGStatContext sourceItem: rifle recipient: #player.
	self
		assert: (self
				valueOf: 'Magazine Capacity'
				base: 20
				in: build
				context: context)
		equals: 24.
	self
		assert: (build
				receiveConfirmedEvent: (CGWeaponShotEvent
						confirmedFrom: other
						target: nil
						hit: false
						inCover: true
						at: 1)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (CGWeaponShotEvent
						confirmedFrom: rifle
						target: nil
						hit: false
						inCover: false
						at: 2)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (CGWeaponShotEvent
						confirmedFrom: rifle
						target: #enemy
						hit: true
						inCover: true
						at: 3)) isEmpty.
	event := CGWeaponShotEvent
			confirmedFrom: rifle
			target: nil
			hit: false
			inCover: true
			at: 4.
	effects := build receiveConfirmedEvent: event.
	self assert: effects size equals: 1.
	effect := effects first.
	self assert: effect kind equals: #restoreMagazineRounds.
	self assert: effect target identicalTo: rifle.
	self assert: effect value equals: 1.
	self assert: effect event identicalTo: event.
	self assert: (build receiveConfirmedEvent: event) isEmpty.
	outcome := effect confirmedAt: 5.
	self assert: outcome kind equals: #magazineRoundsRestored.
	self assert: outcome cause identicalTo: effect.
	self assert: (build receiveConfirmedEvent: outcome) isEmpty
]

{ #category : 'tests' }
CGThatGameWeaponTalentsTest >> testOptimistCountsWholeTenthsMissing [
	| rifle build context |
	rifle := self generate: (self weaponNamed: 'ACR') withTalent: 'Optimist'.
	build := CGGearSet equippedItems: {rifle}.
	context := CGWeaponStatContext sourceItem: rifle recipient: #player.
	context magazineCapacity: 30 remaining: 28.
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context)
		equals: 100.
	context magazineCapacity: 30 remaining: 27.
	self
		assert: ((self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context) - 103.5) abs < 0.000001.
	context magazineCapacity: 30 remaining: 24.
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context)
		equals: 107.
	self should: [ context magazineCapacity: 30 remaining: 31 ] raise: Error
]

{ #category : 'tests' }
CGThatGameWeaponTalentsTest >> testPassiveHandlingModifiersStayWithTheirWeapon [
	| rifle lmg build context |
	rifle := self generate: (self weaponNamed: 'ACR') withTalent: 'Near Sighted'.
	lmg := self generate: (self weaponNamed: 'IWI NEGEV') withTalent: 'Unhinged'.
	build := CGGearSet
			equippedItems: {rifle.
					lmg}.
	context := CGStatContext sourceItem: rifle recipient: #player.
	self
		assert: ((self
				valueOf: 'Stability'
				base: 0.3
				in: build
				context: context) - 1.1) abs < 0.000001.
	self
		assert: (self
				valueOf: 'Optimal Range'
				base: 30
				in: build
				context: context)
		equals: 19.5.
	context := CGStatContext sourceItem: lmg recipient: #player.
	self
		assert: (self
				valueOf: 'Stability'
				base: 0.5
				in: build
				context: context)
		equals: 0.25.
	self
		assert: (self
				valueOf: 'Accuracy'
				base: 0.5
				in: build
				context: context)
		equals: 0.25.
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context)
		equals: 118
]

{ #category : 'tests' }
CGThatGameWeaponTalentsTest >> testPerfectVariantsUseTheirOwnValues [
	| rifleType ranger optimist rangerItem optimistItem build context |
	catalog := CGThatGameCatalog buildCatalog.
	rifleType := catalog named: 'Rifle' among: catalog itemTypes.
	ranger := catalog
			define: CGWeapon
			named: 'Test Perfect Ranger Rifle'
			configure: [ :weapon | 
				weapon
					type: rifleType;
					talentSlots: {CGTalentSlot fixed: (catalog named: 'Perfect Ranger' among: catalog talents)} ].
	optimist := catalog
			define: CGWeapon
			named: 'Test Perfect Optimist Rifle'
			configure: [ :weapon | 
				weapon
					type: rifleType;
					talentSlots: {CGTalentSlot fixed: (catalog named: 'Perfect Optimist' among: catalog talents)} ].
	release := CGCatalogServer new publish: catalog.
	rangerItem := self generate: ranger withTalent: 'Perfect Ranger'.
	optimistItem := self generate: optimist withTalent: 'Perfect Optimist'.
	build := CGGearSet
			equippedItems: {rangerItem.
					optimistItem}.
	context := CGWeaponStatContext sourceItem: rangerItem recipient: #player.
	context distanceMetres: 3.
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context)
		equals: 102.
	context := CGWeaponStatContext sourceItem: optimistItem recipient: #player.
	context magazineCapacity: 30 remaining: 27.
	self
		assert: ((self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context) - 104.5) abs < 0.000001
]

{ #category : 'tests' }
CGThatGameWeaponTalentsTest >> testRangerAmplifiesOnlyCompleteIntervalsForItsWeapon [
	| rifle other build context |
	rifle := self generate: (self weaponNamed: 'Classic M1A') withTalent: 'Ranger'.
	other := self generate: (self weaponNamed: 'ACR') withTalent: 'Optimist'.
	build := CGGearSet
			equippedItems: {rifle.
					other}.
	context := CGWeaponStatContext sourceItem: rifle recipient: #player.
	context distanceMetres: 3.99.
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context)
		equals: 100.
	context distanceMetres: 4.
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context)
		equals: 102.
	context distanceMetres: 12.
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context)
		equals: 106.
	context := CGWeaponStatContext sourceItem: other recipient: #player.
	context distanceMetres: 12.
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context)
		equals: 100
]

{ #category : 'tests' }
CGThatGameWeaponTalentsTest >> testTargetTalentsRequireTheRelevantFact [
	| behind pressure build context |
	behind := self generate: (self weaponNamed: 'ACR SS') withTalent: 'Behind You'.
	pressure := self
			generate: (self weaponNamed: 'ACR')
			withTalent: 'Pressure Point'.
	build := CGGearSet
			equippedItems: {behind.
					pressure}.
	context := CGWeaponStatContext sourceItem: behind recipient: #player.
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context)
		equals: 100.
	context targetingWearer: true.
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context)
		equals: 100.
	context targetingWearer: false.
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context)
		equals: 120.
	context := CGWeaponStatContext sourceItem: pressure recipient: #player.
	context statusAffected: false.
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context)
		equals: 100.
	context statusAffected: true.
	self
		assert: ((self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context) - 115) abs < 0.000001
]

{ #category : 'support' }
CGThatGameWeaponTalentsTest >> valueOf: aStat base: aBase in: aBuild context: aContext [
	| attribute |
	attribute := catalog named: aStat among: catalog attributes.
	^ (aBuild
		calculateStat: (catalog statRuleFor: attribute)
		base: aBase
		context: aContext) value
]

{ #category : 'support' }
CGThatGameWeaponTalentsTest >> weaponNamed: aName [
	^ catalog named: aName among: catalog items
]
