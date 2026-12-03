Class {
	#name : 'CGTGRefactorTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGRefactorTest >> damage: amount from: gadget at: time currentArmor: current bonusArmor: bonus allies: allies [
	^ CGGadgetDamageDealtEvent
		confirmedDamage: amount
		to: #enemy
		from: gadget
		defeated: false
		wearerArmor: (CGArmorSnapshot
				of: #wearer
				current: current
				maximum: 1000)
		bonusArmor: bonus
		allies: allies
		at: time
		cause: nil
]

{ #category : 'support' }
CGTGRefactorTest >> gadget: label in: catalog [
	^ (catalog named: label among: catalog items)
		newInstanceUsing: (Random seed: 71)
		requests: #()
]

{ #category : 'support' }
CGTGRefactorTest >> pieces: suffixes in: catalog [
	^ suffixes
		collect: [ :suffix | 
			(catalog named: 'Refactor ' , suffix among: catalog items)
				newInstanceAtLevel: 100
				tier: CGItemTier gearSet
				using: (Random seed: 71)
				requests: #() ]
]

{ #category : 'support' }
CGTGRefactorTest >> stat: label base: value for: source in: build catalog: catalog [
	| attribute context |
	attribute := catalog named: label among: catalog attributes.
	context := CGStatContext sourceItem: source recipient: #wearer.
	^ (build
		calculateStat: (catalog statRuleFor: attribute)
		base: value
		context: context) value
]

{ #category : 'tests' }
CGTGRefactorTest >> testPveUsesConfirmedGadgetDamageProtectsRangeAndDoesNotReenterOnRepair [
	| catalog kit gadget foreign build event effects ally confirmed |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Vest' 'Backpack' 'Gloves') in: catalog.
	gadget := self gadget: 'Stinger Hive' in: catalog.
	foreign := self gadget: 'Assault Turret' in: catalog.
	build := CGGearSet equippedItems: kit , {gadget} confirmedAt: 0.
	self
		assert: (build
				receiveConfirmedEvent: (self
						damage: 400
						from: foreign
						at: 1
						currentArmor: 960
						bonusArmor: 0
						allies: {#near -> 10})) isEmpty.
	event := self
			damage: 400
			from: gadget
			at: 2
			currentArmor: 960
			bonusArmor: 0
			allies: {#edge -> 45.
					#outside -> 45.01}.
	effects := build receiveConfirmedEvent: event.
	self assert: (effects collect: #target) asArray equals: #(#wearer #edge).
	self assert: effects first value equals: 40.
	ally := effects second.
	self assert: ally event identicalTo: event.
	self assert: (ally value closeTo: 140).
	confirmed := CGActorRepairedEvent
			confirmedFrom: gadget
			to: #edge
			amount: 140
			allied: true
			tier: 4
			combatMode: #pve
			at: 2
			cause: ally.
	self assert: (build receiveConfirmedEvent: confirmed) isEmpty
]

{ #category : 'tests' }
CGTGRefactorTest >> testPvpOverEngineeredCapsTheWearerBonusAndKeepsAllyRepairSeparate [
	| catalog kit gadget build event effects bonus |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Vest' 'Backpack' 'Gloves') in: catalog.
	gadget := self gadget: 'Stinger Hive' in: catalog.
	build := CGGearSet equippedItems: kit , {gadget} confirmedAt: 0.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 1).
	event := self
			damage: 1000
			from: gadget
			at: 2
			currentArmor: 1000
			bonusArmor: 760
			allies: {#edge -> 30.
					#outside -> 30.01}.
	effects := build receiveConfirmedEvent: event.
	self assert: effects size equals: 2.
	bonus := effects first.
	self assert: bonus kind equals: #grantBonusArmor.
	self assert: (bonus armorFraction closeTo: 0.04).
	self assert: bonus armorCapFraction equals: 0.80.
	self assert: effects second kind equals: #repairArmor.
	self assert: effects second target equals: #edge.
	self assert: (effects second value closeTo: 200).
	effects := build
			receiveConfirmedEvent: (self
					damage: 1000
					from: gadget
					at: 3
					currentArmor: 1000
					bonusArmor: 800
					allies: {#edge -> 30}).
	self assert: (effects collect: #target) asArray equals: #(#edge)
]

{ #category : 'tests' }
CGTGRefactorTest >> testRefactorUsesDifferentCoresAndThreePiecesIncreaseActualGadgetDamage [
	| catalog utilityPieces armorPieces build gadget |
	catalog := ThatGameCatalog buildCatalog.
	utilityPieces := self pieces: #('Mask' 'Vest') in: catalog.
	armorPieces := self pieces: #('Backpack' 'Gloves' 'Kneepads') in: catalog.
	utilityPieces
		do: [ :piece | 
			self
				assert: piece item attributeLayout fixedValues first attribute label
				equals: 'Utility'.
			self assert: piece item attributeLayout majorSlots isEmpty ].
	armorPieces
		do: [ :piece | 
			self assert: piece item attributeLayout fixedValues isEmpty.
			self assert: piece item attributeLayout majorSlots size equals: 1 ].
	gadget := self gadget: 'Stinger Hive' in: catalog.
	build := CGGearSet
			equippedItems: utilityPieces
					, {armorPieces first.
							gadget}
			confirmedAt: 0.
	self
		assert: ((self
				stat: 'Status Effects'
				base: 0
				for: gadget
				in: build
				catalog: catalog) closeTo: 0.15).
	self
		assert: ((self
				stat: 'Gadget Damage'
				base: 100
				for: gadget
				in: build
				catalog: catalog) closeTo: 125)
]
