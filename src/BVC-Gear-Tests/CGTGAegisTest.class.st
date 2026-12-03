Class {
	#name : 'CGTGAegisTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'assertions' }
CGTGAegisTest >> assertStat: aLabel base: aBase equals: expected in: aBuild catalog: aCatalog context: aContext [
	| actual |
	actual := self
			stat: aLabel
			base: aBase
			in: aBuild
			catalog: aCatalog
			context: aContext.
	self
		assert: (actual closeTo: expected)
		description: [ aLabel , ' expected ' , expected printString , ', received '
				, actual printString ]
]

{ #category : 'assertions' }
CGTGAegisTest >> effect: aKind in: someEffects [
	^ someEffects detect: [ :effect | effect kind == aKind ]
]

{ #category : 'fixtures' }
CGTGAegisTest >> instanceNamed: aLabel in: aCatalog [
	^ (aCatalog named: aLabel among: aCatalog items)
		newInstanceUsing: (Random seed: 23)
		requests: #()
]

{ #category : 'fixtures' }
CGTGAegisTest >> pieces: suffixes in: catalog [
	^ suffixes
		collect: [ :suffix | 
			(catalog named: 'Aegis ' , suffix among: catalog items)
				newInstanceAtLevel: 100
				tier: CGItemTier gearSet
				using: (Random seed: 23)
				requests: #() ]
]

{ #category : 'fixtures' }
CGTGAegisTest >> reportFor: aDecoy at: aTime [
	^ CGThreatObservationEvent
		confirmedFor: #wearer
		groupSize: 3
		targetedBy: #(alpha beta delta alpha)
		firedOnBy: #(alpha)
		decoy: aDecoy
		targetedBy: #(beta gamma beta)
		at: aTime
]

{ #category : 'assertions' }
CGTGAegisTest >> stat: aLabel base: aBase in: aBuild catalog: aCatalog context: aContext [
	| attribute |
	attribute := aCatalog named: aLabel among: aCatalog attributes.
	^ (aBuild
		calculateStat: (aCatalog statRuleFor: attribute)
		base: aBase
		context: aContext) value
]

{ #category : 'tests' }
CGTGAegisTest >> testAegisUsesCanonicalArmourPiecesAndDistinctPveAndPvpThresholds [
	| catalog definition pieces build activation |
	catalog := ThatGameCatalog buildCatalog.
	definition := catalog named: 'Aegis' among: catalog classifiedSets.
	pieces := self
			pieces: #('Mask' 'Gloves' 'Kneepads' 'Vest' 'Backpack')
			in: catalog.
	pieces
		do: [ :piece | 
			| core |
			self assert: piece setMembership identicalTo: definition.
			self assert: piece tier identicalTo: CGItemTier gearSet.
			self assert: piece talents isEmpty.
			core := piece item attributeLayout majorSlots first rules first.
			self assert: core attribute label equals: 'Armour'.
			self assert: core minimum equals: 16594.
			self assert: core maximum equals: 170000.
			self assert: piece item attributeLayout minorSlots size equals: 1 ].
	build := CGGearSet equippedItems: (pieces first: 2) confirmedAt: 0.
	activation := build activationFor: definition.
	self
		assert: (activation activeBonuses collect: #requiredPieces) asArray
		equals: #(2).
	self
		assert: (activation activeBonuses first statContributions
				collect: [ :stat | 
					{stat attribute label.
						stat scope combatMode.
						stat magnitude} ]) asArray
		equals: #(#('Health' pve 0.70) #('Health' pvp 1)).
	build equippedItems: (pieces first: 3) confirmedAt: 1.
	activation := build activationFor: definition.
	self
		assert: (activation activeBonuses collect: #requiredPieces) asArray
		equals: #(2 3).
	self
		assert: (activation activeBonuses last statContributions
				collect: [ :stat | 
					{stat attribute label.
						stat scope combatMode.
						stat magnitude} ]) asArray
		equals: #(#('Armour' pve 0.15) #('Armour' pvp 0.21)).
	self assert: activation activeTalents isEmpty
]

{ #category : 'tests' }
CGTGAegisTest >> testPvpCountsEnemiesFiringAndLimitsDamageReductionToTheWearer [
	| catalog pieces decoy build context ally mode effect |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self
			pieces: #('Mask' 'Gloves' 'Kneepads' 'Vest' 'Backpack')
			in: catalog.
	decoy := self instanceNamed: 'Holographic Distraction Decoy' in: catalog.
	build := CGGearSet equippedItems: pieces , {decoy} confirmedAt: 0.
	build
		receiveConfirmedEvent: (CGGadgetDeployedEvent
				confirmedFor: decoy
				at: 1000
				nearby: nil).
	build receiveConfirmedEvent: (self reportFor: decoy at: 1001).
	mode := CGCombatModeChangedEvent confirmed: #pvp at: 1002.
	effect := self
			effect: #stoicResistanceChanged
			in: (build receiveConfirmedEvent: mode).
	self assert: (effect value closeTo: 0.273).
	context := CGStatContext sourceItem: nil recipient: #wearer.
	self
		assertStat: 'Damage Taken'
		base: 1000
		equals: 727
		in: build
		catalog: catalog
		context: context.
	ally := CGStatContext sourceItem: nil recipient: #ally.
	self
		assertStat: 'Damage Taken'
		base: 1000
		equals: 1000
		in: build
		catalog: catalog
		context: ally.
	build
		equippedItems: (pieces first: 3)
				, {pieces last.
						decoy}
		confirmedAt: 1003.
	self
		assertStat: 'Damage Taken'
		base: 1000
		equals: 909
		in: build
		catalog: catalog
		context: context.
	build equippedItems: (pieces first: 4) , {decoy} confirmedAt: 1004.
	self
		assertStat: 'Damage Taken'
		base: 1000
		equals: 805
		in: build
		catalog: catalog
		context: context
]

{ #category : 'tests' }
CGTGAegisTest >> testStoicDeduplicatesActorsAndAppliesTheUpgradesOnlyWhileWorn [
	| catalog pieces decoy build context report effect |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self
			pieces: #('Mask' 'Gloves' 'Kneepads' 'Vest' 'Backpack')
			in: catalog.
	decoy := self instanceNamed: 'Holographic Distraction Decoy' in: catalog.
	build := CGGearSet equippedItems: pieces , {decoy} confirmedAt: 0.
	build
		receiveConfirmedEvent: (CGGadgetDeployedEvent
				confirmedFor: decoy
				at: 1000
				nearby: nil).
	context := CGStatContext sourceItem: nil recipient: #wearer.
	report := self reportFor: decoy at: 1001.
	effect := self
			effect: #stoicResistanceChanged
			in: (build receiveConfirmedEvent: report).
	self assert: effect event identicalTo: report.
	self assert: (effect value closeTo: 0.26).
	self
		assertStat: 'Damage Taken'
		base: 1000
		equals: 740
		in: build
		catalog: catalog
		context: context.
	build
		equippedItems: (pieces first: 3)
				, {pieces last.
						decoy}
		confirmedAt: 1002.
	self
		assertStat: 'Damage Taken'
		base: 1000
		equals: 805
		in: build
		catalog: catalog
		context: context.
	build equippedItems: (pieces first: 4) , {decoy} confirmedAt: 1003.
	self
		assertStat: 'Damage Taken'
		base: 1000
		equals: 792
		in: build
		catalog: catalog
		context: context.
	build receiveConfirmedEvent: (CGGadgetBrokenEvent confirmedFor: decoy at: 1004).
	self
		assertStat: 'Damage Taken'
		base: 1000
		equals: 844
		in: build
		catalog: catalog
		context: context.
	build equippedItems: (pieces first: 3) , {decoy} confirmedAt: 1005.
	self
		assertStat: 'Damage Taken'
		base: 1000
		equals: 1000
		in: build
		catalog: catalog
		context: context
]

{ #category : 'tests' }
CGTGAegisTest >> testStoicDoesNotTurnDamageIntoHealingWithManyConfirmedEnemies [
	| catalog pieces build context event |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self pieces: #('Mask' 'Gloves' 'Kneepads' 'Vest') in: catalog.
	build := CGGearSet equippedItems: pieces confirmedAt: 0.
	context := CGStatContext sourceItem: nil recipient: #wearer.
	event := CGThreatObservationEvent
			confirmedFor: #wearer
			groupSize: 4
			targetedBy: (1 to: 40)
			firedOnBy: #()
			decoy: nil
			targetedBy: #()
			at: 1.
	build receiveConfirmedEvent: event.
	self
		assertStat: 'Damage Taken'
		base: 1000
		equals: 0
		in: build
		catalog: catalog
		context: context
]
