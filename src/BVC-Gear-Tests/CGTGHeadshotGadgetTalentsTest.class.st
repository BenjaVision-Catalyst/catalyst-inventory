"
Verifies the gadget stat scope and headshot windows of Spike and Reformation.
"
Class {
	#name : 'CGTGHeadshotGadgetTalentsTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release',
		'gadget',
		'otherGadget'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGHeadshotGadgetTalentsTest >> acrWithTalent: aLabel [
	| definition talent |
	definition := catalog named: 'ACR' among: catalog items.
	talent := catalog named: aLabel among: catalog talents.
	^ self
		generate: definition
		requests: {CGTalentSelectionRequest slot: definition talentSlots first talent: talent}
]

{ #category : 'support' }
CGTGHeadshotGadgetTalentsTest >> defineTestGadget [
	^ catalog
		define: CGGadget
		named: 'Test Chem Launcher'
		configure: [ :item | 
			item
				type: (catalog named: 'Chem Launcher' among: catalog itemTypes);
				cooldownDuration: 10 ]
]

{ #category : 'support' }
CGTGHeadshotGadgetTalentsTest >> generate: aDefinition requests: someRequests [
	^ release
		generateItem: aDefinition
		atLevel: 40
		tier: CGItemTier highEnd
		using: (Random seed: 19)
		requests: someRequests
]

{ #category : 'support' }
CGTGHeadshotGadgetTalentsTest >> hitFrom: aWeapon headshot: isHeadshot at: aTime in: aBuild [
	aBuild
		receiveConfirmedEvent: (CGWeaponHitEvent
				confirmedFrom: aWeapon
				target: #enemy
				at: aTime
				facts: {#headshot -> isHeadshot})
]

{ #category : 'support' }
CGTGHeadshotGadgetTalentsTest >> publishWithTestGadgets [
	| definition |
	definition := self defineTestGadget.
	release := CGCatalogServer new publish: catalog.
	gadget := self generate: definition requests: #().
	otherGadget := self generate: definition requests: #()
]

{ #category : 'running' }
CGTGHeadshotGadgetTalentsTest >> setUp [
	super setUp.
	catalog := ThatGameCatalog buildCatalog
]

{ #category : 'support' }
CGTGHeadshotGadgetTalentsTest >> stat: aLabel for: anItem in: aBuild [
	| attribute |
	attribute := catalog named: aLabel among: catalog attributes.
	^ (aBuild
		calculateStat: (catalog statRuleFor: attribute)
		base: 100
		context: (CGStatContext sourceItem: anItem recipient: #player)) value
]

{ #category : 'tests' }
CGTGHeadshotGadgetTalentsTest >> testPerfectWeaponTalentsUseTheirOwnGadgetBonuses [
	| definitions weapons build |
	definitions := #('Perfect Spike' 'Perfect Reformation')
			collect: [ :label | 
				| talent |
				talent := catalog named: label among: catalog talents.
				catalog
					define: CGWeapon
					named: 'Test ' , label
					configure: [ :item | 
						item
							type: (catalog named: 'Rifle' among: catalog itemTypes);
							talentSlots: {CGTalentSlot fixed: talent} ] ].
	self publishWithTestGadgets.
	weapons := definitions
			collect: [ :definition | self generate: definition requests: #() ].
	build := CGGearSet equippedItems: weapons , {gadget}.
	weapons
		do: [ :weapon | 
			self
				hitFrom: weapon
				headshot: true
				at: 1
				in: build ].
	self
		assert: (self
				stat: 'Gadget Damage'
				for: gadget
				in: build)
		equals: 125.
	self
		assert: (self
				stat: 'Gadget Repair'
				for: gadget
				in: build)
		equals: 180
]

{ #category : 'tests' }
CGTGHeadshotGadgetTalentsTest >> testReformationUsesItsOriginalExpiryForBothEquippedGadgets [
	| weapon build |
	self publishWithTestGadgets.
	weapon := self acrWithTalent: 'Reformation'.
	build := CGGearSet
			equippedItems: {weapon.
					gadget.
					otherGadget}.
	self
		hitFrom: weapon
		headshot: true
		at: 1
		in: build.
	self
		hitFrom: weapon
		headshot: true
		at: 10
		in: build.
	self
		assert: (self
				stat: 'Gadget Repair'
				for: gadget
				in: build)
		equals: 160.
	self
		assert: (self
				stat: 'Gadget Repair'
				for: otherGadget
				in: build)
		equals: 160.
	build advanceConfirmedTimeTo: 16.
	self
		assert: (self
				stat: 'Gadget Repair'
				for: gadget
				in: build)
		equals: 100.
	self
		hitFrom: weapon
		headshot: true
		at: 16
		in: build.
	self
		assert: (self
				stat: 'Gadget Repair'
				for: gadget
				in: build)
		equals: 160.
	self
		assert: (self
				stat: 'Gadget Repair'
				for: gadget
				in: (CGGearSet
						equippedItems: {weapon.
								gadget}))
		equals: 100
]

{ #category : 'tests' }
CGTGHeadshotGadgetTalentsTest >> testSpikeRefreshesOnlyOnTheTalentWeaponsConfirmedHeadshot [
	| weapon otherWeapon build |
	self publishWithTestGadgets.
	weapon := self acrWithTalent: 'Spike'.
	otherWeapon := self acrWithTalent: 'Optimist'.
	build := CGGearSet
			equippedItems: {weapon.
					otherWeapon.
					gadget}.
	self
		hitFrom: otherWeapon
		headshot: true
		at: 1
		in: build.
	self
		hitFrom: weapon
		headshot: false
		at: 2
		in: build.
	self
		assert: (self
				stat: 'Gadget Damage'
				for: gadget
				in: build)
		equals: 100.
	self
		hitFrom: weapon
		headshot: true
		at: 3
		in: build.
	self
		assert: (self
				stat: 'Gadget Damage'
				for: gadget
				in: build)
		equals: 120.
	self
		assert: (self
				stat: 'Gadget Repair'
				for: gadget
				in: build)
		equals: 100.
	self
		assert: (self
				stat: 'Gadget Damage'
				for: weapon
				in: build)
		equals: 100.
	self
		assert: (self
				stat: 'Gadget Damage'
				for: otherGadget
				in: build)
		equals: 100.
	self
		assert: (self
				stat: 'Gadget Damage'
				for: nil
				in: build)
		equals: 100.
	self
		hitFrom: weapon
		headshot: true
		at: 12
		in: build.
	build advanceConfirmedTimeTo: 18.
	self
		assert: (self
				stat: 'Gadget Damage'
				for: gadget
				in: build)
		equals: 120.
	build advanceConfirmedTimeTo: 27.
	self
		assert: (self
				stat: 'Gadget Damage'
				for: gadget
				in: build)
		equals: 100
]
