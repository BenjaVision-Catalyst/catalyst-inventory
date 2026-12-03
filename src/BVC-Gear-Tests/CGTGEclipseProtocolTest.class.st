Class {
	#name : 'CGTGEclipseProtocolTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'assertions' }
CGTGEclipseProtocolTest >> assertStat: aLabel base: aBase equals: expected in: aBuild catalog: aCatalog context: aContext [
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

{ #category : 'fixtures' }
CGTGEclipseProtocolTest >> defeatWith: statuses credited: credited distances: someDistances at: aTime [
	^ CGEnemyDefeatEvent
		confirmed: #defeatedEnemy
		at: aTime
		nearby: (CGNearbyEnemies groups: {#defeatedEnemy -> someDistances})
		facts: {#wearerDefeat -> credited.
				#wearerStatuses -> statuses}
		cause: nil
]

{ #category : 'fixtures' }
CGTGEclipseProtocolTest >> instanceNamed: aLabel in: aCatalog [
	^ (aCatalog named: aLabel among: aCatalog items)
		newInstanceUsing: (Random seed: 23)
		requests: #()
]

{ #category : 'fixtures' }
CGTGEclipseProtocolTest >> pieces: suffixes in: catalog [
	^ suffixes
		collect: [ :suffix | 
			(catalog named: 'Eclipse Protocol ' , suffix among: catalog items)
				newInstanceAtLevel: 100
				tier: CGItemTier gearSet
				using: (Random seed: 23)
				requests: #() ]
]

{ #category : 'assertions' }
CGTGEclipseProtocolTest >> stat: aLabel base: aBase in: aBuild catalog: aCatalog context: aContext [
	| attribute |
	attribute := aCatalog named: aLabel among: aCatalog attributes.
	^ (aBuild
		calculateStat: (aCatalog statRuleFor: attribute)
		base: aBase
		context: aContext) value
]

{ #category : 'tests' }
CGTGEclipseProtocolTest >> testEclipseUsesFixedUtilityAndActivatesBonusesAtTheExpectedCounts [
	| catalog set pieces build active |
	catalog := ThatGameCatalog buildCatalog.
	set := catalog named: 'Eclipse Protocol' among: catalog classifiedSets.
	pieces := self
			pieces: #('Mask' 'Gloves' 'Kneepads' 'Vest' 'Backpack')
			in: catalog.
	pieces
		do: [ :piece | 
			self assert: piece setMembership identicalTo: set.
			self assert: piece tier identicalTo: CGItemTier gearSet.
			self assert: piece item attributeLayout majorSlots isEmpty.
			self assert: piece item attributeLayout minorSlots size equals: 1.
			self assert: piece fixedAttributes first attribute label equals: 'Utility'.
			self assert: piece fixedAttributes first magnitude equals: 1 ].
	build := CGGearSet equippedItems: (pieces first: 3).
	active := (build activationFor: set) activeBonuses.
	self assert: (active collect: #requiredPieces) asArray equals: #(2 3).
	self
		assert: ((active flatCollect: #statContributions)
				collect: [ :stat | 
					{stat attribute label.
						stat magnitude} ]) asArray
		equals: #(#('Status Effects' 0.15) #('Gadget Haste' 0.15) #('Hazard Protection' 0.30))
]

{ #category : 'tests' }
CGTGEclipseProtocolTest >> testIndirectTransmissionSpreadsOnlyActiveStatusesToNearbyTargetsOnWearerDefeat [
	| catalog pieces build statuses defeat effects spread confirmation |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self pieces: #('Mask' 'Gloves' 'Kneepads' 'Backpack') in: catalog.
	build := CGGearSet equippedItems: pieces confirmedAt: 0.
	statuses := {#burn -> 8.
			#bleed -> 4.
			#shock -> 0}.
	effects := build
			receiveConfirmedEvent: (self
					defeatWith: statuses
					credited: false
					distances: {#atBoundary -> 10}
					at: 1).
	self assert: effects isEmpty.
	defeat := self
			defeatWith: statuses
			credited: true
			distances: {#atBoundary -> 10.
					#tooFar -> 10.01.
					#defeatedEnemy -> 0}
			at: 2.
	statuses first value: 2.
	(defeat factAt: #wearerStatuses) first value: 3.
	effects := build receiveConfirmedEvent: defeat.
	self
		assert: (effects collect: #target) asArray
		equals: #(atBoundary atBoundary).
	self assert: (effects collect: #value) asArray equals: #(burn bleed).
	self assert: (effects collect: #durationSeconds) asArray equals: #(4.0 2.0).
	spread := effects first.
	self assert: spread event identicalTo: defeat.
	confirmation := CGStatusAppliedEvent
			confirmed: #burn
			from: #wearer
			target: #atBoundary
			at: 2
			cause: spread.
	build receiveConfirmedEvent: confirmation.
	self assert: build gameplayOutcomes last event cause identicalTo: spread
]

{ #category : 'tests' }
CGTGEclipseProtocolTest >> testPvpProliferationUsesItsSeparateRadiusAndRefreshFraction [
	| catalog pieces build effects |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self
			pieces: #('Mask' 'Gloves' 'Kneepads' 'Vest' 'Backpack')
			in: catalog.
	build := CGGearSet
			equippedItems: (pieces first: 3) , {pieces last}
			confirmedAt: 0.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 0).
	effects := build
			receiveConfirmedEvent: (self
					defeatWith: {#burn -> 10}
					credited: true
					distances: {#four -> 4.
							#six -> 6}
					at: 1).
	self assert: (effects collect: #target) asArray equals: #(four).
	self assert: effects first durationSeconds equals: 3.0.
	build equippedItems: (pieces first: 4) confirmedAt: 2.
	effects := build
			receiveConfirmedEvent: (self
					defeatWith: {#burn -> 10}
					credited: true
					distances: {#four -> 4.
							#six -> 6.
							#tooFar -> 6.01}
					at: 3).
	self assert: (effects collect: #target) asArray equals: #(four six).
	self assert: (effects collect: #durationSeconds) asArray equals: #(4.0 4.0).
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pve at: 4).
	effects := build
			receiveConfirmedEvent: (self
					defeatWith: {#burn -> 8}
					credited: true
					distances: {#fifteen -> 15.
							#tooFar -> 15.01}
					at: 5).
	self assert: (effects collect: #target) asArray equals: #(fifteen).
	self assert: effects first durationSeconds equals: 6.0
]

{ #category : 'tests' }
CGTGEclipseProtocolTest >> testSymptomAggravatorWorksForGadgetDamageAndRequiresTheActualBackpack [
	| catalog pieces gadget build context |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self
			pieces: #('Mask' 'Gloves' 'Kneepads' 'Vest' 'Backpack')
			in: catalog.
	gadget := self instanceNamed: 'Striker Drone' in: catalog.
	build := CGGearSet
			equippedItems: (pieces first: 3)
					, {pieces last.
							gadget}
			confirmedAt: 0.
	context := CGStatContext sourceItem: gadget recipient: #wearer.
	self
		assertStat: 'Damage Dealt'
		base: 100
		equals: 100
		in: build
		catalog: catalog
		context: context.
	context targetStatuses: #(burn).
	self
		assertStat: 'Damage Dealt'
		base: 100
		equals: 130
		in: build
		catalog: catalog
		context: context.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 1).
	self
		assertStat: 'Damage Dealt'
		base: 100
		equals: 120
		in: build
		catalog: catalog
		context: context.
	build equippedItems: (pieces first: 4) , {gadget} confirmedAt: 2.
	self
		assertStat: 'Damage Dealt'
		base: 100
		equals: 100
		in: build
		catalog: catalog
		context: context
]
