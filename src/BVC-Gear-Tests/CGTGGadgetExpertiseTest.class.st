Class {
	#name : 'CGTGGadgetExpertiseTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests-ThatGame',
	#package : 'BVC-Gear-Tests',
	#tag : 'ThatGame'
}

{ #category : 'fixtures' }
CGTGGadgetExpertiseTest >> instance: aDefinition [
	^ aDefinition
		newInstanceAtLevel: 100
		tier: CGItemTier highEnd
		using: (Random seed: 157)
		requests: #()
]

{ #category : 'tests' }
CGTGGadgetExpertiseTest >> testAchillesExpertiseAmplifiesOnlyConfirmedMarkedZoneHits [
	| catalog definition pulse build progression |
	catalog := ThatGameCatalog buildCatalog.
	definition := catalog named: 'Achilles Pulse' among: catalog items.
	pulse := self instance: definition.
	progression := CGPlayerGearProgression atPlayerLevel: 100.
	build := CGGearSet equippedItems: {pulse} confirmedAt: 0.
	build playerProgression: progression.
	self
		assert: (build markedHitMultiplierFor: pulse hitMarkedZone: true)
		equals: 1.
	build
		receiveConfirmedEvent: (CGItemUseEvent
				confirmedFor: pulse
				amount: definition type proficiencyTarget
				at: 1).
	progression awardExpertiseLevel: 10 forDefinition: definition.
	self
		assert: (build markedHitMultiplierFor: pulse hitMarkedZone: true)
		closeTo: 1.10.
	self
		assert: (build markedHitMultiplierFor: pulse hitMarkedZone: false)
		equals: 1.
	build equippedItems: #() confirmedAt: 2.
	self
		assert: (build markedHitMultiplierFor: pulse hitMarkedZone: true)
		equals: 1
]

{ #category : 'tests' }
CGTGGadgetExpertiseTest >> testAllGadgetVariantsHaveAnExpertiseRuleAndProficiencyTarget [
	| catalog gadgets |
	catalog := ThatGameCatalog buildCatalog.
	gadgets := catalog items select: #isGadget.
	self assert: gadgets size equals: 43.
	self
		assert: (gadgets
				allSatisfy: [ :gadget | 
					gadget expertise notNil
						and: [ gadget maximumExpertiseLevel = 30 and: [ gadget type proficiencyTarget = 10 ] ] ]).
	self assert: (catalog named: 'Shield' among: catalog itemTypes) isShield.
	self assert: (catalog named: 'Decoy' among: catalog itemTypes) isDecoy
]

{ #category : 'tests' }
CGTGGadgetExpertiseTest >> testArtificerExpertiseAddsToBaseEfficiencyAndPreservesDroneSpeed [
	| catalog definition gadget build progression track |
	catalog := ThatGameCatalog buildCatalog.
	definition := catalog named: 'Artificer Hive' among: catalog items.
	gadget := self instance: definition.
	progression := CGPlayerGearProgression atPlayerLevel: 100.
	build := CGGearSet equippedItems: #().
	build playerProgression: progression.
	build selectSpecialization: definition requiredSpecialization confirmedAt: 0.
	build equippedItems: {gadget} confirmedAt: 0.
	build
		receiveConfirmedEvent: (CGItemUseEvent
				confirmedFor: gadget
				amount: definition type proficiencyTarget
				at: 1).
	progression awardExpertiseLevel: 5 forDefinition: definition.
	track := definition statTrackNamed: 'Buff Amount'.
	self
		assert: (build
				gadgetStat: track
				atTier: #overcharge
				for: gadget)
		closeTo: 0.805.
	self
		assert: (build
				gadgetStat: (definition statTrackNamed: 'Drone Speed')
				atTier: 3
				for: gadget)
		closeTo: 1.3
]

{ #category : 'tests' }
CGTGGadgetExpertiseTest >> testExpertiseAppliesToBothCopiesAndAddsToTiersAndFittedMods [
	| catalog definition first second build progression track battery socket |
	catalog := ThatGameCatalog buildCatalog.
	definition := catalog named: 'Banshee Pulse' among: catalog items.
	first := self instance: definition.
	second := self instance: definition.
	progression := CGPlayerGearProgression atPlayerLevel: 100.
	build := CGGearSet equippedItems: #().
	build playerProgression: progression.
	build selectSpecialization: definition requiredSpecialization confirmedAt: 0.
	build
		equippedItems: {first.
				second}
		confirmedAt: 0.
	track := definition statTrackNamed: 'Disorient Duration'.
	self
		assert: (build
				gadgetStat: track
				atTier: 3
				for: first)
		closeTo: 5.2.
	self
		should: [ progression awardExpertiseLevel: 5 forDefinition: definition ]
		raise: Error.
	build
		receiveConfirmedEvent: (CGItemUseEvent
				confirmedFor: first
				amount: definition type proficiencyTarget
				at: 1).
	progression awardExpertiseLevel: 5 forDefinition: definition.
	battery := self
			instance: (catalog named: 'Microwave Amplifier' among: catalog modifications).
	socket := first sockets
			detect: [ :each | each allowedMods identityIncludes: battery item ].
	first fit: battery in: socket.
	self
		assert: (build
				gadgetStat: track
				atTier: 3
				for: first)
		closeTo: 6.18.
	self
		assert: (build
				gadgetStat: track
				atTier: 3
				for: second)
		closeTo: 5.4.
	self
		assert: (build
				gadgetStat: (definition statTrackNamed: 'Radius')
				atTier: 3
				for: first)
		closeTo: 30
]
