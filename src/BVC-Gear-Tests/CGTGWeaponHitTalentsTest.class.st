"
Verifies the Fast Hands stacks and Soft Spot windows from confirmed weapon actions.
"
Class {
	#name : 'CGTGWeaponHitTalentsTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGWeaponHitTalentsTest >> destroyWeakpointWith: aWeapon at: aTime in: aBuild [
	^ aBuild
		receiveConfirmedEvent: (CGGameplayEvent
				confirmed: #weaponWeakpointDestroyed
				source: aWeapon
				target: #weakpoint
				at: aTime)
]

{ #category : 'support' }
CGTGWeaponHitTalentsTest >> hitFrom: aWeapon critical: critical at: aTime [
	^ CGWeaponHitEvent
		confirmedFrom: aWeapon
		target: #enemy
		at: aTime
		facts: {#critical -> critical}
]

{ #category : 'running' }
CGTGWeaponHitTalentsTest >> setUp [
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	#('Perfect Fast Hands' 'Perfect Soft Spot')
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
CGTGWeaponHitTalentsTest >> stat: aLabel for: aWeapon base: aBase in: aBuild [
	| attribute context |
	attribute := catalog named: aLabel among: catalog attributes.
	context := CGStatContext sourceItem: aWeapon recipient: #player.
	^ (aBuild
		calculateStat: (catalog statRuleFor: attribute)
		base: aBase
		context: context) value
]

{ #category : 'tests' }
CGTGWeaponHitTalentsTest >> testFastHandsCountsUniqueCriticalHitsAndCapsBothProfiles [
	| standard perfect build hit |
	standard := self
			weaponNamed: 'AK-M'
			withTalent: 'Fast Hands'
			damageRoll: 0.
	perfect := self
			weaponNamed: 'Test Perfect Fast Hands'
			withTalent: 'Perfect Fast Hands'
			damageRoll: 0.
	build := CGGearSet
			equippedItems: {standard.
					perfect}.
	build
		receiveConfirmedEvent: (self
				hitFrom: standard
				critical: false
				at: 1).
	hit := self
			hitFrom: standard
			critical: true
			at: 2.
	build receiveConfirmedEvent: hit.
	build receiveConfirmedEvent: hit.
	self
		assert: (self
				stat: 'Reload Speed'
				for: standard
				base: 0
				in: build)
		closeTo: 0.03.
	self
		assert: (self
				stat: 'Reload Speed'
				for: perfect
				base: 0
				in: build)
		equals: 0.
	42
		timesRepeat: [ build
				receiveConfirmedEvent: (self
						hitFrom: standard
						critical: true
						at: 3).
			build
				receiveConfirmedEvent: (self
						hitFrom: perfect
						critical: true
						at: 3) ].
	self
		assert: (self
				stat: 'Reload Speed'
				for: standard
				base: 0
				in: build)
		closeTo: 1.2.
	self
		assert: (self
				stat: 'Reload Speed'
				for: perfect
				base: 0
				in: build)
		equals: 2.
	build
		receiveConfirmedEvent: (CGWeaponReloadEvent
				confirmedFrom: perfect
				roundsBeforeReload: 0
				at: 4).
	self
		assert: (self
				stat: 'Reload Speed'
				for: perfect
				base: 0
				in: build)
		equals: 2.
	self
		assert: (self
				stat: 'Reload Speed'
				for: standard
				base: 0
				in: (CGGearSet equippedItems: {standard}))
		equals: 0
]

{ #category : 'tests' }
CGTGWeaponHitTalentsTest >> testSoftSpotUsesTheWeaponThatDestroyedTheWeakpointAndKeepsItsExpiry [
	| standard perfect build |
	standard := self
			weaponNamed: 'ACR'
			withTalent: 'Soft Spot'
			damageRoll: 0.10.
	perfect := self
			weaponNamed: 'Test Perfect Soft Spot'
			withTalent: 'Perfect Soft Spot'
			damageRoll: 0.
	build := CGGearSet
			equippedItems: {standard.
					perfect}.
	build
		receiveConfirmedEvent: (self
				hitFrom: standard
				critical: true
				at: 1).
	self
		assert: (self
				stat: 'Weapon Damage'
				for: standard
				base: 100
				in: build)
		closeTo: 110.
	self
		destroyWeakpointWith: standard
		at: 2
		in: build.
	self
		assert: (self
				stat: 'Weapon Damage'
				for: standard
				base: 100
				in: build)
		closeTo: 129.
	self
		assert: (self
				stat: 'Weapon Damage'
				for: perfect
				base: 100
				in: build)
		equals: 100.
	self
		destroyWeakpointWith: standard
		at: 4
		in: build.
	self
		destroyWeakpointWith: perfect
		at: 5
		in: build.
	build advanceConfirmedTimeTo: 17.
	self
		assert: (self
				stat: 'Weapon Damage'
				for: standard
				base: 100
				in: build)
		closeTo: 110.
	self
		assert: (self
				stat: 'Weapon Damage'
				for: perfect
				base: 100
				in: build)
		closeTo: 124.
	build advanceConfirmedTimeTo: 20.
	self
		assert: (self
				stat: 'Weapon Damage'
				for: perfect
				base: 100
				in: build)
		equals: 100
]

{ #category : 'support' }
CGTGWeaponHitTalentsTest >> weaponNamed: aLabel withTalent: talentLabel damageRoll: aRoll [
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
