"
Verifies Exotic Assault Rifle generation, locked fittings and confirmed combat behavior.
"
Class {
	#name : 'CGTGExoticAssaultRiflesTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGExoticAssaultRiflesTest >> generate: aName [
	| definition |
	definition := catalog named: aName among: catalog items.
	^ release
		generateItem: definition
		atLevel: 40
		tier: CGItemTier exotic
		using: (Random seed: 37)
		requests: {CGAttributeRollRequest
					slot: definition attributeLayout majorSlots first
					minimum: 0
					maximum: 0}
]

{ #category : 'support' }
CGTGExoticAssaultRiflesTest >> hitFrom: weapon facts: facts at: aTime [
	^ CGWeaponHitEvent
		confirmedFrom: weapon
		target: #enemy
		at: aTime
		facts: facts
]

{ #category : 'support' }
CGTGExoticAssaultRiflesTest >> reloadFrom: weapon at: aTime [
	^ CGWeaponReloadEvent
		confirmedFrom: weapon
		magazineCapacity: 70
		roundsBeforeReload: 10
		roundsAfterReload: 70
		at: aTime
]

{ #category : 'running' }
CGTGExoticAssaultRiflesTest >> setUp [
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	catalog
		define: CGGadget
		named: 'Test Turret'
		configure: [ :gadget | 
			gadget
				type: (catalog named: 'Turret' among: catalog itemTypes);
				cooldownDuration: 10 ].
	release := CGCatalogServer new publish: catalog
]

{ #category : 'support' }
CGTGExoticAssaultRiflesTest >> stat: aLabel base: aBase source: item in: build [
	^ (build
		calculateStat: (self statNamed: aLabel)
		base: aBase
		context: (CGStatContext sourceItem: item recipient: #wearer)) value
]

{ #category : 'support' }
CGTGExoticAssaultRiflesTest >> statNamed: aLabel [
	^ catalog statRuleFor: (catalog named: aLabel among: catalog attributes)
]

{ #category : 'tests' }
CGTGExoticAssaultRiflesTest >> testActumEstConsumesOneChargedMagazineLoad [
	| weapon build effect |
	weapon := self generate: 'St. Elmo''s Engine'.
	build := CGGearSet equippedItems: {weapon}.
	1
		to: 99
		do: [ :each | 
			build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						facts: #()
						at: 1) ].
	self
		assert: (build receiveConfirmedEvent: (self reloadFrom: weapon at: 2)) isEmpty.
	build
		receiveConfirmedEvent: (self
				hitFrom: weapon
				facts: #()
				at: 3).
	effect := (build receiveConfirmedEvent: (self reloadFrom: weapon at: 4)) first.
	self assert: effect kind equals: #loadShockAmmo.
	self assert: effect value equals: 1.
	self assert: effect target identicalTo: weapon.
	self assert: (build receiveConfirmedEvent: (effect confirmedAt: 4)) isEmpty.
	self
		assert: (build receiveConfirmedEvent: (self reloadFrom: weapon at: 5)) isEmpty
]

{ #category : 'tests' }
CGTGExoticAssaultRiflesTest >> testAdaptiveInstinctsTracksZonesIndependentlyAndRefreshesActiveWindows [
	| weapon build |
	weapon := self generate: 'Chameleon'.
	build := CGGearSet equippedItems: {weapon}.
	1
		to: 29
		do: [ :each | 
			build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						facts: {#hitZone -> #head}
						at: 1) ].
	self
		assert: (self
				stat: 'Critical Hit Chance'
				base: 0
				source: weapon
				in: build)
		closeTo: 0.15.
	build
		receiveConfirmedEvent: (self
				hitFrom: weapon
				facts: {#hitZone -> #head}
				at: 2).
	self
		assert: (self
				stat: 'Critical Hit Chance'
				base: 0
				source: weapon
				in: build)
		closeTo: 0.35.
	1
		to: 64
		do: [ :each | 
			build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						facts: {#hitZone -> #body}
						at: 3) ].
	self
		assert: (self
				stat: 'Weapon Damage'
				base: 100
				source: weapon
				in: build)
		closeTo: 100.
	build
		receiveConfirmedEvent: (self
				hitFrom: weapon
				facts: {#hitZone -> #body}
				at: 4).
	1
		to: 20
		do: [ :each | 
			build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						facts: {#hitZone -> #leg}
						at: 5) ].
	self
		assert: (self
				stat: 'Weapon Damage'
				base: 100
				source: weapon
				in: build)
		closeTo: 190.
	self
		assert: (self
				stat: 'Reload Speed'
				base: 0
				source: weapon
				in: build)
		closeTo: 1.50.
	build
		receiveConfirmedEvent: (CGGameplayEvent
				confirmed: #weaponLeftCombat
				source: weapon
				target: nil
				at: 10).
	build advanceConfirmedTimeTo: 54.
	self
		assert: (self
				stat: 'Critical Hit Chance'
				base: 0
				source: weapon
				in: build)
		closeTo: 0.35.
	build advanceConfirmedTimeTo: 55.
	self
		assert: (self
				stat: 'Critical Hit Chance'
				base: 0
				source: weapon
				in: build)
		closeTo: 0.15.
	self
		assert: (self
				stat: 'Weapon Damage'
				base: 100
				source: weapon
				in: build)
		closeTo: 100
]

{ #category : 'tests' }
CGTGExoticAssaultRiflesTest >> testCaduceusUsesActualDamageAndTheSuppliedRecipients [
	| weapon build hit effects |
	weapon := self generate: 'Caduceus (PTS)'.
	build := CGGearSet equippedItems: {weapon}.
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						facts: {#critical -> true.
								#damage -> 0}
						at: 1)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						facts: {#critical -> false.
								#damage -> 200}
						at: 2)) isEmpty.
	hit := self
			hitFrom: weapon
			facts: {#critical -> true.
					#damage -> 2000.
					#attacker -> #wearer.
					#allyDistances
						-> {#ally -> 25.
								#wearer -> 0}}
			at: 3.
	effects := build receiveConfirmedEvent: hit.
	self assert: (effects collect: #target) asArray equals: #(#wearer #ally).
	effects
		do: [ :each | 
			self assert: each kind equals: #repairArmorPoints.
			self assert: each value closeTo: 30.
			self assert: each event identicalTo: hit ]
]

{ #category : 'tests' }
CGTGExoticAssaultRiflesTest >> testCapacitanceKeepsTheArmourCoreAndUsesItsOwnDecay [
	| weapon gadget build layout damageToArmour health context |
	weapon := self generate: 'Capacitor'.
	gadget := release
			generateItem: (catalog named: 'Test Turret' among: catalog items)
			atLevel: 40
			tier: CGItemTier highEnd
			using: (Random seed: 13)
			requests: #().
	build := CGGearSet
			equippedItems: {weapon.
					gadget}.
	layout := weapon item attributeLayout.
	damageToArmour := catalog named: 'Damage to Armour' among: catalog attributes.
	health := catalog named: 'Health Damage' among: catalog attributes.
	self
		assert: (layout majorSlots second hardMaximumFor: damageToArmour)
		equals: 0.12.
	self
		deny: (layout minorSlots first rules
				anySatisfy: [ :each | each attribute == damageToArmour ]).
	self
		assert: (layout minorSlots first rules anySatisfy: [ :each | each attribute == health ]).
	context := CGWeaponStatContext sourceItem: weapon recipient: #wearer.
	context gadgetTier: 6.
	self
		assert: (build
				calculateStat: (self statNamed: 'Weapon Damage')
				base: 100
				context: context) value
		closeTo: 145.
	1
		to: 45
		do: [ :each | 
			build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						facts: #()
						at: each) ].
	build advanceConfirmedTimeTo: 50.
	self
		assert: (self
				stat: 'Gadget Damage'
				base: 100
				source: gadget
				in: build)
		closeTo: 160.
	build advanceConfirmedTimeTo: 51.
	self
		assert: (self
				stat: 'Gadget Damage'
				base: 100
				source: gadget
				in: build)
		closeTo: 158.5.
	build
		receiveConfirmedEvent: (self
				hitFrom: weapon
				facts: #()
				at: 51).
	self
		assert: (self
				stat: 'Gadget Damage'
				base: 100
				source: gadget
				in: build)
		closeTo: 160
]

{ #category : 'tests' }
CGTGExoticAssaultRiflesTest >> testExoticDefinitionsGeneratePinnedTalentsAndLockedFittings [
	#(#('Chameleon' 'Adaptive Instincts' 30 50) #('Caduceus (PTS)' 'Caduceus' 30 50) #('St. Elmo''s Engine' 'Actum Est' 40 70) #('Capacitor' 'Capacitance' 30 41))
		do: [ :profile | 
			| weapon build |
			weapon := self generate: profile first.
			build := CGGearSet equippedItems: {weapon}.
			self assert: weapon item allowedTiers equals: {CGItemTier exotic}.
			self
				assert: weapon talents first
				identicalTo: (catalog named: profile second among: catalog talents).
			self assert: weapon sockets size equals: 4.
			self
				assert: (weapon sockets
						allSatisfy: [ :socket | 
							socket isLocked
								and: [ (weapon factoryFittingAt: socket) modDefinition == socket fixedMod ] ]).
			self
				assert: (self
						stat: 'Magazine Capacity'
						base: profile third
						source: weapon
						in: build)
				closeTo: profile fourth ]
]
