"
Exercises the simulation using the same Inventory and Gear runtime classes as server encounters.
"
Class {
	#name : 'CGGearSimulationTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'helpers' }
CGGearSimulationTest >> equip: aDefinition in: aSlot using: aSimulation [
	| item loadout |
	item := aSimulation
			carry: (aSimulation
					generateItem: aDefinition
					atLevel: 40
					tier: CGItemTier superior
					requests: #()).
	loadout := IdentityDictionary new.
	loadout at: aSlot put: item.
	aSimulation applyLoadout: loadout.
	^ item
]

{ #category : 'helpers' }
CGGearSimulationTest >> serverWith: aDefinition [
	| server |
	server := CGCatalogServer new.
	server
		publish: (CGCatalog new
				registerItem: aDefinition;
				yourself).
	^ server
]

{ #category : 'tests' }
CGGearSimulationTest >> testFollowOnUsesTheHostConfirmationAtItsScriptedTime [
	| definition server slot scenario run issued outcome |
	definition := CGWeapon new
			type: CGWeaponType new;
			yourself.
	definition
		gameplayRules: {CGGameplayRuleFixture
					action: [ :event :build :origin | 
						event kind == #vaultCompleted
							ifTrue: [ {CGGameplayEffect
										kind: #reload
										target: origin
										value: nil
										confirms: #reloadCompleted} ]
							ifFalse: [ #() ] ]}.
	server := self serverWith: definition.
	slot := CGEquipmentSlot primary.
	scenario := CGGearScenario
			release: server activeRelease
			slots: {slot}
			startAt: 15
			seed: 1.
	scenario
		at: 15
		do: [ :simulation | 
			self
				equip: definition
				in: slot
				using: simulation ].
	scenario
		at: 17
		do: [ :simulation | 
			simulation
				confirmKind: #vaultCompleted
				source: nil
				target: nil ].
	scenario
		at: 20
		do: [ :simulation | simulation confirmEffect: simulation stepResults last value first ].
	run := scenario run.
	issued := run stepResults second value first.
	outcome := run gameplayOutcomes last.
	self assert: run gameplayOutcomes size equals: 2.
	self assert: issued event time equals: 17.
	self assert: outcome event time equals: 20.
	self assert: outcome event cause identicalTo: issued.
	self assert: outcome event source identicalTo: run stepResults first value
]

{ #category : 'tests' }
CGGearSimulationTest >> testScenarioPinsItsReleaseAndPreservesAuthorTimeOrder [
	| old next oldPool nextPool catalog server pinned scenario run |
	old := CGGear new
			type: CGGearType new;
			yourself.
	next := old copy.
	oldPool := CGItemPool new
			add: old;
			yourself.
	nextPool := CGItemPool new
			add: next;
			yourself.
	catalog := CGCatalog new
			registerItem: old;
			registerPool: oldPool;
			yourself.
	server := CGCatalogServer new.
	pinned := server publish: catalog.
	scenario := CGGearScenario
			release: pinned
			slots: #()
			startAt: 5
			seed: 42.
	self should: [ scenario at: 4 do: [ :simulation | nil ] ] raise: Error.
	scenario
		at: 6
		do: [ :simulation | 
			simulation
				drawFromPool: oldPool
				atLevel: 6
				tier: CGItemTier standard
				requests: #() ].
	self should: [ scenario at: 5 do: [ :simulation | nil ] ] raise: Error.
	server
		publish: (CGCatalog new
				registerItem: next;
				registerPool: nextPool;
				yourself).
	run := scenario run.
	self assert: run gearSet catalogRelease identicalTo: pinned.
	self assert: run stepResults first value item identicalTo: old.
	self assert: run stepResults size equals: 1
]

{ #category : 'tests' }
CGGearSimulationTest >> testScriptCanObserveCooldownAtTheBoundaryAndRemoveCarriedGear [
	| definition server slot scenario run item |
	definition := CGGadget new
			type: CGGadgetType new;
			cooldownDuration: 10;
			yourself.
	server := self serverWith: definition.
	slot := CGEquipmentSlot accepting: CGGadgetType.
	scenario := CGGearScenario
			release: server activeRelease
			slots: {slot}
			startAt: 100
			seed: 12.
	scenario
		at: 100
		do: [ :simulation | 
			self
				equip: definition
				in: slot
				using: simulation ].
	scenario
		at: 105
		do: [ :simulation | 
			simulation advanceClock.
			simulation gearSet
				gadgetCooldownRemainingFor: (simulation equippedItemAt: slot) ].
	scenario
		at: 110
		do: [ :simulation | 
			simulation
				confirmKind: #gadgetDeployed
				source: (simulation equippedItemAt: slot)
				target: nil ].
	scenario
		at: 110
		do: [ :simulation | 
			simulation removeFromInventory: (simulation equippedItemAt: slot).
			simulation equippedItemAt: slot ].
	run := scenario run.
	item := run stepResults first value.
	self assert: run stepResults second value equals: 5.
	self assert: run gameplayOutcomes first event time equals: 110.
	self assert: run gameplayOutcomes first event source identicalTo: item.
	self assert: run stepResults last value isNil.
	self assert: (run gearSet gadgetCooldownRemainingFor: item) isNil
]

{ #category : 'tests' }
CGGearSimulationTest >> testSeededRunsHaveFreshItemsAndProgressionAndTheSameStat [
	| attribute rollSlot definition rule server slot scenario firstRun secondRun firstItem secondItem firstStat secondStat |
	attribute := CGAttribute new.
	rollSlot := CGAttributeSlot
			rules: {CGAttributeRollRule attribute: attribute maximum: 9}.
	definition := CGTool new
			type: (CGToolType new
					proficiencyTarget: 7;
					yourself);
			attributeLayout: (CGAttributeLayout
					fixed: #()
					major: #()
					minor: {rollSlot});
			gameplayRules: {CGAttributeStatModifierRule
						from: attribute
						to: attribute
						operation: #flat
						group: nil
						scope: CGStatScope equippedItem};
			yourself.
	rule := CGStatRule attribute: attribute groups: #().
	server := self serverWith: definition.
	slot := CGEquipmentSlot primary.
	scenario := CGGearScenario
			release: server activeRelease
			slots: {slot}
			startAt: 10
			seed: 24.
	scenario
		at: 10
		do: [ :simulation | 
			self
				equip: definition
				in: slot
				using: simulation ].
	scenario
		at: 11
		do: [ :simulation | simulation confirmUseOf: (simulation equippedItemAt: slot) amount: 4 ].
	scenario
		at: 12
		do: [ :simulation | 
			simulation
				sampleStat: rule
				base: 100
				context: (CGStatContext
						sourceItem: (simulation equippedItemAt: slot)
						recipient: nil) ].
	firstRun := scenario run.
	secondRun := scenario run.
	firstItem := firstRun stepResults first value.
	secondItem := secondRun stepResults first value.
	firstStat := firstRun stepResults last value.
	secondStat := secondRun stepResults last value.
	self assert: firstItem item identicalTo: definition.
	self assert: secondItem item identicalTo: definition.
	self deny: firstItem == secondItem.
	self assert: firstStat value equals: secondStat value.
	self assert: firstStat contributions first origin identicalTo: firstItem.
	self assert: secondStat contributions first origin identicalTo: secondItem.
	self
		assert: (firstRun gearSet playerProgression confirmedUseForType: definition type)
		equals: 4.
	self
		assert: (secondRun gearSet playerProgression confirmedUseForType: definition type)
		equals: 4.
	self assert: (firstRun stepResults collect: #time) equals: #(10 11 12).
	self assert: firstRun gameplayOutcomes first event time equals: 11.
	self assert: firstRun gearSet confirmedServerTime equals: 12
]
