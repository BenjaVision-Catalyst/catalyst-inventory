"
Checks Frenzy magazine facts, scaling, timing and carried weapon scope.
"
Class {
	#name : 'CGTGFrenzyTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGFrenzyTest >> reload: aWeapon capacity: capacity from: rounds at: aTime in: aBuild [
	^ aBuild
		receiveConfirmedEvent: (CGWeaponReloadEvent
				confirmedFrom: aWeapon
				magazineCapacity: capacity
				roundsBeforeReload: rounds
				at: aTime)
]

{ #category : 'running' }
CGTGFrenzyTest >> setUp [
	| talent |
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	talent := catalog named: 'Perfect Frenzy' among: catalog talents.
	catalog
		define: CGWeapon
		named: 'Test Perfect Frenzy Weapon'
		configure: [ :item | 
			item
				type: (catalog named: 'Light Machine Gun' among: catalog itemTypes);
				talentSlots: {CGTalentSlot fixed: talent} ].
	release := CGCatalogServer new publish: catalog
]

{ #category : 'support' }
CGTGFrenzyTest >> stat: aLabel for: aWeapon in: aBuild [
	| attribute context |
	attribute := catalog named: aLabel among: catalog attributes.
	context := CGStatContext sourceItem: aWeapon recipient: #player.
	^ (aBuild
		calculateStat: (catalog statRuleFor: attribute)
		base: 100
		context: context) value
]

{ #category : 'tests' }
CGTGFrenzyTest >> testLessThanOneStepKeepsTheOriginalWindow [
	| weapon build |
	weapon := self
			weaponNamed: 'Stoner LAMG'
			talent: 'Frenzy'
			damageRoll: 0.
	build := CGGearSet equippedItems: {weapon}.
	self
		reload: weapon
		capacity: 9
		from: 0
		at: 1
		in: build.
	self
		reload: weapon
		capacity: 19
		from: 0
		at: 2
		in: build.
	self
		assert: (self
				stat: 'Weapon Damage'
				for: weapon
				in: build)
		equals: 100.
	self
		reload: weapon
		capacity: 19
		from: 0
		at: 10
		in: build.
	self
		assert: (self
				stat: 'Weapon Damage'
				for: weapon
				in: build)
		closeTo: 103
]

{ #category : 'tests' }
CGTGFrenzyTest >> testPerfectKeepsItsOriginalBonusAndExpiryUntilTheNextWindow [
	| weapon build separateBuild |
	weapon := self
			weaponNamed: 'Test Perfect Frenzy Weapon'
			talent: 'Perfect Frenzy'
			damageRoll: 0.
	build := CGGearSet equippedItems: {weapon}.
	separateBuild := CGGearSet equippedItems: {weapon}.
	self
		reload: weapon
		capacity: 31
		from: 0
		at: 1
		in: build.
	self
		reload: weapon
		capacity: 56
		from: 0
		at: 2
		in: build.
	build advanceConfirmedTimeTo: 9.99.
	self
		assert: (self
				stat: 'Weapon Damage'
				for: weapon
				in: build)
		closeTo: 109.
	self
		assert: (self
				stat: 'Rate of Fire'
				for: weapon
				in: build)
		closeTo: 109.
	self
		assert: (self
				stat: 'Weapon Damage'
				for: weapon
				in: separateBuild)
		equals: 100.
	build advanceConfirmedTimeTo: 10.
	self
		assert: (self
				stat: 'Weapon Damage'
				for: weapon
				in: build)
		equals: 100.
	self
		assert: (self
				stat: 'Rate of Fire'
				for: weapon
				in: build)
		equals: 100.
	self
		reload: weapon
		capacity: 56
		from: 0
		at: 10
		in: build.
	self
		assert: (self
				stat: 'Weapon Damage'
				for: weapon
				in: build)
		closeTo: 121.
	self
		assert: (self
				stat: 'Rate of Fire'
				for: weapon
				in: build)
		closeTo: 121
]

{ #category : 'tests' }
CGTGFrenzyTest >> testReloadCapacityIsValidatedAndFactsAreFixedAtCreation [
	| weapon legacy complete |
	weapon := self
			weaponNamed: 'Stoner LAMG'
			talent: 'Frenzy'
			damageRoll: 0.
	legacy := CGWeaponReloadEvent
			confirmedFrom: weapon
			roundsBeforeReload: 1
			at: 1.
	self assert: (legacy factAt: #roundsBeforeReload) equals: 1.
	self assert: (legacy factAt: #magazineCapacity) isNil.
	self
		should: [ legacy initializeRoundsBeforeReload: 1 magazineCapacity: 12 ]
		raise: Error.
	complete := CGWeaponReloadEvent
			confirmedFrom: weapon
			magazineCapacity: 12
			roundsBeforeReload: 1
			at: 1.
	self assert: (complete factAt: #magazineCapacity) equals: 12.
	{nil.
		0.
		1.5.
		10}
		do: [ :invalid | 
			self
				should: [ CGWeaponReloadEvent
						confirmedFrom: weapon
						magazineCapacity: invalid
						roundsBeforeReload: 11
						at: 1 ]
				raise: Error ]
]

{ #category : 'tests' }
CGTGFrenzyTest >> testStandardUsesCompleteTenRoundStepsFromTheConfirmedCapacity [
	| weapon other build |
	weapon := self
			weaponNamed: 'Stoner LAMG'
			talent: 'Frenzy'
			damageRoll: 0.10.
	other := self
			weaponNamed: 'ACR'
			talent: 'Optimist'
			damageRoll: 0.
	build := CGGearSet
			equippedItems: {weapon.
					other}.
	self
		reload: weapon
		capacity: 39
		from: 1
		at: 1
		in: build.
	self
		reload: other
		capacity: 39
		from: 0
		at: 2
		in: build.
	build
		receiveConfirmedEvent: (CGWeaponReloadEvent
				confirmedFrom: weapon
				roundsBeforeReload: 0
				at: 3).
	self
		assert: (self
				stat: 'Weapon Damage'
				for: weapon
				in: build)
		closeTo: 110.
	self
		assert: (self
				stat: 'Rate of Fire'
				for: weapon
				in: build)
		equals: 100.
	self
		reload: weapon
		capacity: 39
		from: 0
		at: 4
		in: build.
	self
		assert: (self
				stat: 'Weapon Damage'
				for: weapon
				in: build)
		closeTo: 119.
	self
		assert: (self
				stat: 'Rate of Fire'
				for: weapon
				in: build)
		closeTo: 109.
	self
		assert: (self
				stat: 'Weapon Damage'
				for: other
				in: build)
		equals: 100.
	self
		assert: (self
				stat: 'Rate of Fire'
				for: other
				in: build)
		equals: 100
]

{ #category : 'support' }
CGTGFrenzyTest >> weaponNamed: aLabel talent: talentLabel damageRoll: aRoll [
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
