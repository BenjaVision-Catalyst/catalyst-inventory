"
Exercises Streamline with confirmed gadget lifecycle events and both combat modes.
"
Class {
	#name : 'CGTGStreamlineTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGStreamlineTest >> assertDamage: expected for: aWeapon mode: aMode in: aBuild [
	| attribute context result |
	attribute := catalog named: 'Weapon Damage' among: catalog attributes.
	context := CGStatContext sourceItem: aWeapon recipient: #player.
	aMode ifNotNil: [ context combatMode: aMode ].
	result := aBuild
			calculateStat: (catalog statRuleFor: attribute)
			base: 100
			context: context.
	self assert: result value closeTo: expected
]

{ #category : 'support' }
CGTGStreamlineTest >> confirm: aKind from: aGadget at: aTime in: aBuild [
	^ aBuild
		receiveConfirmedEvent: (CGGameplayEvent
				confirmed: aKind
				source: aGadget
				target: nil
				at: aTime)
]

{ #category : 'support' }
CGTGStreamlineTest >> gadget [
	^ self
		generate: (catalog named: 'Test Chem Launcher' among: catalog items)
		requests: #()
]

{ #category : 'support' }
CGTGStreamlineTest >> generate: aDefinition requests: someRequests [
	^ release
		generateItem: aDefinition
		atLevel: 40
		tier: CGItemTier highEnd
		using: (Random seed: 19)
		requests: someRequests
]

{ #category : 'running' }
CGTGStreamlineTest >> setUp [
	| talent |
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	catalog
		define: CGGadget
		named: 'Test Chem Launcher'
		configure: [ :item | 
			item
				type: (catalog named: 'Chem Launcher' among: catalog itemTypes);
				cooldownDuration: 3 ].
	talent := catalog named: 'Perfect Streamline' among: catalog talents.
	catalog
		define: CGWeapon
		named: 'Test Perfect Streamline Rifle'
		configure: [ :item | 
			item
				type: (catalog named: 'Rifle' among: catalog itemTypes);
				talentSlots: {CGTalentSlot fixed: talent} ].
	release := CGCatalogServer new publish: catalog
]

{ #category : 'support' }
CGTGStreamlineTest >> streamlineWeapon [
	^ self
		weaponNamed: 'ACR'
		withTalent: 'Streamline'
		damageRoll: 0
]

{ #category : 'tests' }
CGTGStreamlineTest >> testAnyDeploymentOrCooldownBlocksTheBonus [
	| weapon first second build |
	weapon := self streamlineWeapon.
	first := self gadget.
	second := self gadget.
	build := CGGearSet
			equippedItems: {weapon.
					first}
			confirmedAt: 0.
	build
		equippedItems: {weapon.
				first.
				second}
		confirmedAt: 1.
	self
		assertDamage: 100
		for: weapon
		mode: #pve
		in: build.
	self
		should: [ self
				confirm: #gadgetDeployed
				from: first
				at: 2
				in: build ]
		raise: Error.
	self deny: (build isGadgetDeployed: first).
	self assert: build confirmedServerTime equals: 1.
	build advanceConfirmedTimeTo: 3.
	self assert: (build isGadgetReady: first).
	self
		assertDamage: 100
		for: weapon
		mode: #pve
		in: build.
	self
		confirm: #gadgetDeployed
		from: first
		at: 3
		in: build.
	build advanceConfirmedTimeTo: 4.
	self assert: (build isGadgetReady: second).
	self assert: (build isGadgetDeployed: first).
	self
		assertDamage: 100
		for: weapon
		mode: #pve
		in: build.
	self
		confirm: #gadgetCooldownStarted
		from: first
		at: 4
		in: build.
	self assert: (build isGadgetDeployed: first).
	self
		confirm: #gadgetDeploymentEnded
		from: first
		at: 5
		in: build.
	self deny: (build isGadgetDeployed: first).
	self
		assertDamage: 100
		for: weapon
		mode: #pve
		in: build.
	build advanceConfirmedTimeTo: 7.
	self
		assertDamage: 142
		for: weapon
		mode: #pve
		in: build
]

{ #category : 'tests' }
CGTGStreamlineTest >> testDeploymentPersistsOnlyWhileThatCopyStaysEquipped [
	| weapon gadget build |
	weapon := self streamlineWeapon.
	gadget := self gadget.
	build := CGGearSet
			equippedItems: {weapon.
					gadget}
			confirmedAt: 0.
	self
		confirm: #gadgetDeployed
		from: gadget
		at: 3
		in: build.
	build
		equippedItems: {gadget.
				weapon}
		confirmedAt: 4.
	self assert: (build isGadgetDeployed: gadget).
	self
		assertDamage: 100
		for: weapon
		mode: #pvp
		in: build.
	build equippedItems: {weapon} confirmedAt: 5.
	self deny: (build isGadgetDeployed: gadget).
	self
		assertDamage: 132
		for: weapon
		mode: #pvp
		in: build.
	self
		confirm: #gadgetDeploymentEnded
		from: gadget
		at: 6
		in: build.
	build
		equippedItems: {weapon.
				gadget}
		confirmedAt: 7.
	self
		assertDamage: 100
		for: weapon
		mode: #pvp
		in: build.
	build advanceConfirmedTimeTo: 10.
	self
		assertDamage: 132
		for: weapon
		mode: #pvp
		in: build
]

{ #category : 'tests' }
CGTGStreamlineTest >> testProfilesAddToWeaponDamageForTheQueriedWeapon [
	| weapon perfect other build |
	weapon := self
			weaponNamed: 'ACR'
			withTalent: 'Streamline'
			damageRoll: 0.10.
	perfect := self
			weaponNamed: 'Test Perfect Streamline Rifle'
			withTalent: 'Perfect Streamline'
			damageRoll: 0.
	other := self
			weaponNamed: 'ACR'
			withTalent: 'Optimist'
			damageRoll: 0.
	build := CGGearSet
			equippedItems: {weapon.
					perfect.
					other}.
	self
		assertDamage: 152
		for: weapon
		mode: #pve
		in: build.
	self
		assertDamage: 142
		for: weapon
		mode: #pvp
		in: build.
	self
		assertDamage: 147
		for: perfect
		mode: #pve
		in: build.
	self
		assertDamage: 137
		for: perfect
		mode: #pvp
		in: build.
	self
		assertDamage: 110
		for: weapon
		mode: nil
		in: build.
	self
		assertDamage: 100
		for: other
		mode: #pve
		in: build.
	self
		should: [ (CGStatContext sourceItem: weapon recipient: #player) combatMode: #unknown ]
		raise: Error
]

{ #category : 'support' }
CGTGStreamlineTest >> weaponNamed: aLabel withTalent: aTalentLabel damageRoll: aRoll [
	| definition talent |
	definition := catalog named: aLabel among: catalog items.
	talent := catalog named: aTalentLabel among: catalog talents.
	^ self
		generate: definition
		requests: {CGAttributeRollRequest
					slot: definition attributeLayout majorSlots first
					minimum: aRoll
					maximum: aRoll.
				CGTalentSelectionRequest slot: definition talentSlots first talent: talent}
]
