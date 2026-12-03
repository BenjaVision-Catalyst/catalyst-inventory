Class {
	#name : 'CGTGOrtizReficereTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGOrtizReficereTest >> gadget: label in: catalog [
	^ (catalog named: label among: catalog items)
		newInstanceUsing: (Random seed: 67)
		requests: #()
]

{ #category : 'support' }
CGTGOrtizReficereTest >> hazardFor: recipient using: effects at: time mode: mode in: build catalog: catalog [
	| attribute context |
	attribute := catalog named: 'Hazard Protection' among: catalog attributes.
	context := CGStatContext sourceItem: nil recipient: recipient.
	context combatMode: mode.
	^ (build
		calculateStat: (catalog statRuleFor: attribute)
		base: 0
		context: context
		applyingShotEffects: #()
		applyingTimedEffects: effects
		at: time) value
]

{ #category : 'support' }
CGTGOrtizReficereTest >> healFrom: gadget to: actor allied: isAlly at: time mode: mode [
	^ CGActorRepairedEvent
		confirmedFrom: gadget
		to: actor
		amount: 100
		allied: isAlly
		tier: 4
		combatMode: mode
		at: time
]

{ #category : 'support' }
CGTGOrtizReficereTest >> pieces: suffixes in: catalog [
	^ suffixes
		collect: [ :suffix | 
			(catalog named: 'Ortiz: Reficere ' , suffix among: catalog items)
				newInstanceAtLevel: 100
				tier: CGItemTier gearSet
				using: (Random seed: 67)
				requests: #() ]
]

{ #category : 'support' }
CGTGOrtizReficereTest >> stat: label base: amount for: source mode: mode in: build catalog: catalog [
	| attribute context |
	attribute := catalog named: label among: catalog attributes.
	context := CGStatContext sourceItem: source recipient: #wearer.
	context combatMode: mode.
	^ (build
		calculateStat: (catalog statRuleFor: attribute)
		base: amount
		context: context) value
]

{ #category : 'tests' }
CGTGOrtizReficereTest >> testHealingVariantsUseReficereModifiersAndNonHealingHiveDoesNot [
	| catalog kit restorative stinger build |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Vest' 'Gloves' 'Kneepads') in: catalog.
	restorative := #('Restorer Hive' 'Reinforcer Chem Launcher' 'Mender Seeker' 'Fixer Drone' 'Healing Trap')
			collect: [ :name | self gadget: name in: catalog ].
	stinger := self gadget: 'Stinger Hive' in: catalog.
	build := CGGearSet equippedItems: kit confirmedAt: 0.
	build
		selectSpecialization: (catalog named: 'Survivalist' among: catalog specializations)
		confirmedAt: 0.
	build equippedItems: kit , restorative , {stinger} confirmedAt: 0.
	restorative
		do: [ :gadget | 
			self
				assert: ((self
						stat: 'Gadget Range'
						base: 20
						for: gadget
						mode: #pve
						in: build
						catalog: catalog) closeTo: 5).
			self
				assert: ((self
						stat: 'Gadget Duration'
						base: 20
						for: gadget
						mode: #pve
						in: build
						catalog: catalog) closeTo: 5.4).
			self
				assert: ((self
						stat: 'Gadget Repair'
						base: 100
						for: gadget
						mode: #pve
						in: build
						catalog: catalog) closeTo: 420).
			self
				assert: ((self
						stat: 'Gadget Repair'
						base: 100
						for: gadget
						mode: #pvp
						in: build
						catalog: catalog) closeTo: 369.6) ].
	self
		assert: ((self
				stat: 'Gadget Duration'
				base: 20
				for: stinger
				mode: #pve
				in: build
				catalog: catalog) closeTo: 21.6).
	self
		assert: ((self
				stat: 'Gadget Repair'
				base: 100
				for: stinger
				mode: #pve
				in: build
				catalog: catalog) closeTo: 168).
	self
		assert: ((self
				stat: 'Gadget Efficiency'
				base: 0
				for: restorative first
				mode: #pve
				in: build
				catalog: catalog) closeTo: 0.08)
]

{ #category : 'tests' }
CGTGOrtizReficereTest >> testProtectionUsesActualAllyHealingAndIndependentCooldowns [
	| catalog kit hive stinger wearer ally event first second |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Gloves' 'Kneepads' 'Backpack') in: catalog.
	hive := self gadget: 'Restorer Hive' in: catalog.
	stinger := self gadget: 'Stinger Hive' in: catalog.
	wearer := CGGearSet
			equippedItems: kit
					, {hive.
							stinger}
			confirmedAt: 0.
	ally := CGGearSet equippedItems: #() confirmedAt: 0.
	self
		assert: (wearer
				receiveConfirmedEvent: (self
						healFrom: hive
						to: #wearer
						allied: false
						at: 1
						mode: #pve)) isEmpty.
	self
		assert: (wearer
				receiveConfirmedEvent: (self
						healFrom: stinger
						to: #a
						allied: true
						at: 2
						mode: #pve)) isEmpty.
	event := self
			healFrom: hive
			to: #a
			allied: true
			at: 3
			mode: #pve.
	first := (wearer receiveConfirmedEvent: event) first.
	self assert: first event identicalTo: event.
	self assert: first target identicalTo: #a.
	self assert: first expiresAt equals: 13.
	second := (wearer
			receiveConfirmedEvent: (self
					healFrom: hive
					to: #b
					allied: true
					at: 4
					mode: #pve)) first.
	self assert: second target identicalTo: #b.
	self
		assert: ((self
				hazardFor: #a
				using: {first.
						second}
				at: 12
				mode: #pve
				in: ally
				catalog: catalog) closeTo: 0.30).
	self
		assert: ((self
				hazardFor: #a
				using: {first.
						second}
				at: 13
				mode: #pve
				in: ally
				catalog: catalog) closeTo: 0).
	self
		assert: ((self
				hazardFor: #b
				using: {first.
						second}
				at: 13
				mode: #pve
				in: ally
				catalog: catalog) closeTo: 0.30).
	self
		assert: (wearer
				receiveConfirmedEvent: (self
						healFrom: hive
						to: #a
						allied: true
						at: 12
						mode: #pve)) isEmpty.
	self
		assert: (wearer
				receiveConfirmedEvent: (self
						healFrom: hive
						to: #a
						allied: true
						at: 13
						mode: #pve)) first expiresAt
		equals: 23
]

{ #category : 'tests' }
CGTGOrtizReficereTest >> testPvpUsesDampenersAndItsOwnProtectionDuration [
	| catalog kit hive build ally protection |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Gloves' 'Kneepads' 'Backpack') in: catalog.
	hive := self gadget: 'Restorer Hive' in: catalog.
	build := CGGearSet equippedItems: kit , {hive} confirmedAt: 0.
	ally := CGGearSet equippedItems: #() confirmedAt: 0.
	self
		assert: ((self
				stat: 'Gadget Range'
				base: 20
				for: hive
				mode: #pve
				in: build
				catalog: catalog) closeTo: 15).
	self
		assert: ((self
				stat: 'Gadget Range'
				base: 20
				for: hive
				mode: #pvp
				in: build
				catalog: catalog) closeTo: 12).
	self
		assert: ((self
				stat: 'Gadget Repair'
				base: 100
				for: hive
				mode: #pvp
				in: build
				catalog: catalog) closeTo: 302.4).
	protection := (build
			receiveConfirmedEvent: (self
					healFrom: hive
					to: #a
					allied: true
					at: 1
					mode: #pvp)) first.
	self assert: protection expiresAt equals: 19.
	self
		assert: ((self
				hazardFor: #a
				using: {protection}
				at: 18
				mode: #pvp
				in: ally
				catalog: catalog) closeTo: 0.20).
	self
		assert: ((self
				hazardFor: #a
				using: {protection}
				at: 18
				mode: #pve
				in: ally
				catalog: catalog) closeTo: 0).
	self
		assert: (build
				receiveConfirmedEvent: (self
						healFrom: hive
						to: #a
						allied: true
						at: 18
						mode: #pvp)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						healFrom: hive
						to: #a
						allied: true
						at: 19
						mode: #pvp)) first expiresAt
		equals: 37
]
