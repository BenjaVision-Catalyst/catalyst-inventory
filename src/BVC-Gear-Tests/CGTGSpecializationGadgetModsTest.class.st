Class {
	#name : 'CGTGSpecializationGadgetModsTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests-ThatGame',
	#package : 'BVC-Gear-Tests',
	#tag : 'ThatGame'
}

{ #category : 'assertions' }
CGTGSpecializationGadgetModsTest >> assertGadget: aLabel modStats: modifications in: aCatalog [
	| gadget build |
	gadget := self instance: (aCatalog named: aLabel among: aCatalog items).
	build := CGGearSet equippedItems: #().
	build selectSpecialization: gadget item requiredSpecialization confirmedAt: 0.
	build equippedItems: {gadget} confirmedAt: 0.
	self assert: gadget sockets size equals: modifications size.
	modifications
		do: [ :row | 
			| definition socket track base fitting |
			definition := aCatalog named: row first among: aCatalog modifications.
			self
				assert: definition requiredSpecialization
				identicalTo: build activeSpecialization.
			socket := gadget sockets
					detect: [ :candidate | candidate allowedMods identityIncludes: definition ].
			self assert: socket allowedMods first identicalTo: definition.
			self assert: socket valueLimits first maximum equals: row fourth.
			track := gadget item statTrackNamed: row second.
			base := track magnitudeAtTier: 3.
			self
				assert: (build
						gadgetStat: track
						atTier: 3
						for: gadget)
				closeTo: base.
			fitting := gadget fit: (self instance: definition) in: socket.
			self assert: (build activeFittingAt: socket in: gadget) identicalTo: fitting.
			self
				assert: (build
						gadgetStat: track
						atTier: 3
						for: gadget)
				closeTo: base
						+ (row third == #flat ifTrue: [ row fourth ] ifFalse: [ base * row fourth ]) ]
]

{ #category : 'fixtures' }
CGTGSpecializationGadgetModsTest >> instance: aDefinition [
	^ aDefinition
		newInstanceAtLevel: 100
		tier: CGItemTier highEnd
		using: (Random seed: 149)
		requests: #()
]

{ #category : 'tests' }
CGTGSpecializationGadgetModsTest >> testAllSpecializationGadgetModsApplyToTheirCanonicalTrackAtTheCurrentTier [
	| catalog |
	catalog := ThatGameCatalog buildCatalog.
	#(#('Tactician Drone' #('Graphene Battery' 'Duration' relative 0.15) #('Carbon Fiber Frame' 'Scan Range' relative 0.20)) #('Mender Seeker' #('Magnetic Disc' 'Health' relative 0.15) #('Larrea tridentata Infusion' 'Healing' relative 0.15)) #('Artificer Hive' #('Upgraded Sensor Package' 'Range' relative 0.10) #('Liquid Cooling' 'Duration' relative 0.10)) #('Banshee Pulse' #('Microwave Amplifier' 'Disorient Duration' relative 0.15) #('Directional Transmitter' 'Radius' relative 0.15)) #('Artillery Turret' #('Cyclone Magazine' 'Ammo' flat 1) #('SHD CPU V.2' 'Damage' relative 0.10)) #('Striker Shield' #('Shock Hardened Frame' 'Health' relative 0.08) #('Macromolecular Coverings' 'Active / Regeneration' relative 0.08)))
		do: [ :row | 
			self
				assertGadget: row first
				modStats: row allButFirst
				in: catalog ]
]

{ #category : 'tests' }
CGTGSpecializationGadgetModsTest >> testSocketRejectsACompatibleInterfaceInTheWrongSlotAndValuesAboveItsLimit [
	| catalog gadget socket battery frame |
	catalog := ThatGameCatalog buildCatalog.
	gadget := self
			instance: (catalog named: 'Tactician Drone' among: catalog items).
	battery := catalog named: 'Graphene Battery' among: catalog modifications.
	frame := catalog named: 'Carbon Fiber Frame' among: catalog modifications.
	socket := gadget sockets detect: [ :each | each label = 'Duration' ].
	self assert: (frame type supportsSocketInterface: socket interface).
	self assert: (socket acceptsMod: battery).
	self deny: (socket acceptsMod: frame).
	self should: [ gadget fit: (self instance: frame) in: socket ] raise: Error.
	self
		should: [ socket
				validateValue: (CGAttributeValue
						attribute: socket valueLimits first attribute
						magnitude: socket valueLimits first maximum + 0.01) ]
		raise: Error.
	self assert: (gadget fittingAt: socket) isNil
]

{ #category : 'tests' }
CGTGSpecializationGadgetModsTest >> testSwitchingSpecializationUnequipsTheGadgetAndDisablesItsFitting [
	| catalog gadget build specialization socket mod fitting track |
	catalog := ThatGameCatalog buildCatalog.
	gadget := self instance: (catalog named: 'Banshee Pulse' among: catalog items).
	specialization := gadget item requiredSpecialization.
	mod := self
			instance: (catalog named: 'Microwave Amplifier' among: catalog modifications).
	socket := gadget sockets
			detect: [ :each | each allowedMods identityIncludes: mod item ].
	fitting := gadget fit: mod in: socket.
	track := gadget item statTrackNamed: 'Disorient Duration'.
	build := CGGearSet equippedItems: #().
	build selectSpecialization: specialization confirmedAt: 0.
	build equippedItems: {gadget} confirmedAt: 0.
	self assert: (build activeFittingAt: socket in: gadget) identicalTo: fitting.
	build
		selectSpecialization: (catalog named: 'Firewall' among: catalog specializations)
		confirmedAt: 2.
	self assertEmpty: build configuredItems.
	self assert: (build activeFittingAt: socket in: gadget) isNil.
	self
		assert: (build
				gadgetStat: track
				atTier: 3
				for: gadget) isNil.
	self deny: (fitting isAvailableWithSpecialization: build activeSpecialization).
	self assert: (gadget fittingAt: socket) identicalTo: fitting
]
