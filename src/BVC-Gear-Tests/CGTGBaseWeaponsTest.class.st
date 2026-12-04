"
Checks the ThatGame base weapon roster, rolled attributes and factory fittings.
"
Class {
	#name : 'CGTGBaseWeaponsTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'tests' }
CGTGBaseWeaponsTest >> testBuildsEachWeaponFamily [
	| catalog release random |
	catalog := ThatGameCatalog buildCatalog.
	release := CGCatalogServer new publish: catalog.
	random := Random seed: 17.
	#(#('Assault Rifle' 'ACR' 33) #('Light Machine Gun' 'MG5' 22) #('Submachine Gun' 'MP7' 30) #('Shotgun' 'Super 90' 22) #('Rifle' '1886' 23) #('Marksman Rifle' 'Model 700' 20) #('Pistol' 'D50' 24))
		do: [ :family | 
			| type definitions definition instance |
			type := catalog named: family first among: catalog itemTypes.
			definitions := catalog itemsOfType: type.
			self assert: definitions size >= family third.
			definition := catalog named: family second among: definitions.
			instance := release
					generateItem: definition
					atLevel: 40
					tier: CGItemTier highEnd
					using: random
					requests: #().
			self assert: instance item identicalTo: definition.
			self assert: instance type identicalTo: type.
			self assert: instance fixedAttributes size equals: 6.
			self
				assert: instance majorAttributeRolls size
				equals: type attributeLayout majorSlots size.
			self assert: instance minorAttributeRolls size equals: 1 ]
]

{ #category : 'tests' }
CGTGBaseWeaponsTest >> testPreservesLockedFactoryBonuses [
	| catalog definitions release |
	catalog := ThatGameCatalog buildCatalog.
	definitions := catalog
			itemsOfType: (catalog named: 'Light Machine Gun' among: catalog itemTypes).
	release := CGCatalogServer new publish: catalog.
	#(#('Stoner LAMG' 'Stability' 0.30) #('HK GR9' 'Critical Hit Chance' 0.05))
		do: [ :example | 
			| definition instance socket attribute bonus gearSet value |
			definition := catalog named: example first among: definitions.
			instance := release
					generateItem: definition
					atLevel: 40
					tier: CGItemTier highEnd
					using: (Random seed: 15)
					requests: {CGTalentSelectionRequest
								slot: definition talentSlots first
								talent: (catalog named: 'Optimist' among: catalog talents)}.
			socket := instance sockets first.
			self assert: socket isLocked.
			attribute := catalog named: example second among: catalog attributes.
			bonus := (instance factoryFittingAt: socket) attributeValues first.
			self assert: bonus attribute identicalTo: attribute.
			self assert: bonus magnitude equals: example third.
			gearSet := CGGearSet equippedItems: {instance}.
			value := gearSet
					calculateStat: (CGStatRule attribute: attribute groups: #())
					base: 0
					context: (CGStatContext sourceItem: instance recipient: #player).
			self assert: value value equals: example third ]
]

{ #category : 'tests' }
CGTGBaseWeaponsTest >> testRollsAllAttributeFamiliesOnStandardWeaponsAndSidearms [
	| catalog release random |
	catalog := ThatGameCatalog buildCatalog.
	release := CGCatalogServer new publish: catalog.
	random := Random seed: 42.
	#(#('Assault Rifle' 'ACR') #('Pistol' 'D50'))
		do: [ :family |
			| definition type rolled eligible |
			type := catalog named: family first among: catalog itemTypes.
			definition := catalog named: family second among: (catalog itemsOfType: type).
			eligible := definition attributeLayout minorSlots first eligibleRules
					collect: #attribute.
			rolled := Dictionary new.
			512
				timesRepeat: [ | instance attribute |
					instance := release
							generateItem: definition
							atLevel: 40
							tier: CGItemTier standard
							using: random
							requests: #().
					attribute := instance minorAttributeRolls first value attribute.
					rolled at: attribute ifAbsentPut: [ instance ] ].
			self assert: rolled keys asSet equals: eligible asSet.
			#('Hazard Protection' 'Gadget Haste')
				do: [ :label |
					| attribute instance build stat |
					attribute := catalog named: label among: catalog attributes.
					instance := rolled at: attribute.
					build := CGGearSet equippedItems: {instance}.
					stat := build
							calculateStat: (catalog statRuleFor: attribute)
							base: 0
							context: (CGStatContext sourceItem: instance recipient: #player).
					self
						assert: stat value
						equals: instance minorAttributeRolls first value magnitude ] ]
]

{ #category : 'tests' }
CGTGBaseWeaponsTest >> testSharesSlotsAndEnforcesRollCaps [
	| catalog smg type first second chance headshot major minor request overCap pistol |
	catalog := ThatGameCatalog buildCatalog.
	type := catalog named: 'Submachine Gun' among: catalog itemTypes.
	smg := catalog itemsOfType: type.
	first := catalog named: 'MP5 ST' among: smg.
	second := catalog named: 'MP7' among: smg.
	chance := catalog named: 'Critical Hit Chance' among: catalog attributes.
	headshot := catalog named: 'Headshot Damage' among: catalog attributes.
	major := first attributeLayout majorSlots second.
	minor := first attributeLayout minorSlots first.
	self assert: second attributeLayout majorSlots second identicalTo: major.
	self assert: second attributeLayout minorSlots first identicalTo: minor.
	self assert: (major hardMaximumFor: chance) equals: 0.21.
	self assert: (minor hardMaximumFor: headshot) equals: 0.10.
	self should: [ minor hardMaximumFor: chance ] raise: Error.
	request := CGAttributeRollRequest
			slot: major
			attribute: chance
			minimum: 0.07
			maximum: 0.16.
	overCap := CGAttributeRollRequest
			slot: major
			attribute: chance
			minimum: 0.18
			maximum: 0.22.
	self
		assert: ((major rollFor: request using: (Random seed: 35)) value magnitude
				between: 0.07
				and: 0.16).
	self should: [ major rollFor: overCap using: (Random seed: 35) ] raise: Error.
	pistol := catalog named: 'Pistol' among: catalog itemTypes.
	self assert: pistol auxiliary.
	self assert: pistol attributeLayout majorSlots size equals: 1.
	self
		assert: (pistol attributeLayout minorSlots first hardMaximumFor: chance)
		equals: 0.095
]

{ #category : 'tests' }
CGTGBaseWeaponsTest >> testWeaponDamageRollIsLocalToTheWeapon [
	| catalog definitions release first second request firstInstance secondInstance damage gearSet stat before expected |
	catalog := ThatGameCatalog buildCatalog.
	definitions := catalog
			itemsOfType: (catalog named: 'Assault Rifle' among: catalog itemTypes).
	first := catalog named: 'ACR' among: definitions.
	second := catalog named: 'ACR-E' among: definitions.
	request := CGAttributeRollRequest
			slot: first attributeLayout majorSlots first
			minimum: 0.15
			maximum: 0.15.
	release := CGCatalogServer new publish: catalog.
	firstInstance := release
			generateItem: first
			atLevel: 40
			tier: CGItemTier highEnd
			using: (Random seed: 42)
			requests: {request}.
	request := CGAttributeRollRequest
			slot: second attributeLayout majorSlots first
			minimum: 0
			maximum: 0.
	secondInstance := release
			generateItem: second
			atLevel: 40
			tier: CGItemTier highEnd
			using: (Random seed: 43)
			requests: {request}.
	damage := catalog named: 'Weapon Damage' among: catalog attributes.
	stat := catalog statRuleFor: damage.
	gearSet := CGGearSet
			equippedItems: {firstInstance.
					secondInstance}.
	before := (firstInstance fixedAttributes
			detect: [ :value | value attribute == damage ]) magnitude.
	self assert: before equals: 58896.5.
	expected := gearSet
			calculateStat: stat
			base: before
			context: (CGStatContext sourceItem: firstInstance recipient: #player).
	self assert: (expected value - (before * 1.15)) abs < 0.000001.
	expected := gearSet
			calculateStat: stat
			base: before
			context: (CGStatContext sourceItem: secondInstance recipient: #player).
	self assert: expected value equals: before
]
