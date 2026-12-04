"
Verifies named mask, glove and kneepad slot layouts and executable effects.
"
Class {
	#name : 'CGTGNamedWearableGearTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'fixtures' }
CGTGNamedWearableGearTest >> instanceNamed: aLabel in: aCatalog [
	^ (self itemNamed: aLabel in: aCatalog)
		newInstanceUsing: (Random seed: 19)
		requests: #()
]

{ #category : 'fixtures' }
CGTGNamedWearableGearTest >> itemNamed: aLabel in: aCatalog [
	^ aCatalog named: aLabel among: aCatalog items
]

{ #category : 'fixtures' }
CGTGNamedWearableGearTest >> stat: aLabel base: base in: aBuild catalog: aCatalog context: aContext [
	| attribute |
	attribute := aCatalog named: aLabel among: aCatalog attributes.
	^ (aBuild
		calculateStat: (aCatalog statRuleFor: attribute)
		base: base
		context: aContext) value
]

{ #category : 'tests' }
CGTGNamedWearableGearTest >> testBewilderedKeepsTheTotalAndExcludesArmorPlates [
	| catalog weapon outsider build allocate event redirect |
	catalog := ThatGameCatalog buildCatalog.
	weapon := self instanceNamed: 'ACR' in: catalog.
	outsider := self instanceNamed: 'ACR' in: catalog.
	build := CGGearSet
			equippedItems: {weapon.
					self instanceNamed: 'Turmoil' in: catalog}
			confirmedAt: 0.
	allocate := [ :source :layer :enemies :time | 
		CGWeaponDamageAllocationEvent
			confirmedFrom: source
			target: #primaryEnemy
			damage: 101
			layer: layer
			nearbyEnemies: enemies
			at: time ].
	self
		assert: (build
				receiveConfirmedEvent: (allocate
						value: weapon
						value: #armorPlate
						value: {#near -> 1}
						value: 1)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (allocate
						value: weapon
						value: #health
						value: {#distant -> 30.1}
						value: 2)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (allocate
						value: outsider
						value: #armor
						value: {#near -> 1}
						value: 3)) isEmpty.
	event := allocate
			value: weapon
			value: #armor
			value: {#primaryEnemy -> 0.
					#distant -> 31.
					#boundary -> 30.
					#near -> 2}
			value: 4.
	redirect := (build receiveConfirmedEvent: event) first.
	self assert: redirect event identicalTo: event.
	self assert: redirect originalTarget identicalTo: #primaryEnemy.
	self assert: redirect target identicalTo: #boundary.
	self assert: redirect damageToOriginalTarget equals: 101 / 2.
	self assert: redirect damageToOtherTarget equals: 101 / 2.
	self
		assert: redirect damageToOriginalTarget + redirect damageToOtherTarget
		equals: 101.
	self assert: (build receiveConfirmedEvent: (redirect confirmedAt: 4)) isEmpty.
	self
		should: [ build receiveConfirmedEvent: (redirect confirmedAt: 5) ]
		raise: Error
]

{ #category : 'tests' }
CGTGNamedWearableGearTest >> testChillOutFitsTwoIndependentModsUsingTheExistingLimits [
	| catalog mask modDefinition first second build context |
	catalog := ThatGameCatalog buildCatalog.
	mask := self instanceNamed: 'Chill Out' in: catalog.
	modDefinition := catalog named: 'Gadget Duration' among: catalog modifications.
	first := modDefinition newInstanceUsing: (Random seed: 25) requests: #().
	second := modDefinition newInstanceUsing: (Random seed: 25) requests: #().
	self
		assert: mask sockets first interface
		identicalTo: mask sockets second interface.
	self deny: mask sockets first identicalTo: mask sockets second.
	mask fit: first in: mask sockets first.
	self should: [ mask fit: first in: mask sockets second ] raise: Error.
	mask fit: second in: mask sockets second.
	build := CGGearSet equippedItems: {mask} confirmedAt: 0.
	context := CGStatContext sourceItem: nil recipient: #wearer.
	self
		assert: (self
				stat: 'Gadget Duration'
				base: 100
				in: build
				catalog: catalog
				context: context)
		closeTo: 100 * (1 + (2 * first attributeValues first magnitude))
]

{ #category : 'tests' }
CGTGNamedWearableGearTest >> testFlurryEmitsConfirmedSnowfallWithoutReapplyingIt [
	| catalog build original effect snow |
	catalog := ThatGameCatalog buildCatalog.
	build := CGGearSet
			equippedItems: {self instanceNamed: 'Snow Machine' in: catalog}
			confirmedAt: 0.
	original := CGStatusAppliedEvent
			confirmed: #shock
			from: #wearer
			target: #enemy
			enemy: true
			combatMode: #pve
			at: 1
			cause: nil.
	effect := (build receiveConfirmedEvent: original) first.
	self assert: effect event identicalTo: original.
	self assert: effect target identicalTo: #enemy.
	self assert: effect value identicalTo: #snowfall.
	self assert: effect durationSeconds isNil.
	snow := CGStatusAppliedEvent
			confirmed: #snowfall
			from: #wearer
			target: #enemy
			enemy: true
			combatMode: #pve
			at: 2
			cause: effect.
	self assert: (build receiveConfirmedEvent: snow) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (CGStatusAppliedEvent
						confirmed: #shock
						from: #wearer
						target: #ally
						enemy: false
						combatMode: #pve
						at: 3
						cause: nil)) isEmpty
]

{ #category : 'tests' }
CGTGNamedWearableGearTest >> testNamedBonusesUseCorrectUnitsAndTargetConditions [
	| catalog context build source |
	catalog := ThatGameCatalog buildCatalog.
	source := self instanceNamed: 'ACR' in: catalog.
	context := CGWeaponStatContext sourceItem: source recipient: #enemy.
	#(#('Visionario' 'Optimal Range' 100 150) #('Motherly Love' 'Gadget Health' 100 125) #('Deathgrips' 'Armour on Kill' 0 0.10) #('Emperor’s Guard' 'Armour Regeneration Rate' 0 0.01) #('Cloak' 'Threat' 100 50))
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
						context: context)
				closeTo: row fourth ].
	build := CGGearSet
			equippedItems: {self instanceNamed: 'Contractor’s Gloves' in: catalog}
			confirmedAt: 0.
	context damageLayer: #health.
	self
		assert: (self
				stat: 'Damage to Armour'
				base: 0
				in: build
				catalog: catalog
				context: context)
		equals: 0.
	context damageLayer: #armor.
	self
		assert: (self
				stat: 'Damage to Armour'
				base: 0
				in: build
				catalog: catalog
				context: context)
		closeTo: 0.08.
	build := CGGearSet
			equippedItems: {self instanceNamed: 'The Hollow Man' in: catalog}
			confirmedAt: 0.
	self
		assert: (self
				stat: 'Health Damage'
				base: 0
				in: build
				catalog: catalog
				context: context)
		equals: 0.
	context damageLayer: #health.
	self
		assert: (self
				stat: 'Health Damage'
				base: 0
				in: build
				catalog: catalog
				context: context)
		closeTo: 0.14.
	build := CGGearSet
			equippedItems: {self instanceNamed: 'Fox’s Prayer' in: catalog}
			confirmedAt: 0.
	self
		assert: (self
				stat: 'Damage to Targets Out of Cover'
				base: 0
				in: build
				catalog: catalog
				context: context)
		equals: 0.
	context targetInCover: false.
	self
		assert: (self
				stat: 'Damage to Targets Out of Cover'
				base: 0
				in: build
				catalog: catalog
				context: context)
		closeTo: 0.08.
	context targetInCover: true.
	self
		assert: (self
				stat: 'Damage to Targets Out of Cover'
				base: 0
				in: build
				catalog: catalog
				context: context)
		equals: 0
]

{ #category : 'tests' }
CGTGNamedWearableGearTest >> testNamedWearablesRetainTheAuthoredMinorAndSocketCounts [
	| catalog |
	catalog := ThatGameCatalog buildCatalog.
	#(#('Punch Drunk' 'Mask' 2 1) #('Nightwatcher' 'Mask' 2 1) #('Chill Out' 'Mask' 1 2) #('Visionario' 'Mask' 2 1) #('The Hollow Man' 'Mask' 2 1) #('Deathgrips' 'Gloves' 2 0) #('Contractor’s Gloves' 'Gloves' 2 0) #('Motherly Love' 'Gloves' 2 0) #('Eagles Grasp' 'Gloves' 2 0) #('Firm Handshake' 'Gloves' 2 0) #('Fox’s Prayer' 'Kneepads' 2 0) #('Snow Machine' 'Kneepads' 3 0) #('Turmoil' 'Kneepads' 2 0) #('Emperor’s Guard' 'Kneepads' 2 0) #('Grease' 'Kneepads' 2 0) #('Cloak' 'Kneepads' 2 0))
		do: [ :row | 
			| item instance |
			item := self itemNamed: row first in: catalog.
			instance := item newInstanceUsing: (Random seed: 19) requests: #().
			self assert: instance type label equals: row second.
			self assert: item allowedTiers asArray equals: CGItemTier progressionTiers.
			self assert: instance minorAttributeRolls size equals: row third.
			self assert: instance sockets size equals: row fourth.
			item attributeLayout minorSlots
				with: instance minorAttributeRolls
				do: [ :slot :roll | 
					self assert: roll slot identicalTo: slot.
					slot presetValue
						ifNotNil: [ :preset | self assert: roll value identicalTo: preset ] ] ].
	#('Turmoil' 'Cloak')
		do: [ :name | 
			| item rolled |
			item := self instanceNamed: name in: catalog.
			rolled := item majorAttributeRolls first.
			self
				assert: rolled value
				identicalTo: item item attributeLayout majorSlots first presetValue.
			self assert: rolled value magnitude equals: 0.15 ]
]

{ #category : 'tests' }
CGTGNamedWearableGearTest >> testNightwatcherChangesOnlyTheScannerPulseCooldown [
	| catalog mask scanner remote build scannerHaste remoteHaste start |
	catalog := ThatGameCatalog buildCatalog.
	mask := self instanceNamed: 'Nightwatcher' in: catalog.
	scanner := self instanceNamed: 'Scanner Pulse' in: catalog.
	remote := self instanceNamed: 'Remote Pulse' in: catalog.
	build := CGGearSet
			equippedItems: {mask.
					scanner.
					remote}
			confirmedAt: 0.
	scannerHaste := self
			stat: 'Gadget Haste'
			base: 0
			in: build
			catalog: catalog
			context: (CGStatContext sourceItem: scanner recipient: #wearer).
	remoteHaste := self
			stat: 'Gadget Haste'
			base: 0
			in: build
			catalog: catalog
			context: (CGStatContext sourceItem: remote recipient: #wearer).
	self assert: scannerHaste closeTo: remoteHaste + 1.
	start := scanner item cooldownDuration max: remote item cooldownDuration.
	build
		receiveConfirmedEvent: (CGGadgetCooldownStartedEvent
				confirmedFor: scanner
				tier: 0
				haste: scannerHaste
				at: start).
	build
		receiveConfirmedEvent: (CGGadgetCooldownStartedEvent
				confirmedFor: remote
				tier: 0
				haste: remoteHaste
				at: start).
	self
		assert: (build gadgetCooldownRemainingFor: scanner)
		closeTo: scanner item cooldownDuration / (1 + scannerHaste).
	self
		assert: (build gadgetCooldownRemainingFor: remote)
		closeTo: remote item cooldownDuration / (1 + remoteHaste)
]

{ #category : 'tests' }
CGTGNamedWearableGearTest >> testPresetMinorExclusionsAndGreaseDuplicatesUseTheSamePool [
	| catalog pool grease slot status instance |
	catalog := ThatGameCatalog buildCatalog.
	pool := catalog named: 'Gear Minor Attributes' among: catalog pools.
	#(#('Punch Drunk' 'Headshot Damage' 0.20) #('Eagles Grasp' 'Weapon Handling' 0.15) #('Firm Handshake' 'Status Effects' 0.16))
		do: [ :row | 
			| slots attribute |
			slots := (self itemNamed: row first in: catalog) attributeLayout minorSlots.
			attribute := catalog named: row second among: catalog attributes.
			self assert: slots first presetValue attribute identicalTo: attribute.
			self assert: slots first presetValue magnitude equals: row third.
			self assert: slots second attributePool identicalTo: pool.
			self
				deny: (slots second rules anySatisfy: [ :limit | limit attribute == attribute ]) ].
	grease := self itemNamed: 'Grease' in: catalog.
	slot := grease attributeLayout minorSlots second.
	status := catalog named: 'Status Effects' among: catalog attributes.
	instance := grease
			newInstanceUsing: (Random seed: 19)
			requests: {CGAttributeRollRequest
						slot: slot
						attribute: status
						minimum: 0.10
						maximum: 0.10}.
	self
		assert: (instance minorAttributeRolls collect: [ :roll | roll value magnitude ]) asArray
		equals: #(0.16 0.10).
	self
		assert: (instance minorAttributeRolls
				allSatisfy: [ :roll | roll value attribute == status ])
]
