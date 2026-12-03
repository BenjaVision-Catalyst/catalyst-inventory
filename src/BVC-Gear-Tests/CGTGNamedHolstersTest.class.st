"
Verifies named holster generation, slot compatibility and scoped stats.
"
Class {
	#name : 'CGTGNamedHolstersTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'fixtures' }
CGTGNamedHolstersTest >> instanceNamed: aLabel in: aCatalog [
	^ (aCatalog named: aLabel among: aCatalog items)
		newInstanceUsing: (Random seed: 21)
		requests: #()
]

{ #category : 'fixtures' }
CGTGNamedHolstersTest >> stat: aLabel base: base in: aBuild catalog: aCatalog from: anItem [
	| attribute context |
	attribute := aCatalog named: aLabel among: aCatalog attributes.
	context := CGStatContext sourceItem: anItem recipient: #wearer.
	^ (aBuild
		calculateStat: (aCatalog statRuleFor: attribute)
		base: base
		context: context) value
]

{ #category : 'tests' }
CGTGNamedHolstersTest >> testAllNamedHolstersUseTheCanonicalEquipmentType [
	| catalog release holster slot build pieces |
	catalog := ThatGameCatalog buildCatalog.
	release := CGCatalogServer new publish: catalog.
	holster := catalog named: 'Holster' among: catalog itemTypes.
	pieces := (catalog itemsOfType: holster)
			select: [ :item | item allowsTier: CGItemTier highEnd ].
	self
		assert: (pieces collect: #label) asSet
		equals: #('Ammo Dump' 'Claws Out' 'Forge' 'Picaros Holster' 'Salvo' 'Spot-On') asSet.
	slot := CGEquipmentSlot accepting: CGGearType allowedTypes: {holster}.
	build := CGGearSet equipmentSlots: {slot}.
	self
		deny: (slot acceptsItem: (self instanceNamed: 'Gila Guard Mask' in: catalog)).
	self deny: (slot acceptsItem: (self instanceNamed: 'M1911' in: catalog)).
	pieces
		do: [ :item | 
			| copy |
			copy := release
					generateItem: item
					atLevel: 100
					tier: CGItemTier highEnd
					using: (Random seed: 21)
					requests: #().
			build equip: copy in: slot.
			self assert: (build equippedItemAt: slot) identicalTo: copy.
			self assert: copy type identicalTo: holster.
			self assert: copy tier identicalTo: CGItemTier highEnd.
			self assert: copy sockets isEmpty.
			self assert: copy talents isEmpty ]
]

{ #category : 'tests' }
CGTGNamedHolstersTest >> testForgeHealthIsShieldScoped [
	| catalog forge shield other rifle build |
	catalog := ThatGameCatalog buildCatalog.
	forge := self instanceNamed: 'Forge' in: catalog.
	shield := self instanceNamed: 'Bulwark Shield' in: catalog.
	other := self instanceNamed: 'Scanner Pulse' in: catalog.
	rifle := self instanceNamed: 'ACR' in: catalog.
	build := CGGearSet
			equippedItems: {forge.
					shield.
					other.
					rifle}
			confirmedAt: 0.
	self
		assert: (self
				stat: 'Gadget Health'
				base: 100
				in: build
				catalog: catalog
				from: shield)
		equals: 150.
	self
		assert: (self
				stat: 'Gadget Health'
				base: 100
				in: build
				catalog: catalog
				from: other)
		equals: 100.
	self
		assert: (self
				stat: 'Gadget Health'
				base: 100
				in: build
				catalog: catalog
				from: rifle)
		equals: 100.
	self
		assert: (self
				stat: 'Gadget Health'
				base: 100
				in: build
				catalog: catalog
				from: nil)
		equals: 100
]

{ #category : 'tests' }
CGTGNamedHolstersTest >> testHolsterCoreRangesUseTheDocumentedHighEndCeilings [
	| catalog |
	catalog := ThatGameCatalog buildCatalog.
	#('Forge' 'Claws Out')
		do: [ :name | 
			| copy |
			copy := self instanceNamed: name in: catalog.
			self assert: copy fixedAttributes first attribute label equals: 'Utility'.
			self assert: copy fixedAttributes first magnitude equals: 1.
			self assert: copy majorAttributeRolls isEmpty ].
	#(#('Ammo Dump' 'Armour' 16594 170000) #('Picaros Holster' 'Armour' 16594 170000) #('Spot-On' 'Weapon Damage Bonus' 0.015 0.15) #('Salvo' 'Weapon Damage Bonus' 0.015 0.15))
		do: [ :row | 
			| item slot attribute |
			item := catalog named: row first among: catalog items.
			slot := item attributeLayout majorSlots first.
			attribute := catalog named: row second among: catalog attributes.
			self assert: slot rules first minimum equals: row third.
			self assert: (slot hardMaximumFor: attribute) equals: row fourth.
			self
				deny: (slot
						canRollFor: (CGAttributeRollRequest
								slot: slot
								attribute: attribute
								minimum: row fourth + 1
								maximum: nil)) ]
]

{ #category : 'tests' }
CGTGNamedHolstersTest >> testHolsterPresetsAndBasicMinorsRetainTheirSlotOrder [
	| catalog pool layout |
	catalog := ThatGameCatalog buildCatalog.
	pool := catalog named: 'Gear Minor Attributes' among: catalog pools.
	#(#('Forge' 'Shield Health Bonus' 0.50 1) #('Ammo Dump' 'Ammunition Capacity Bonus' 0.10 2) #('Picaros Holster' 'Weapon Damage Bonus' 0.10 1) #('Spot-On' 'Accuracy' 0.38 1) #('Salvo' 'Rate of Fire Bonus' 0.05 1) #('Claws Out' 'Melee Damage Bonus' 5 1))
		do: [ :row | 
			| rules fixed attribute instance |
			instance := self instanceNamed: row first in: catalog.
			rules := instance item attributeLayout minorSlots.
			attribute := catalog named: row second among: catalog attributes.
			fixed := rules first presetValue.
			self assert: fixed attribute identicalTo: attribute.
			self assert: fixed magnitude equals: row third.
			self assert: instance minorAttributeRolls first value identicalTo: fixed.
			self
				assert: (rules count: [ :slot | slot attributePool == pool ])
				equals: row fourth ].
	layout := (self instanceNamed: 'Claws Out' in: catalog) item attributeLayout.
	self assert: layout minorSlots second attributePool identicalTo: pool.
	self
		assert: layout minorSlots third presetValue attribute
		identicalTo: (catalog named: 'Pistol Damage Bonus' among: catalog attributes).
	self assert: layout minorSlots third presetValue magnitude equals: 0.11
]

{ #category : 'tests' }
CGTGNamedHolstersTest >> testNamedHolstersUseTheExistingAmmoAccuracyAndWeaponDamageStats [
	| catalog build rifle pistol |
	catalog := ThatGameCatalog buildCatalog.
	rifle := self instanceNamed: 'ACR' in: catalog.
	pistol := self instanceNamed: 'M1911' in: catalog.
	#(#('Ammo Dump' 'Ammunition Capacity' 100 110) #('Ammo Dump' 'Magazine Capacity' 100 100) #('Spot-On' 'Accuracy' 0 0.38) #('Picaros Holster' 'Weapon Damage' 100 110) #('Salvo' 'Rate of Fire' 100 110) #('Claws Out' 'Melee Damage' 100 600))
		do: [ :row | 
			build := CGGearSet
					equippedItems: {self instanceNamed: row first in: catalog}
					confirmedAt: 0.
			self
				assert: (self
						stat: row second
						base: row third
						in: build
						catalog: catalog
						from: rifle)
				closeTo: row fourth ].
	build := CGGearSet
			equippedItems: {self instanceNamed: 'Claws Out' in: catalog}
			confirmedAt: 0.
	self
		assert: (self
				stat: 'Weapon Damage'
				base: 100
				in: build
				catalog: catalog
				from: pistol)
		closeTo: 111.
	self
		assert: (self
				stat: 'Weapon Damage'
				base: 100
				in: build
				catalog: catalog
				from: rifle)
		equals: 100
]
