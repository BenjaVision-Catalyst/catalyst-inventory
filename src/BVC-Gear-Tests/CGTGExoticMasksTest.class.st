Class {
	#name : 'CGTGExoticMasksTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'helpers' }
CGTGExoticMasksTest >> assertStat: aLabel equals: expected in: aBuild catalog: aCatalog from: anItem [
	| actual |
	actual := self
			stat: aLabel
			base: 0
			in: aBuild
			catalog: aCatalog
			context: (CGStatContext sourceItem: anItem recipient: #wearer).
	self
		assert: (actual closeTo: expected)
		description: [ aLabel , ' expected ' , expected printString , ', received '
				, actual printString ]
]

{ #category : 'helpers' }
CGTGExoticMasksTest >> attributeNamed: aLabel in: aCatalog [
	^ aCatalog named: aLabel among: aCatalog attributes
]

{ #category : 'helpers' }
CGTGExoticMasksTest >> criticalHitFrom: aWeapon at: time [
	^ CGWeaponHitEvent
		confirmedFrom: aWeapon
		target: #enemy
		at: time
		facts: {#critical -> true}
]

{ #category : 'helpers' }
CGTGExoticMasksTest >> instanceNamed: aLabel in: aCatalog [
	^ (aCatalog named: aLabel among: aCatalog items)
		newInstanceUsing: (Random seed: 23)
		requests: #()
]

{ #category : 'helpers' }
CGTGExoticMasksTest >> only: aCollection [
	self assert: aCollection size equals: 1.
	^ aCollection first
]

{ #category : 'helpers' }
CGTGExoticMasksTest >> packHitFrom: aWeapon wearer: wearer distance: distance at: time [
	^ CGWeaponHitEvent
		confirmedFrom: aWeapon
		target: #enemy
		at: time
		facts: {#attacker -> wearer.
				#distanceMetres -> distance.
				#allyDistances -> {#ally -> 20}}
]

{ #category : 'helpers' }
CGTGExoticMasksTest >> stat: aLabel base: aBase in: aBuild catalog: aCatalog context: aContext [
	^ (aBuild
		calculateStat: (aCatalog
				statRuleFor: (self attributeNamed: aLabel in: aCatalog))
		base: aBase
		context: aContext) value
]

{ #category : 'helpers' }
CGTGExoticMasksTest >> teamStat: aLabel effects: effects in: aBuild catalog: aCatalog [
	^ (aBuild
		calculateStat: (aCatalog
				statRuleFor: (self attributeNamed: aLabel in: aCatalog))
		base: 0
		context: (CGStatContext sourceItem: nil recipient: #ally)
		applyingTimedEffects: effects) value
]

{ #category : 'tests' }
CGTGExoticMasksTest >> testAbridgedDisablesTheGrantInPvpAndClearsItsState [
	| catalog primary secondary build |
	catalog := ThatGameCatalog buildCatalog.
	primary := self
			weaponNamed: 'ACR'
			talent: 'Steady Handed'
			in: catalog.
	secondary := self
			weaponNamed: 'Police M4'
			talent: 'Fast Hands'
			in: catalog.
	build := self
			tinkererBuildWithPrimary: primary
			secondary: secondary
			in: catalog.
	build receiveConfirmedEvent: (self criticalHitFrom: primary at: 1).
	self
		assertStat: 'Reload Speed'
		equals: 0.03
		in: build
		catalog: catalog
		from: primary.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 2).
	self assert: build activeRuleGrants isEmpty.
	self assert: (build activeRuleGrantsInCombatMode: #pve) size equals: 1.
	build receiveConfirmedEvent: (self criticalHitFrom: primary at: 3).
	build receiveConfirmedEvent: (self criticalHitFrom: secondary at: 4).
	self
		assertStat: 'Reload Speed'
		equals: 0
		in: build
		catalog: catalog
		from: primary.
	self
		assertStat: 'Reload Speed'
		equals: 0.03
		in: build
		catalog: catalog
		from: secondary.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pve at: 5).
	self
		assertStat: 'Reload Speed'
		equals: 0
		in: build
		catalog: catalog
		from: primary.
	build receiveConfirmedEvent: (self criticalHitFrom: primary at: 6).
	self
		assertStat: 'Reload Speed'
		equals: 0.03
		in: build
		catalog: catalog
		from: primary.
	self
		assertStat: 'Reload Speed'
		equals: 0.03
		in: build
		catalog: catalog
		from: secondary
]

{ #category : 'tests' }
CGTGExoticMasksTest >> testAbridgedIssuesPveEffectsWithTheirModeAndRejectsPvpConfirmation [
	| catalog primary secondary build hit grant issued |
	catalog := ThatGameCatalog buildCatalog.
	primary := self
			weaponNamed: 'ACR'
			talent: 'Steady Handed'
			in: catalog.
	secondary := self
			weaponNamed: 'Police M4'
			talent: 'Ignited'
			in: catalog.
	build := self
			tinkererBuildWithPrimary: primary
			secondary: secondary
			in: catalog.
	1
		to: 4
		do: [ :time | 
			hit := CGWeaponHitEvent
					confirmedFrom: primary
					target: #enemy
					at: time
					facts: {#defeatedTarget -> true}.
			self assert: (build receiveConfirmedEvent: hit) isEmpty ].
	hit := CGWeaponHitEvent
			confirmedFrom: primary
			target: #enemy
			at: 5
			facts: #().
	grant := self only: (build receiveConfirmedEvent: hit).
	self assert: grant kind identicalTo: #applyStatus.
	self assert: grant value identicalTo: #burn.
	self assert: grant origin identicalTo: primary.
	self assert: grant combatMode identicalTo: #pve.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 6).
	issued := CGStatusAppliedEvent
			confirmed: #burn
			from: primary
			target: #enemy
			enemy: true
			combatMode: #pvp
			at: 7
			cause: grant.
	self should: [ build receiveConfirmedEvent: issued ] raise: Error.
	self assert: build confirmedServerTime equals: 6.
	self assert: build confirmedCombatMode identicalTo: #pvp
]

{ #category : 'tests' }
CGTGExoticMasksTest >> testAbridgedKeepsGrantedAndNativeWeaponStateSeparate [
	| catalog mask primary secondary replacement primarySlot secondarySlot maskSlot build |
	catalog := ThatGameCatalog buildCatalog.
	mask := self instanceNamed: 'Tinkerer' in: catalog.
	primary := self
			weaponNamed: 'ACR'
			talent: 'Steady Handed'
			in: catalog.
	secondary := self
			weaponNamed: 'Police M4'
			talent: 'Fast Hands'
			in: catalog.
	replacement := self
			weaponNamed: 'Carbine 7'
			talent: 'Fast Hands'
			in: catalog.
	primarySlot := CGEquipmentSlot primary.
	secondarySlot := CGEquipmentSlot secondary.
	maskSlot := CGEquipmentSlot accepting: CGGearType allowedTypes: {mask type}.
	build := CGGearSet
			equipmentSlots: {primarySlot.
					secondarySlot.
					maskSlot}.
	build
		equip: primary
		in: primarySlot
		confirmedAt: 0.
	build
		equip: secondary
		in: secondarySlot
		confirmedAt: 0.
	build
		equip: mask
		in: maskSlot
		confirmedAt: 0.
	self assert: (self only: build activeRuleGrants) recipient identicalTo: primary.
	build receiveConfirmedEvent: (self criticalHitFrom: primary at: 1).
	self
		assertStat: 'Reload Speed'
		equals: 0.03
		in: build
		catalog: catalog
		from: primary.
	self
		assertStat: 'Reload Speed'
		equals: 0
		in: build
		catalog: catalog
		from: secondary.
	build receiveConfirmedEvent: (self criticalHitFrom: secondary at: 2).
	build receiveConfirmedEvent: (self criticalHitFrom: secondary at: 3).
	self
		assertStat: 'Reload Speed'
		equals: 0.03
		in: build
		catalog: catalog
		from: primary.
	self
		assertStat: 'Reload Speed'
		equals: 0.06
		in: build
		catalog: catalog
		from: secondary.
	build
		equip: replacement
		in: secondarySlot
		confirmedAt: 4.
	self
		assertStat: 'Reload Speed'
		equals: 0
		in: build
		catalog: catalog
		from: primary.
	build receiveConfirmedEvent: (self criticalHitFrom: primary at: 5).
	self
		assertStat: 'Reload Speed'
		equals: 0.03
		in: build
		catalog: catalog
		from: primary.
	build unequipAt: maskSlot confirmedAt: 6.
	build
		equip: mask
		in: maskSlot
		confirmedAt: 7.
	self
		assertStat: 'Reload Speed'
		equals: 0
		in: build
		catalog: catalog
		from: primary
]

{ #category : 'tests' }
CGTGExoticMasksTest >> testAbridgedRejectsNamedExoticMismatchedDuplicateAndSwapTalents [
	| catalog mask primary primarySlot secondarySlot maskSlot build secondaries |
	catalog := ThatGameCatalog buildCatalog.
	mask := self instanceNamed: 'Tinkerer' in: catalog.
	primary := self
			weaponNamed: 'ACR'
			talent: 'Steady Handed'
			in: catalog.
	primarySlot := CGEquipmentSlot primary.
	secondarySlot := CGEquipmentSlot secondary.
	maskSlot := CGEquipmentSlot accepting: CGGearType allowedTypes: {mask type}.
	build := CGGearSet
			equipmentSlots: {primarySlot.
					secondarySlot.
					maskSlot}.
	build
		equip: primary
		in: primarySlot
		confirmedAt: 0.
	build
		equip: mask
		in: maskSlot
		confirmedAt: 0.
	secondaries := {self instanceNamed: 'Kingbreaker' in: catalog.
			self instanceNamed: 'St. Elmo''s Engine' in: catalog.
			self
				weaponNamed: 'ACR SS'
				talent: 'Ranger'
				in: catalog.
			self
				weaponNamed: 'Police M4'
				talent: 'Steady Handed'
				in: catalog.
			self
				weaponNamed: 'Police M4'
				talent: 'Back and Forth'
				in: catalog}.
	secondaries
		withIndexDo: [ :weapon :index | 
			build
				equip: weapon
				in: secondarySlot
				confirmedAt: index.
			self assert: build activeRuleGrants isEmpty ]
]

{ #category : 'tests' }
CGTGExoticMasksTest >> testCatharsisUsesPvpStackValuesAndHealingCloud [
	| catalog mask build context effects cloud |
	catalog := ThatGameCatalog buildCatalog.
	mask := self instanceNamed: 'Catharsis' in: catalog.
	build := CGGearSet equippedItems: {mask}.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 0).
	context := CGStatContext sourceItem: nil recipient: #wearer.
	1
		to: 30
		do: [ :time | 
			effects := build
					receiveConfirmedEvent: (CGWearerDamagedEvent
							confirmedFor: #wearer
							amount: 4
							from: #enemy
							at: time).
			self assert: (self only: effects) value equals: time ].
	self
		assert: ((self
				stat: 'Weapon Damage'
				base: 100
				in: build
				catalog: catalog
				context: context) closeTo: 130).
	effects := build
			receiveConfirmedEvent: (CGWearerDamagedEvent
					confirmedFor: #wearer
					amount: 4
					from: #enemy
					at: 31).
	cloud := effects last.
	self assert: cloud armorFraction equals: 0.04.
	self assert: cloud durationSeconds equals: 14.
	self
		assert: (self
				stat: 'Weapon Damage'
				base: 100
				in: build
				catalog: catalog
				context: context)
		equals: 100
]

{ #category : 'tests' }
CGTGExoticMasksTest >> testChemicalAgentUsesConfirmedStatusExposureAndReactsAtTheCap [
	| catalog mask weapon build exposure effects defeat neutral |
	catalog := ThatGameCatalog buildCatalog.
	mask := self instanceNamed: 'Catalyst' in: catalog.
	weapon := self
			weaponNamed: 'ACR'
			talent: 'Steady Handed'
			in: catalog.
	build := CGGearSet
			equippedItems: {mask.
					weapon}.
	exposure := CGStatusExposureEvent
			confirmedFor: #wearer
			statuses: #(burn)
			enemies: {#near
						-> {25.
								#(shock)}.
					#outside
						-> {25.001.
								#(burn)}.
					#foam
						-> {1.
								#(foam)}}
			at: 0.
	effects := build receiveConfirmedEvent: exposure.
	self assert: (self only: effects) kind identicalTo: #preserveAimWhileBurning.
	self assert: (self only: effects) value.
	self assert: (self only: (build receiveConfirmedTimeTickAt: 3)) value equals: 9.
	self
		assert: (self only: (build receiveConfirmedTimeTickAt: 4)) value
		equals: 12.
	defeat := CGWeaponHitEvent
			confirmedFrom: weapon
			target: #enemy
			at: 4.5
			facts: {#defeatedTarget -> true.
					#targetStatusAffected -> true}.
	effects := build receiveConfirmedEvent: defeat.
	self assert: (self only: effects) armorFraction equals: 0.25.
	self assert: (self only: effects) durationSeconds equals: 5.
	self assert: (self only: effects) event identicalTo: defeat.
	self
		assertStat: 'Reload Speed'
		equals: 0.20
		in: build
		catalog: catalog
		from: weapon.
	neutral := CGStatusExposureEvent
			confirmedFor: #wearer
			statuses: #(foam)
			enemies: #()
			at: 5.
	effects := build receiveConfirmedEvent: neutral.
	self assert: (self only: effects) kind identicalTo: #preserveAimWhileBurning.
	self deny: (self only: effects) value.
	self assert: (build receiveConfirmedTimeTickAt: 10) isEmpty.
	self
		assertStat: 'Reload Speed'
		equals: 0
		in: build
		catalog: catalog
		from: weapon.
	self
		assert: (self only: (build receiveConfirmedTimeTickAt: 11)) value
		equals: 11.
	self assert: (build receiveConfirmedTimeTickAt: 11) isEmpty.
	self
		assert: (self only: (build receiveConfirmedTimeTickAt: 22)) value
		equals: 0
]

{ #category : 'tests' }
CGTGExoticMasksTest >> testChemicalAgentUsesPvpCatalysisAndFourSecondReactant [
	| catalog mask weapon build context baselineStatus baselineDamage exposure defeat effect |
	catalog := ThatGameCatalog buildCatalog.
	mask := self instanceNamed: 'Catalyst' in: catalog.
	weapon := self
			weaponNamed: 'ACR'
			talent: 'Steady Handed'
			in: catalog.
	build := CGGearSet
			equippedItems: {mask.
					weapon}.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 0).
	context := CGStatContext sourceItem: nil recipient: #wearer.
	baselineStatus := self
			stat: 'Status Effects'
			base: 0
			in: build
			catalog: catalog
			context: context.
	baselineDamage := self
			stat: 'Weapon Damage'
			base: 100
			in: build
			catalog: catalog
			context: context.
	exposure := CGStatusExposureEvent
			confirmedFor: #wearer
			statuses: #(burn)
			enemies: {#near
						-> {25.
								#(shock)}}
			at: 0.
	build receiveConfirmedEvent: exposure.
	self
		assert: (self only: (build receiveConfirmedTimeTickAt: 4)) value
		equals: 12.
	self
		assert: ((self
				stat: 'Status Effects'
				base: 0
				in: build
				catalog: catalog
				context: context) closeTo: baselineStatus + 0.096).
	self
		assert: ((self
				stat: 'Weapon Damage'
				base: 100
				in: build
				catalog: catalog
				context: context) closeTo: baselineDamage + 14.4).
	defeat := CGWeaponHitEvent
			confirmedFrom: weapon
			target: #enemy
			at: 4.5
			facts: {#defeatedTarget -> true.
					#targetStatusAffected -> true}.
	effect := self only: (build receiveConfirmedEvent: defeat).
	self assert: effect armorFraction equals: 0.20.
	self assert: effect durationSeconds equals: 4.
	self
		assertStat: 'Reload Speed'
		equals: 0.20
		in: build
		catalog: catalog
		from: weapon.
	build receiveConfirmedTimeTickAt: 8.5.
	self
		assertStat: 'Reload Speed'
		equals: 0
		in: build
		catalog: catalog
		from: weapon
]

{ #category : 'tests' }
CGTGExoticMasksTest >> testExoticMasksGenerateTheirFixedTalentsAndSockets [
	| catalog type definitions exotic |
	catalog := ThatGameCatalog buildCatalog.
	type := catalog named: 'Mask' among: catalog itemTypes.
	exotic := CGItemTier exotic.
	definitions := (catalog itemsOfType: type)
			select: [ :item | item allowsTier: exotic ].
	self assert: definitions size equals: 6.
	#(#('Vile' 'Toxic Delivery' 1) #('Catharsis' 'Vicious Cycle' 1) #('Coyote’s Mask' 'Pack Instincts' 1) #('Catalyst' 'Chemical Agent' 1) #('Tinkerer' 'Abridged' 1) #('Investor' 'Slotted' 0))
		do: [ :row | 
			| instance talent |
			instance := (catalog named: row first among: definitions)
					newInstanceAtLevel: 100
					tier: exotic.
			talent := catalog named: row second among: catalog talents.
			self assert: instance type identicalTo: type.
			self assert: instance tier identicalTo: exotic.
			self assert: instance talents equals: {talent}.
			self assert: instance sockets size equals: row third.
			self assert: instance setMembership isNil.
			self deny: talent comment isEmpty ]
]

{ #category : 'tests' }
CGTGExoticMasksTest >> testInvestorRollsOneCoreAndUsesTheRealizedMinorColors [
	| catalog definition layout bounds choices request mask build pve pvp |
	catalog := ThatGameCatalog buildCatalog.
	definition := catalog named: 'Investor' among: catalog items.
	layout := definition attributeLayout.
	self assert: layout majorSlots size equals: 1.
	self assert: layout minorSlots size equals: 3.
	bounds := layout majorSlots first rules
			collect: [ :entry | 
				{entry attribute label.
					entry minimum.
					entry maximum} ].
	self
		assert: bounds asArray
		equals: #(#('Weapon Damage Bonus' 0.015 0.15) #('Armour' 16594 170000) #('Utility' 1 1)).
	bounds
		do: [ :row | 
			| core |
			request := CGAttributeRollRequest
					slot: layout majorSlots first
					attribute: (self attributeNamed: row first in: catalog)
					minimum: row second
					maximum: row third.
			core := (self
					only: (definition newInstanceUsing: (Random seed: 23) requests: {request})
							majorAttributeRolls) value.
			self assert: core attribute label equals: row first.
			self assert: (core magnitude between: row second and: row third) ].
	layout minorSlots
		do: [ :slot | 
			| labels |
			labels := slot rules collect: [ :limit | limit attribute label ].
			self assert: labels size equals: 9.
			#('Headshot Damage' 'Health' 'Gadget Repair Bonus')
				do: [ :label | self deny: (labels includes: label) ] ].
	choices := #(#('Critical Hit Chance' 0.04) #('Gadget Haste' 0.06) #('Armour Regeneration' 2000)).
	mask := definition
			newInstanceUsing: (Random seed: 23)
			requests: (choices
					withIndexCollect: [ :row :index | 
						CGAttributeRollRequest
							slot: (layout minorSlots at: index)
							attribute: (self attributeNamed: row first in: catalog)
							minimum: row second
							maximum: row second ]).
	build := CGGearSet equippedItems: {mask}.
	pve := CGStatContext sourceItem: nil recipient: #wearer.
	pvp := (CGStatContext sourceItem: nil recipient: #wearer)
			combatMode: #pvp;
			yourself.
	self
		assert: ((self
				stat: 'Critical Hit Damage'
				base: 0
				in: build
				catalog: catalog
				context: pve) closeTo: 0.10).
	self
		assert: ((self
				stat: 'Gadget Efficiency'
				base: 0
				in: build
				catalog: catalog
				context: pve) closeTo: 0.05).
	self
		assert: ((self
				stat: 'Gadget Damage'
				base: 100
				in: build
				catalog: catalog
				context: pve) closeTo: 105).
	self
		assert: ((self
				stat: 'Armour Regeneration Rate'
				base: 0
				in: build
				catalog: catalog
				context: pve) closeTo: 0.01).
	self
		assert: ((self
				stat: 'Armour Regeneration Rate'
				base: 0
				in: build
				catalog: catalog
				context: pvp) closeTo: 0.005)
]

{ #category : 'tests' }
CGTGExoticMasksTest >> testPackInstinctsReplacesTheLastBandAndStacksDistinctBandsOnly [
	| catalog weapon maskA maskB first second recipient effectsA effectsB later effects |
	catalog := ThatGameCatalog buildCatalog.
	weapon := self
			weaponNamed: 'ACR'
			talent: 'Optimist'
			in: catalog.
	maskA := self instanceNamed: 'Coyote’s Mask' in: catalog.
	maskB := self instanceNamed: 'Coyote’s Mask' in: catalog.
	first := CGGearSet
			equippedItems: {maskA.
					weapon}.
	second := CGGearSet
			equippedItems: {maskB.
					weapon}.
	recipient := CGGearSet equippedItems: #() confirmedAt: 5.
	effectsA := first
			receiveConfirmedEvent: (self
					packHitFrom: weapon
					wearer: #first
					distance: 14.999
					at: 1).
	effectsB := second
			receiveConfirmedEvent: (self
					packHitFrom: weapon
					wearer: #second
					distance: 5
					at: 2).
	self assert: (effectsA collect: #target) asArray equals: #(first ally).
	self
		assert: ((self
				teamStat: 'Critical Hit Damage'
				effects: effectsA , effectsB
				in: recipient
				catalog: catalog) closeTo: 0.25).
	later := first
			receiveConfirmedEvent: (self
					packHitFrom: weapon
					wearer: #first
					distance: 15
					at: 3).
	effects := effectsA , effectsB , later.
	self
		assert: ((self
				teamStat: 'Critical Hit Damage'
				effects: effects
				in: recipient
				catalog: catalog) closeTo: 0.35).
	self
		assert: ((self
				teamStat: 'Critical Hit Chance'
				effects: effects
				in: recipient
				catalog: catalog) closeTo: 0.10).
	effects := effects
			, (first
					receiveConfirmedEvent: (self
							packHitFrom: weapon
							wearer: #first
							distance: 25
							at: 4)).
	self
		assert: ((self
				teamStat: 'Critical Hit Damage'
				effects: effects
				in: recipient
				catalog: catalog) closeTo: 0.25).
	self
		assert: ((self
				teamStat: 'Critical Hit Chance'
				effects: effects
				in: recipient
				catalog: catalog) closeTo: 0.25)
]

{ #category : 'tests' }
CGTGExoticMasksTest >> testPackInstinctsUsesPvpBandsAndReplaysTheConfirmedMode [
	| catalog weapon firstMask secondMask first second recipient context damage chance pve near middle far effects shot result |
	catalog := ThatGameCatalog buildCatalog.
	weapon := self
			weaponNamed: 'ACR'
			talent: 'Steady Handed'
			in: catalog.
	firstMask := self instanceNamed: 'Coyote’s Mask' in: catalog.
	secondMask := self instanceNamed: 'Coyote’s Mask' in: catalog.
	first := CGGearSet
			equippedItems: {weapon.
					firstMask}.
	second := CGGearSet
			equippedItems: {weapon.
					secondMask}.
	recipient := CGGearSet equippedItems: {weapon}.
	damage := catalog
			statRuleFor: (self attributeNamed: 'Critical Hit Damage' in: catalog).
	chance := catalog
			statRuleFor: (self attributeNamed: 'Critical Hit Chance' in: catalog).
	context := CGStatContext sourceItem: weapon recipient: #ally.
	pve := first
			receiveConfirmedEvent: (self
					packHitFrom: weapon
					wearer: #first
					distance: 14
					at: 1).
	first receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 2).
	second receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 2).
	recipient
		receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 2).
	near := first
			receiveConfirmedEvent: (self
					packHitFrom: weapon
					wearer: #first
					distance: 14
					at: 3).
	middle := second
			receiveConfirmedEvent: (self
					packHitFrom: weapon
					wearer: #second
					distance: 15
					at: 4).
	recipient receiveConfirmedTimeTickAt: 4.
	effects := pve , near , middle.
	self
		assert: ((recipient
				calculateStat: damage
				base: 0
				context: context
				applyingTimedEffects: effects) value closeTo: 0.26).
	self
		assert: ((recipient
				calculateStat: chance
				base: 0
				context: context
				applyingTimedEffects: effects) value closeTo: 0.08).
	far := second
			receiveConfirmedEvent: (self
					packHitFrom: weapon
					wearer: #second
					distance: 25
					at: 5).
	effects := effects , far.
	shot := CGWeaponShotEvent
			confirmedFrom: weapon
			target: #enemy
			hit: true
			inCover: false
			at: 6
			facts: #().
	recipient receiveConfirmedEvent: shot.
	self
		assert: ((recipient
				calculateStat: chance
				base: 0
				context: context
				applyingTimedEffects: effects) value closeTo: 0.18).
	recipient
		receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pve at: 7).
	self
		assert: ((recipient
				calculateStat: damage
				base: 0
				context: context
				applyingTimedEffects: effects) value closeTo: 0.25).
	result := recipient
			calculateStat: damage
			base: 0
			context: context
			forShot: shot
			applyingTimedEffects: effects.
	self assert: (result value closeTo: 0.18).
	self assert: result context effectiveCombatMode identicalTo: #pvp
]

{ #category : 'tests' }
CGTGExoticMasksTest >> testToxicDeliveryScalesAConfirmedHostileStatusAndKeepsItsCause [
	| catalog definition slot mask build status effect foreign |
	catalog := ThatGameCatalog buildCatalog.
	definition := catalog named: 'Vile' among: catalog items.
	slot := definition attributeLayout minorSlots first.
	mask := definition
			newInstanceUsing: (Random seed: 23)
			requests: {CGAttributeRollRequest
						slot: slot
						attribute: (self attributeNamed: 'Status Effects' in: catalog)
						minimum: 0.10
						maximum: 0.10}.
	build := CGGearSet equippedItems: {mask}.
	status := CGStatusAppliedEvent
			confirmed: #burn
			from: #wearer
			target: #enemy
			wearer: #wearer
			concussionGrenadeDamage: 1000
			combatMode: #pve
			at: 1
			cause: nil.
	effect := self only: (build receiveConfirmedEvent: status).
	self assert: effect class identicalTo: CGDamageOverTimeEffect.
	self assert: (effect totalDamage closeTo: 550).
	self assert: effect target identicalTo: #enemy.
	self assert: effect durationSeconds equals: 10.
	self assert: effect event identicalTo: status.
	self assert: effect origin identicalTo: mask.
	self assert: effect confirmationKind equals: #damageOverTimeApplied.
	self assert: (build receiveConfirmedEvent: status) isEmpty.
	foreign := CGStatusAppliedEvent
			confirmed: #burn
			from: #ally
			target: #enemy
			wearer: #wearer
			concussionGrenadeDamage: 1000
			combatMode: #pve
			at: 2
			cause: nil.
	self assert: (build receiveConfirmedEvent: foreign) isEmpty
]

{ #category : 'tests' }
CGTGExoticMasksTest >> testViciousCyclePurgesOnTheDamageAfterTheCap [
	| catalog mask build damage effects cloud |
	catalog := ThatGameCatalog buildCatalog.
	mask := self instanceNamed: 'Catharsis' in: catalog.
	build := CGGearSet equippedItems: {mask}.
	1
		to: 30
		do: [ :time | 
			effects := build
					receiveConfirmedEvent: (CGWearerDamagedEvent
							confirmedFor: #wearer
							amount: 4
							from: #enemy
							at: time).
			self assert: effects size equals: 1.
			self assert: effects first value equals: time ].
	self
		assertStat: 'Weapon Damage'
		equals: 0
		in: build
		catalog: catalog
		from: nil.
	self
		assert: ((self
				stat: 'Weapon Damage'
				base: 100
				in: build
				catalog: catalog
				context: (CGStatContext sourceItem: nil recipient: #wearer)) closeTo: 145).
	self
		assert: (build
				receiveConfirmedEvent: (CGWearerDamagedEvent
						confirmedFor: #wearer
						amount: 0
						from: #enemy
						at: 31)) isEmpty.
	damage := CGWearerDamagedEvent
			confirmedFor: #wearer
			amount: 1
			from: #enemy
			at: 32.
	effects := build receiveConfirmedEvent: damage.
	self
		assert: (effects collect: #kind) asArray
		equals: #(viciousCycleStacks purgeStatusEffects deployHealingCloud).
	cloud := effects last.
	self assert: cloud armorFraction equals: 0.05.
	self assert: cloud durationSeconds equals: 10.
	self assert: cloud event identicalTo: damage.
	self assert: cloud confirmationKind identicalTo: #healingCloudDeployed.
	self
		assert: (self
				stat: 'Weapon Damage'
				base: 100
				in: build
				catalog: catalog
				context: (CGStatContext sourceItem: nil recipient: #wearer))
		equals: 100
]

{ #category : 'tests' }
CGTGExoticMasksTest >> testVileUsesThePvpGrenadeFraction [
	| catalog definition slot statusEffects mask build status effect |
	catalog := ThatGameCatalog buildCatalog.
	definition := catalog named: 'Vile' among: catalog items.
	slot := definition attributeLayout minorSlots first.
	statusEffects := self attributeNamed: 'Status Effects' in: catalog.
	mask := definition
			newInstanceUsing: (Random seed: 23)
			requests: {CGAttributeRollRequest
						slot: slot
						attribute: statusEffects
						minimum: 0.10
						maximum: 0.10}.
	build := CGGearSet equippedItems: {mask}.
	status := CGStatusAppliedEvent
			confirmed: #burn
			from: #wearer
			target: #enemy
			wearer: #wearer
			concussionGrenadeDamage: 1000
			combatMode: #pvp
			at: 1
			cause: nil.
	effect := self only: (build receiveConfirmedEvent: status).
	self assert: (effect totalDamage closeTo: 220).
	self assert: effect durationSeconds equals: 10.
	self assert: effect event identicalTo: status.
	self assert: build confirmedCombatMode identicalTo: #pvp
]

{ #category : 'helpers' }
CGTGExoticMasksTest >> tinkererBuildWithPrimary: primary secondary: secondary in: catalog [
	| mask primarySlot secondarySlot maskSlot build |
	mask := self instanceNamed: 'Tinkerer' in: catalog.
	primarySlot := CGEquipmentSlot primary.
	secondarySlot := CGEquipmentSlot secondary.
	maskSlot := CGEquipmentSlot accepting: CGGearType allowedTypes: {mask type}.
	build := CGGearSet
			equipmentSlots: {primarySlot.
					secondarySlot.
					maskSlot}.
	build
		equip: primary
		in: primarySlot
		confirmedAt: 0.
	build
		equip: secondary
		in: secondarySlot
		confirmedAt: 0.
	build
		equip: mask
		in: maskSlot
		confirmedAt: 0.
	^ build
]

{ #category : 'helpers' }
CGTGExoticMasksTest >> weaponNamed: aLabel talent: aTalentLabel in: aCatalog [
	| definition talent |
	definition := aCatalog named: aLabel among: aCatalog items.
	talent := aCatalog named: aTalentLabel among: aCatalog talents.
	^ definition
		newInstanceUsing: (Random seed: 23)
		requests: {CGTalentSelectionRequest slot: definition talentSlots first talent: talent}
]
