"
Checks the contribution and consumption of Breadbasket and Precision Strike stacks.
"
Class {
	#name : 'CGTGConditionalHitTalentsTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGConditionalHitTalentsTest >> damageFor: aWeapon atDistance: distance in: aBuild [
	| context |
	context := (CGWeaponStatContext sourceItem: aWeapon recipient: #player)
			distanceMetres: distance;
			yourself.
	^ self
		stat: 'Weapon Damage'
		base: 100
		context: context
		in: aBuild
]

{ #category : 'support' }
CGTGConditionalHitTalentsTest >> headshotDamageFor: aWeapon headshot: answer in: aBuild [
	| context |
	context := (CGWeaponStatContext sourceItem: aWeapon recipient: #player)
			headshot: answer;
			yourself.
	^ self
		stat: 'Headshot Damage'
		base: 0
		context: context
		in: aBuild
]

{ #category : 'support' }
CGTGConditionalHitTalentsTest >> hitFrom: aWeapon distance: distance defeatsTarget: defeated at: aTime in: aBuild [
	^ self
		hitFrom: aWeapon
		facts: {#distanceMetres -> distance.
				#defeatedTarget -> defeated}
		at: aTime
		in: aBuild
]

{ #category : 'support' }
CGTGConditionalHitTalentsTest >> hitFrom: aWeapon facts: facts at: aTime in: aBuild [
	^ aBuild
		receiveConfirmedEvent: (CGWeaponHitEvent
				confirmedFrom: aWeapon
				target: #enemy
				at: aTime
				facts: facts)
]

{ #category : 'running' }
CGTGConditionalHitTalentsTest >> setUp [
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	#('Perfect Breadbasket' 'Perfect Precision Strike')
		do: [ :label | 
			| talent |
			talent := catalog named: label among: catalog talents.
			catalog
				define: CGWeapon
				named: 'Test ' , label
				configure: [ :item | 
					item
						type: (catalog named: 'Assault Rifle' among: catalog itemTypes);
						talentSlots: {CGTalentSlot fixed: talent} ] ].
	release := CGCatalogServer new publish: catalog
]

{ #category : 'support' }
CGTGConditionalHitTalentsTest >> stat: aLabel base: base context: aContext in: aBuild [
	| attribute |
	attribute := catalog named: aLabel among: catalog attributes.
	^ (aBuild
		calculateStat: (catalog statRuleFor: attribute)
		base: base
		context: aContext) value
]

{ #category : 'tests' }
CGTGConditionalHitTalentsTest >> testBreadbasketConsumesOnlyTheHeadshotWeaponsUnexpiredStacks [
	| standard perfect build |
	standard := self
			weaponNamed: 'ACR'
			withTalent: 'Breadbasket'
			damageRoll: 0.
	perfect := self
			weaponNamed: 'Test Perfect Breadbasket'
			withTalent: 'Perfect Breadbasket'
			damageRoll: 0.
	build := CGGearSet
			equippedItems: {standard.
					perfect}.
	1
		to: 4
		do: [ :time | 
			self
				hitFrom: standard
				facts: {#headshot -> false}
				at: time
				in: build.
			self
				hitFrom: perfect
				facts: {#headshot -> false}
				at: time
				in: build ].
	self
		assert: (self
				headshotDamageFor: standard
				headshot: true
				in: build)
		closeTo: 1.65.
	self
		assert: (self
				headshotDamageFor: perfect
				headshot: true
				in: build)
		closeTo: 1.40.
	self
		assert: (self
				headshotDamageFor: standard
				headshot: nil
				in: build)
		equals: 0.
	self
		assert: (self
				headshotDamageFor: standard
				headshot: false
				in: build)
		equals: 0.
	self
		hitFrom: perfect
		facts: {#headshot -> true}
		at: 5
		in: build.
	self
		assert: (self
				headshotDamageFor: perfect
				headshot: true
				in: build)
		equals: 0.
	build advanceConfirmedTimeTo: 11.
	self
		assert: (self
				headshotDamageFor: standard
				headshot: true
				in: build)
		closeTo: 1.10.
	self
		hitFrom: standard
		facts: {#headshot -> true}
		at: 11
		in: build.
	self
		assert: (self
				headshotDamageFor: standard
				headshot: true
				in: build)
		equals: 0
]

{ #category : 'tests' }
CGTGConditionalHitTalentsTest >> testPerfectPrecisionStrikeUsesItsOwnCapAndAmplifier [
	| weapon build rule |
	weapon := self
			weaponNamed: 'Test Perfect Precision Strike'
			withTalent: 'Perfect Precision Strike'
			damageRoll: 0.
	build := CGGearSet equippedItems: {weapon}.
	rule := weapon talents first gameplayRules first.
	3
		timesRepeat: [ self
				hitFrom: weapon
				distance: 21
				defeatsTarget: true
				at: 1
				in: build ].
	self assert: (build ruleStateFor: rule origin: weapon) stacks equals: 2.
	self
		hitFrom: weapon
		distance: 20
		defeatsTarget: false
		at: 2
		in: build.
	self
		assert: (self
				damageFor: weapon
				atDistance: 20
				in: build)
		closeTo: 135.
	build advanceConfirmedTimeTo: 7.
	self
		assert: (self
				damageFor: weapon
				atDistance: 20
				in: build)
		equals: 100
]

{ #category : 'tests' }
CGTGConditionalHitTalentsTest >> testPrecisionStrikeBanksOnlyDistantDefeatsAndPreservesNewStacksDuringItsWindow [
	| weapon build rule |
	weapon := self
			weaponNamed: 'ACR'
			withTalent: 'Precision Strike'
			damageRoll: 0.10.
	build := CGGearSet equippedItems: {weapon}.
	rule := weapon talents first gameplayRules first.
	self
		hitFrom: weapon
		distance: 20
		defeatsTarget: true
		at: 1
		in: build.
	self
		hitFrom: weapon
		distance: 30
		defeatsTarget: false
		at: 2
		in: build.
	self assert: (build ruleStateFor: rule origin: weapon) isNil.
	4
		timesRepeat: [ self
				hitFrom: weapon
				distance: 30
				defeatsTarget: true
				at: 3
				in: build ].
	self assert: (build ruleStateFor: rule origin: weapon) stacks equals: 3.
	self
		assert: (self
				damageFor: weapon
				atDistance: 20
				in: build)
		closeTo: 110.
	self
		hitFrom: weapon
		distance: 20
		defeatsTarget: false
		at: 5
		in: build.
	self assert: (build ruleStateFor: rule origin: weapon) stacks equals: 0.
	self
		assert: (self
				damageFor: weapon
				atDistance: 20
				in: build)
		closeTo: 132.
	self
		assert: (self
				damageFor: weapon
				atDistance: 20.01
				in: build)
		closeTo: 110.
	self
		hitFrom: weapon
		distance: 21
		defeatsTarget: true
		at: 6
		in: build.
	self
		hitFrom: weapon
		distance: 10
		defeatsTarget: false
		at: 7
		in: build.
	self assert: (build ruleStateFor: rule origin: weapon) stacks equals: 1.
	build advanceConfirmedTimeTo: 10.
	self
		assert: (self
				damageFor: weapon
				atDistance: 20
				in: build)
		closeTo: 110.
	self
		hitFrom: weapon
		distance: 20
		defeatsTarget: false
		at: 10
		in: build.
	self
		assert: (self
				damageFor: weapon
				atDistance: 20
				in: build)
		closeTo: 132
]

{ #category : 'support' }
CGTGConditionalHitTalentsTest >> weaponNamed: aLabel withTalent: talentLabel damageRoll: aRoll [
	| definition talent |
	definition := catalog named: aLabel among: catalog items.
	talent := catalog named: talentLabel among: catalog talents.
	^ release
		generateItem: definition
		atLevel: 40
		tier: CGItemTier highEnd
		using: (Random seed: 19)
		requests: {CGAttributeRollRequest
					slot: definition attributeLayout majorSlots first
					minimum: aRoll
					maximum: aRoll.
				CGTalentSelectionRequest slot: definition talentSlots first talent: talent}
]
