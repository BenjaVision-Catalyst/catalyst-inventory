Class {
	#name : 'CGTGCoreStrengthTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'assertions' }
CGTGCoreStrengthTest >> exerciseBonusFor: aLabel in: aBuild mode: aMode catalog: catalog [
	| talent attribute context rule |
	talent := catalog named: 'Core Exercise' among: catalog talents.
	rule := talent gameplayRules first.
	attribute := catalog named: aLabel among: catalog attributes.
	context := CGStatContext sourceItem: nil recipient: #wearer.
	context combatMode: aMode.
	^ ((aBuild statContributionsFor: attribute context: context)
		select: [ :contribution | contribution source == rule ]) sum: #magnitude
]

{ #category : 'fixtures' }
CGTGCoreStrengthTest >> instanceNamed: aLabel in: aCatalog [
	^ (aCatalog named: aLabel among: aCatalog items)
		newInstanceUsing: (Random seed: 23)
		requests: #()
]

{ #category : 'fixtures' }
CGTGCoreStrengthTest >> piece: aSuffix core: aCoreName in: catalog [
	| definition slot attribute minimum |
	definition := catalog named: 'Core Strength ' , aSuffix among: catalog items.
	slot := definition attributeLayout majorSlots first.
	attribute := catalog named: aCoreName among: catalog attributes.
	minimum := (slot rules detect: [ :rule | rule attribute == attribute ]) minimum.
	^ definition
		newInstanceAtLevel: 100
		tier: CGItemTier gearSet
		using: (Random seed: 23)
		requests: {CGAttributeRollRequest
					slot: slot
					attribute: attribute
					minimum: minimum
					maximum: minimum}
]

{ #category : 'tests' }
CGTGCoreStrengthTest >> testBackpackCoresCountIndividuallyButDoNotAddToThePieceThreshold [
	| catalog mask gloves knees bag build |
	catalog := ThatGameCatalog buildCatalog.
	mask := self
			piece: 'Mask'
			core: 'Weapon Damage Bonus'
			in: catalog.
	gloves := self
			piece: 'Gloves'
			core: 'Armour'
			in: catalog.
	knees := self
			piece: 'Kneepads'
			core: 'Utility'
			in: catalog.
	bag := self instanceNamed: 'Core Strength Backpack' in: catalog.
	build := CGGearSet
			equippedItems: {mask.
					gloves.
					bag}.
	self
		assert: (self
				exerciseBonusFor: 'Weapon Damage'
				in: build
				mode: #pve
				catalog: catalog)
		equals: 0.
	self
		assert: (self
				exerciseBonusFor: 'Armour'
				in: build
				mode: #pve
				catalog: catalog)
		equals: 0.
	build
		equippedItems: {mask.
				gloves.
				bag.
				knees}.
	self
		assert: ((self
				exerciseBonusFor: 'Weapon Damage'
				in: build
				mode: #pve
				catalog: catalog) closeTo: 0.24).
	self
		assert: ((self
				exerciseBonusFor: 'Armour'
				in: build
				mode: #pve
				catalog: catalog) closeTo: 272000).
	self
		assert: ((self
				exerciseBonusFor: 'Gadget Efficiency'
				in: build
				mode: #pve
				catalog: catalog) closeTo: 0.24).
	self
		assert: ((self
				exerciseBonusFor: 'Weapon Damage'
				in: build
				mode: #pvp
				catalog: catalog) closeTo: 0.09).
	self
		assert: ((self
				exerciseBonusFor: 'Armour'
				in: build
				mode: #pvp
				catalog: catalog) closeTo: 102000).
	self
		assert: ((self
				exerciseBonusFor: 'Gadget Efficiency'
				in: build
				mode: #pvp
				catalog: catalog) closeTo: 0.06)
]

{ #category : 'tests' }
CGTGCoreStrengthTest >> testCoreExerciseUsesAllEquippedCoresAndTheModeAndChestFractions [
	| catalog mask gloves vest backpack brandedKnees build |
	catalog := ThatGameCatalog buildCatalog.
	mask := self
			piece: 'Mask'
			core: 'Weapon Damage Bonus'
			in: catalog.
	gloves := self
			piece: 'Gloves'
			core: 'Armour'
			in: catalog.
	vest := self
			piece: 'Vest'
			core: 'Weapon Damage Bonus'
			in: catalog.
	backpack := self instanceNamed: 'Core Strength Backpack' in: catalog.
	brandedKnees := self instanceNamed: 'Gila Guard Kneepads' in: catalog.
	build := CGGearSet
			equippedItems: {mask.
					gloves.
					vest.
					backpack.
					brandedKnees}.
	self
		assert: ((self
				exerciseBonusFor: 'Weapon Damage'
				in: build
				mode: #pve
				catalog: catalog) closeTo: 0.45).
	self
		assert: ((self
				exerciseBonusFor: 'Armour'
				in: build
				mode: #pve
				catalog: catalog) closeTo: 510000).
	self
		assert: ((self
				exerciseBonusFor: 'Gadget Efficiency'
				in: build
				mode: #pve
				catalog: catalog) closeTo: 0.675).
	self
		assert: ((self
				exerciseBonusFor: 'Weapon Damage'
				in: build
				mode: #pvp
				catalog: catalog) closeTo: 0.15).
	self
		assert: ((self
				exerciseBonusFor: 'Armour'
				in: build
				mode: #pvp
				catalog: catalog) closeTo: 170000).
	self
		assert: ((self
				exerciseBonusFor: 'Gadget Efficiency'
				in: build
				mode: #pvp
				catalog: catalog) closeTo: 0.15)
]

{ #category : 'tests' }
CGTGCoreStrengthTest >> testCoreStrengthUsesOnePoolChoiceAndTheBackpackHasThreePhysicalCores [
	| catalog set piece bag expected |
	catalog := ThatGameCatalog buildCatalog.
	set := catalog named: 'Core Strength' among: catalog classifiedSets.
	self
		assert: (catalog items count: [ :item | item classifiedSet == set ])
		equals: 5.
	expected := #(#('Weapon Damage Bonus' 0.015 0.15) #('Armour' 16594 170000) #('Utility' 1 1)).
	#('Mask' 'Vest' 'Gloves' 'Kneepads')
		do: [ :suffix | 
			| item layout |
			item := catalog named: 'Core Strength ' , suffix among: catalog items.
			layout := item attributeLayout.
			self assert: layout majorSlots size equals: 1.
			self assert: layout fixedValues isEmpty.
			self assert: layout minorSlots size equals: 1.
			self
				assert: layout majorSlots first attributePool
				identicalTo: (catalog named: 'Gear Core Attributes' among: catalog pools).
			self
				assert: (layout majorSlots first rules
						collect: [ :rule | 
							{rule attribute label.
								rule minimum.
								rule maximum} ]) asArray
				equals: expected ].
	#('Weapon Damage Bonus' 'Armour' 'Utility')
		do: [ :label | 
			piece := self
					piece: 'Mask'
					core: label
					in: catalog.
			self
				assert: piece majorAttributeRolls first value attribute label
				equals: label.
			self assert: piece tier identicalTo: CGItemTier gearSet ].
	bag := self instanceNamed: 'Core Strength Backpack' in: catalog.
	self
		assert: (bag majorAttributeRolls collect: [ :roll | roll value attribute label ])
				asArray
		equals: #('Weapon Damage Bonus' 'Armour').
	self assert: bag fixedAttributes first attribute label equals: 'Utility'.
	self assert: bag fixedAttributes first magnitude equals: 1.
	self assert: bag talents isEmpty
]
