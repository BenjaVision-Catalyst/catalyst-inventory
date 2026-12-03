"
Checks Finisher timing and Back and Forth exclusive source selection.
"
Class {
	#name : 'CGTGWeaponSwapTalentsTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGWeaponSwapTalentsTest >> defeatWith: aWeapon at: aTime in: aBuild [
	^ aBuild
		receiveConfirmedEvent: (CGWeaponHitEvent
				confirmedFrom: aWeapon
				target: #enemy
				at: aTime
				facts: {#defeatedTarget -> true})
]

{ #category : 'running' }
CGTGWeaponSwapTalentsTest >> setUp [
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	#('Perfect Finisher' 'Perfect Back and Forth')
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
CGTGWeaponSwapTalentsTest >> stat: aLabel for: aWeapon base: aBase in: aBuild [
	| attribute context |
	attribute := catalog named: aLabel among: catalog attributes.
	context := CGStatContext sourceItem: aWeapon recipient: #player.
	^ (aBuild
		calculateStat: (catalog statRuleFor: attribute)
		base: aBase
		context: context) value
]

{ #category : 'support' }
CGTGWeaponSwapTalentsTest >> swapFrom: outgoing to: incoming at: aTime in: aBuild [
	^ aBuild
		receiveConfirmedEvent: (CGWeaponSwapEvent
				confirmedFrom: outgoing
				to: incoming
				at: aTime)
]

{ #category : 'tests' }
CGTGWeaponSwapTalentsTest >> testBackAndForthChoosesOneBuildWindowAcrossBothVariants [
	| standard perfect other build swap |
	standard := self weaponNamed: 'ACR' talent: 'Back and Forth'.
	perfect := self
			weaponNamed: 'Test Perfect Back and Forth'
			talent: 'Perfect Back and Forth'.
	other := self weaponNamed: 'ACR' talent: 'Optimist'.
	build := CGGearSet
			equippedItems: {standard.
					perfect.
					other}.
	self
		swapFrom: other
		to: standard
		at: 1
		in: build.
	self
		assert: (self
				stat: 'Weapon Damage'
				for: standard
				base: 100
				in: build)
		closeTo: 109.
	self
		assert: (self
				stat: 'Rate of Fire'
				for: other
				base: 100
				in: build)
		closeTo: 110.
	self
		should: [ self
				swapFrom: standard
				to: perfect
				at: 2
				in: build ]
		raise: Error.
	self assert: build confirmedServerTime equals: 1.
	self assert: build gameplayOutcomes size equals: 1.
	swap := CGWeaponSwapEvent
			confirmedFrom: standard
			to: perfect
			applyingTalentFrom: standard
			at: 2.
	build receiveConfirmedEvent: swap.
	self
		assert: (self
				stat: 'Weapon Damage'
				for: perfect
				base: 100
				in: build)
		closeTo: 104.5.
	self
		assert: (self
				stat: 'Rate of Fire'
				for: perfect
				base: 100
				in: build)
		closeTo: 105.
	build
		receiveConfirmedEvent: (CGWeaponSwapEvent
				confirmedFrom: standard
				to: perfect
				applyingTalentFrom: perfect
				at: 3).
	self
		assert: (self
				stat: 'Weapon Damage'
				for: perfect
				base: 100
				in: build)
		closeTo: 112.
	self
		assert: (self
				stat: 'Rate of Fire'
				for: perfect
				base: 100
				in: build)
		closeTo: 113.
	build
		equippedItems: {standard.
				other}
		confirmedAt: 4.
	self
		swapFrom: other
		to: standard
		at: 5
		in: build.
	build
		equippedItems: {standard.
				perfect.
				other}
		confirmedAt: 6.
	self
		assert: (self
				stat: 'Weapon Damage'
				for: perfect
				base: 100
				in: build)
		closeTo: 109.
	build advanceConfirmedTimeTo: 15.
	self
		assert: (self
				stat: 'Weapon Damage'
				for: perfect
				base: 100
				in: build)
		equals: 100
]

{ #category : 'tests' }
CGTGWeaponSwapTalentsTest >> testFinisherConsumesOnlyARecentDefeatAndKeepsTheOriginalExpiry [
	| weapon next outside build |
	weapon := self weaponNamed: 'M1911' talent: 'Finisher'.
	next := self weaponNamed: 'ACR' talent: 'Optimist'.
	outside := self weaponNamed: 'ACR' talent: 'Optimist'.
	build := CGGearSet
			equippedItems: {weapon.
					next}.
	self
		defeatWith: next
		at: 1
		in: build.
	self
		swapFrom: weapon
		to: next
		at: 2
		in: build.
	self
		assert: (self
				stat: 'Critical Hit Chance'
				for: next
				base: 0
				in: build)
		equals: 0.
	self
		defeatWith: weapon
		at: 3
		in: build.
	self
		swapFrom: weapon
		to: next
		at: 13
		in: build.
	self
		assert: (self
				stat: 'Critical Hit Chance'
				for: next
				base: 0
				in: build)
		equals: 0.
	self
		defeatWith: weapon
		at: 14
		in: build.
	self
		swapFrom: next
		to: weapon
		at: 15
		in: build.
	self
		assert: (self
				stat: 'Critical Hit Chance'
				for: next
				base: 0
				in: build)
		equals: 0.
	self
		swapFrom: weapon
		to: next
		at: 16
		in: build.
	self
		assert: (self
				stat: 'Critical Hit Chance'
				for: next
				base: 0
				in: build)
		closeTo: 0.30.
	self
		assert: (self
				stat: 'Critical Hit Damage'
				for: next
				base: 0
				in: build)
		closeTo: 0.30.
	self
		assert: (self
				stat: 'Critical Hit Chance'
				for: outside
				base: 0
				in: build)
		equals: 0.
	self
		defeatWith: weapon
		at: 24
		in: build.
	self
		swapFrom: weapon
		to: next
		at: 25
		in: build.
	build advanceConfirmedTimeTo: 31.
	self
		assert: (self
				stat: 'Critical Hit Chance'
				for: next
				base: 0
				in: build)
		equals: 0.
	self
		swapFrom: weapon
		to: next
		at: 32
		in: build.
	self
		assert: (self
				stat: 'Critical Hit Chance'
				for: next
				base: 0
				in: build)
		equals: 0
]

{ #category : 'tests' }
CGTGWeaponSwapTalentsTest >> testPerfectFinisherHasItsOwnCriticalBonuses [
	| weapon next build |
	weapon := self weaponNamed: 'Test Perfect Finisher' talent: 'Perfect Finisher'.
	next := self weaponNamed: 'ACR' talent: 'Optimist'.
	build := CGGearSet
			equippedItems: {weapon.
					next}.
	self
		defeatWith: weapon
		at: 1
		in: build.
	self
		swapFrom: weapon
		to: next
		at: 2
		in: build.
	self
		assert: (self
				stat: 'Critical Hit Chance'
				for: next
				base: 0
				in: build)
		closeTo: 0.35.
	self
		assert: (self
				stat: 'Critical Hit Damage'
				for: next
				base: 0
				in: build)
		closeTo: 0.40
]

{ #category : 'support' }
CGTGWeaponSwapTalentsTest >> weaponNamed: aLabel talent: talentLabel [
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
					minimum: 0
					maximum: 0.
				CGTalentSelectionRequest slot: definition talentSlots first talent: talent}
]
