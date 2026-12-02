"
Executes a Gear scenario through the regular Inventory encounter. It keeps the timeline results and confirmed Gameplay outcomes for inspection.
"
Class {
	#name : 'CGGearSimulation',
	#superclass : 'CFObject',
	#instVars : [
		'scenario',
		'encounter',
		'inventory',
		'random',
		'time',
		'stepResults',
		'carryNumber'
	],
	#category : 'BVC-Gear-Simulation',
	#package : 'BVC-Gear-Simulation'
}

{ #category : 'instance creation' }
CGGearSimulation class >> run: aScenario [
	^ (self new initializeFor: aScenario) executeSteps
]

{ #category : 'gameplay' }
CGGearSimulation >> advanceClock [
	encounter refreshCarriedItemsAt: self time.
	^ self gearSet confirmedServerTime
]

{ #category : 'equipment' }
CGGearSimulation >> applyLoadout: someAssignments [
	encounter applyLoadout: someAssignments confirmedAt: self time.
	^ self gearSet equippedItems
]

{ #category : 'inventory' }
CGGearSimulation >> carry: anItem [
	| rows row |
	rows := inventory allRowsForOwner: self inventoryOwner.
	(rows anySatisfy: [ :each | each carriedObject == anItem ])
		ifTrue: [ ^ anItem ].
	carryNumber := carryNumber + 1.
	row := (CIInventoryItemSummary
			item: 'simulation-' , carryNumber printString
			definition: 'simulation-gear'
			name: (anItem item label ifNil: [ 'Gear item' ])) withCarriedObject: anItem.
	inventory replaceRows: (rows copyWith: row) forOwner: self inventoryOwner.
	^ anItem
]

{ #category : 'gameplay' }
CGGearSimulation >> confirmEffect: anEffect [
	^ self receiveConfirmedEvent: (anEffect confirmedAt: self time)
]

{ #category : 'gameplay' }
CGGearSimulation >> confirmKind: aKind source: aSource target: aTarget [
	^ self
		receiveConfirmedEvent: (CGGameplayEvent
				confirmed: aKind
				source: aSource
				target: aTarget
				at: self time)
]

{ #category : 'gameplay' }
CGGearSimulation >> confirmUseOf: anItem amount: anAmount [
	^ self
		receiveConfirmedEvent: (CGItemUseEvent
				confirmedFor: anItem
				amount: anAmount
				at: self time)
]

{ #category : 'generation' }
CGGearSimulation >> drawFromPool: aPool atLevel: aLevel tier: aTier requests: someRequests [
	^ self gearSet catalogRelease
		drawFromPool: aPool
		atLevel: aLevel
		tier: aTier
		using: random
		requests: someRequests
]

{ #category : 'equipment' }
CGGearSimulation >> equippedItemAt: aSlot [
	^ encounter equippedItemAt: aSlot
]

{ #category : 'private - running' }
CGGearSimulation >> executeSteps [
	scenario steps
		do: [ :step | 
			| value |
			time := step key.
			value := step value value: self.
			stepResults add: (CGGearSimulationStepResult at: time value: value) ].
	^ self
]

{ #category : 'accessing' }
CGGearSimulation >> gameplayOutcomes [
	^ self gearSet gameplayOutcomes
]

{ #category : 'descriptions' }
CGGearSimulation >> gameplayOutcomesDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #gameplayOutcomes;
		label: 'Gameplay outcomes';
		classes: {CGGameplayOutcome};
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGGearSimulation >> gearSet [
	^ encounter gearSet
]

{ #category : 'generation' }
CGGearSimulation >> generateItem: aDefinition atLevel: aLevel tier: aTier requests: someRequests [
	^ self gearSet catalogRelease
		generateItem: aDefinition
		atLevel: aLevel
		tier: aTier
		using: random
		requests: someRequests
]

{ #category : 'initialization' }
CGGearSimulation >> initializeFor: aScenario [
	| build |
	scenario := aScenario.
	random := Random seed: scenario seed.
	time := scenario startTime.
	stepResults := OrderedCollection new.
	carryNumber := 0.
	inventory := CIInventoryReadStore new.
	build := CGGearSet
			equipmentSlots: scenario equipmentSlots
			catalogRelease: scenario catalogRelease.
	build playerProgression: CGPlayerGearProgression new.
	encounter := CGInventoryEncounter
			gearSet: build
			inventory: inventory
			forOwner: self inventoryOwner
			at: time
			loadout: IdentityDictionary new.
	^ self
]

{ #category : 'private - inventory' }
CGGearSimulation >> inventoryOwner [
	^ 'simulation'
]

{ #category : 'gameplay' }
CGGearSimulation >> receiveConfirmedEvent: anEvent [
	^ encounter receiveConfirmedEvent: anEvent
]

{ #category : 'inventory' }
CGGearSimulation >> removeFromInventory: anItem [
	| remaining |
	remaining := (inventory allRowsForOwner: self inventoryOwner)
			reject: [ :row | row carriedObject == anItem ].
	inventory replaceRows: remaining forOwner: self inventoryOwner.
	self advanceClock.
	^ anItem
]

{ #category : 'stats' }
CGGearSimulation >> sampleStat: aRule base: aBase context: aContext [
	self advanceClock.
	^ self gearSet
		calculateStat: aRule
		base: aBase
		context: aContext
]

{ #category : 'accessing' }
CGGearSimulation >> scenario [
	^ scenario
]

{ #category : 'accessing' }
CGGearSimulation >> stepResults [
	^ stepResults asArray
]

{ #category : 'descriptions' }
CGGearSimulation >> stepResultsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #stepResults;
		label: 'Scenario steps';
		classes: {CGGearSimulationStepResult};
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGGearSimulation >> time [
	^ time
]
