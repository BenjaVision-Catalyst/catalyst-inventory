"
Verifies continuous equip arming, confirmed item actions and independent gadget stacks.
"
Class {
	#name : 'CGTGConsumableChestTalentsTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'fixtures' }
CGTGConsumableChestTalentsTest >> aimIn: aBuild aiming: isAiming input: anInput at: aTime [
	| armor |
	armor := CGArmorSnapshot
			of: #wearer
			current: 400
			maximum: 1000.
	^ aBuild
		receiveConfirmedEvent: (CGGrenadeAimEvent
				confirmedWithArmor: armor
				aiming: isAiming
				input: anInput
				at: aTime)
]

{ #category : 'fixtures' }
CGTGConsumableChestTalentsTest >> gadgetWithCooldown: seconds [
	^ CGGadget new
		type: CGGadgetType new;
		cooldownDuration: seconds;
		newInstance
]

{ #category : 'fixtures' }
CGTGConsumableChestTalentsTest >> itemNamed: aLabel in: aCatalog [
	^ aCatalog named: aLabel among: aCatalog items
]

{ #category : 'fixtures' }
CGTGConsumableChestTalentsTest >> opportunityIn: aBuild for: aGadget inCombat: aBoolean at: aTime [
	^ aBuild
		receiveConfirmedEvent: (CGGadgetStackOpportunityEvent
				confirmedFor: aGadget
				inCombat: aBoolean
				at: aTime)
]

{ #category : 'fixtures' }
CGTGConsumableChestTalentsTest >> statNamed: aLabel in: aCatalog [
	^ aCatalog statRuleFor: (aCatalog named: aLabel among: aCatalog attributes)
]

{ #category : 'tests' }
CGTGConsumableChestTalentsTest >> testEfficientArmsAtEquipAndRetainsOnlyBelowTheModeChance [
	| catalog standard named |
	catalog := ThatGameCatalog buildCatalog.
	standard := self vestWith: 'Efficient' in: catalog.
	named := (self itemNamed: 'Everyday Carrier' in: catalog) newInstance.
	{{standard.
			#pve.
			10.
			0.50.
			2}.
		{standard.
			#pvp.
			14.
			0.35.
			1.30}.
		{named.
			#pve.
			10.
			0.75.
			2}.
		{named.
			#pvp.
			14.
			0.50.
			1.40}}
		do: [ :row | 
			| build slot aVest mode delay effect reequipped |
			aVest := row first.
			mode := row second.
			delay := row third.
			slot := CGEquipmentSlot accepting: CGGearType.
			build := CGGearSet equipmentSlots: {slot}.
			build
				equip: aVest
				in: slot
				confirmedAt: 0.
			self
				assert: (self
						useKitIn: build
						roll: 0
						mode: mode
						at: delay - 0.01) isEmpty.
			build
				equip: aVest
				in: slot
				confirmedAt: delay.
			effect := (self
					useKitIn: build
					roll: row fourth
					mode: mode
					at: delay) first.
			self deny: effect retainsKit.
			self assert: effect specializationFactor equals: row fifth.
			self assert: effect target identicalTo: #armorKit.
			effect := (self
					useKitIn: build
					roll: row fourth - 0.01
					mode: mode
					at: delay + 1) first.
			self assert: effect retainsKit.
			self
				assert: (build receiveConfirmedEvent: (effect confirmedAt: delay + 1)) isEmpty.
			reequipped := delay + 2.
			build unequipAt: slot confirmedAt: reequipped.
			build
				equip: aVest
				in: slot
				confirmedAt: reequipped.
			self
				assert: (self
						useKitIn: build
						roll: 0
						mode: mode
						at: reequipped) isEmpty.
			self
				assert: (self
						useKitIn: build
						roll: 0
						mode: mode
						at: reequipped + delay) first retainsKit ]
]

{ #category : 'tests' }
CGTGConsumableChestTalentsTest >> testKineticMomentumUsesIndependentCapsAndClearsAReequippedGadget [
	| catalog standard named damageStat repairStat |
	catalog := ThatGameCatalog buildCatalog.
	standard := self vestWith: 'Kinetic Momentum' in: catalog.
	named := (self itemNamed: 'Impetus' in: catalog) newInstance.
	damageStat := self statNamed: 'Gadget Damage' in: catalog.
	repairStat := self statNamed: 'Gadget Repair' in: catalog.
	{{standard.
			#pve.
			15.
			0.015.
			0.02}.
		{standard.
			#pvp.
			15.
			0.008.
			0.025}.
		{named.
			#pve.
			18.
			0.015.
			0.02}.
		{named.
			#pvp.
			18.
			0.008.
			0.025}}
		do: [ :row | 
			| first second build context baseDamage baseRepair assertStacks cap |
			first := self gadgetWithCooldown: 1.
			second := self gadgetWithCooldown: 2.
			build := CGGearSet
					equippedItems: {row first.
							first.
							second}
					confirmedAt: 0.
			context := (CGStatContext sourceItem: nil recipient: #wearer)
					combatMode: row second;
					yourself.
			baseDamage := (build
					calculateStat: damageStat
					base: 100
					context: context) value.
			baseRepair := (build
					calculateStat: repairStat
					base: 100
					context: context) value.
			assertStacks := [ :count | 
				self
					assert: ((build
							calculateStat: damageStat
							base: 100
							context: context) value - (baseDamage * (1 + (count * row fourth)))) abs
							< 0.000001.
				self
					assert: ((build
							calculateStat: repairStat
							base: 100
							context: context) value - (baseRepair * (1 + (count * row fifth)))) abs
							< 0.000001 ].
			cap := row third.
			self
				opportunityIn: build
				for: first
				inCombat: true
				at: 0.5.
			self
				opportunityIn: build
				for: first
				inCombat: false
				at: 1.
			assertStacks value: 0.
			build
				receiveConfirmedEvent: (CGGadgetDeployedEvent
						confirmedFor: first
						at: 1
						nearby: nil).
			self
				opportunityIn: build
				for: first
				inCombat: true
				at: 1.
			assertStacks value: 1.
			cap + 1
				timesRepeat: [ self
						opportunityIn: build
						for: first
						inCombat: true
						at: 2.
					self
						opportunityIn: build
						for: second
						inCombat: true
						at: 2 ].
			assertStacks value: cap * 2.
			build
				receiveConfirmedEvent: (CGGameplayEvent
						confirmed: #gadgetDeploymentEnded
						source: first
						target: nil
						at: 3).
			build
				receiveConfirmedEvent: (CGGameplayEvent
						confirmed: #gadgetCooldownStarted
						source: first
						target: nil
						at: 3).
			self
				opportunityIn: build
				for: first
				inCombat: true
				at: 3.5.
			assertStacks value: cap.
			self
				opportunityIn: build
				for: first
				inCombat: true
				at: 4.
			assertStacks value: cap + 1.
			build
				equippedItems: {row first.
						first}
				confirmedAt: 4.
			build
				equippedItems: {row first.
						first.
						second}
				confirmedAt: 4.
			assertStacks value: 1 ]
]

{ #category : 'tests' }
CGTGConsumableChestTalentsTest >> testMadBomberPublishesAimStatesAndRefundsEachLethalGrenadeOnce [
	| catalog standard named radiusStat armorStat |
	catalog := ThatGameCatalog buildCatalog.
	standard := self vestWith: 'Mad Bomber' in: catalog.
	named := (self itemNamed: 'Carpenter' in: catalog) newInstance.
	radiusStat := self statNamed: 'Grenade Radius' in: catalog.
	armorStat := self statNamed: 'Bonus Armour' in: catalog.
	{{standard.
			15}.
		{named.
			17.5}}
		do: [ :row | 
			| build context effects updates grenade refund |
			build := CGGearSet equippedItems: {row first} confirmedAt: 0.
			context := CGStatContext sourceItem: nil recipient: #wearer.
			#(pve pvp)
				do: [ :mode | 
					context combatMode: mode.
					self
						assert: (build
								calculateStat: radiusStat
								base: 10
								context: context) value
						equals: row second ].
			effects := (self
					aimIn: build
					aiming: true
					input: #tapFire
					at: 1) asOrderedCollection.
			self assert: effects last kind equals: #grenadeCookingEnabled.
			self deny: effects last value.
			self
				assert: (build
						calculateStat: armorStat
						base: 0
						context: context
						applyingTimedEffects: effects) value
				equals: 150.
			updates := self
					aimIn: build
					aiming: true
					input: #holdFire
					at: 2.
			self assert: updates last value.
			effects addAll: updates.
			effects
				addAll: (self
						aimIn: build
						aiming: false
						input: #none
						at: 3).
			self deny: effects last value.
			self
				assert: (build
						calculateStat: armorStat
						base: 0
						context: context
						applyingTimedEffects: effects) value
				equals: 0.
			grenade := Object new.
			refund := (build
					receiveConfirmedEvent: (CGGrenadeResolvedEvent
							confirmedFor: grenade
							thrownBy: #wearer
							defeats: 3
							at: 4)) first.
			self assert: refund kind equals: #refundGrenade.
			self assert: refund value equals: 1.
			self assert: (build receiveConfirmedEvent: (refund confirmedAt: 4)) isEmpty.
			self
				assert: (build
						receiveConfirmedEvent: (CGGrenadeResolvedEvent
								confirmedFor: grenade
								thrownBy: #wearer
								defeats: 3
								at: 4)) isEmpty.
			self
				assert: (build
						receiveConfirmedEvent: (CGGrenadeResolvedEvent
								confirmedFor: Object new
								thrownBy: #wearer
								defeats: 0
								at: 5)) isEmpty ]
]

{ #category : 'tests' }
CGTGConsumableChestTalentsTest >> testReplacingEquipmentAssignmentsRetainsOnlyContinuousPeriods [
	| catalog first second slot build period replacement |
	catalog := ThatGameCatalog buildCatalog.
	first := self vestWith: 'Efficient' in: catalog.
	second := self vestWith: 'Efficient' in: catalog.
	slot := CGEquipmentSlot accepting: CGGearType.
	build := CGGearSet equipmentSlots: {slot}.
	build equip: first in: slot.
	period := build equipmentPeriodFor: first.
	self assert: period startedAt isNil.
	build advanceConfirmedTimeTo: 1.
	self assert: period startedAt equals: 1.
	build replaceEquipmentAssignments: {slot -> first} asDictionary confirmedAt: 5.
	self assert: (build equipmentPeriodFor: first) identicalTo: period.
	build replaceEquipmentAssignments: {slot -> second} asDictionary confirmedAt: 8.
	self assert: (build equipmentPeriodFor: first) isNil.
	replacement := build equipmentPeriodFor: second.
	self assert: replacement startedAt equals: 8.
	self
		assert: (self
				useKitIn: build
				roll: 0
				mode: #pve
				at: 17.9) isEmpty.
	self
		assert: (self
				useKitIn: build
				roll: 0
				mode: #pve
				at: 18) first retainsKit
]

{ #category : 'fixtures' }
CGTGConsumableChestTalentsTest >> useKitIn: aBuild roll: aRoll mode: aMode at: aTime [
	^ aBuild
		receiveConfirmedEvent: (CGArmorKitUseEvent
				confirmedFor: #wearer
				kit: #armorKit
				chanceSample: aRoll
				combatMode: aMode
				at: aTime)
]

{ #category : 'fixtures' }
CGTGConsumableChestTalentsTest >> vestWith: aTalentName in: aCatalog [
	| vest talent |
	vest := self itemNamed: 'Providence Defense Vest' in: aCatalog.
	talent := aCatalog named: aTalentName among: aCatalog talents.
	^ vest
		newInstanceUsing: (Random seed: 17)
		requests: {CGTalentSelectionRequest slot: vest talentSlots first talent: talent}
]
