Class {
	#name : 'CGTGWearableProgressionTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests-ThatGame',
	#package : 'BVC-Gear-Tests',
	#tag : 'ThatGame'
}

{ #category : 'fixtures' }
CGTGWearableProgressionTest >> catalogAndRelease [
	^ CGCatalogServer new publish: ThatGameCatalog buildCatalog
]

{ #category : 'tests' }
CGTGWearableProgressionTest >> testArmorAcceleratesAndPreservesTheSlotBudget [
	| catalog mask remaining previous lastGain budget |
	catalog := self catalogAndRelease catalog.
	mask := (catalog named: 'Mask' among: catalog itemTypes) wearableProgression.
	self assert: (mask baseArmorAt: 0) equals: 9669.
	self assert: (mask baseArmorAt: 0.5) equals: 32262.
	self assert: (mask baseArmorAt: 1) equals: 96688.
	previous := mask baseArmorAt: 0.
	lastGain := 0.
	1
		to: 100
		do: [ :step |
			| next gain |
			next := mask baseArmorAt: step / 100.
			gain := next - previous.
			self assert: gain > lastGain.
			lastGain := gain.
			previous := next ].
	remaining := catalog itemTypes select: [ :type | type isKindOf: CGGearType ].
	budget := remaining
			inject: 0
			into: [ :sum :type | sum + (type wearableProgression baseArmorAt: 1) ].
	self assert: budget equals: 660014.
	self should: [ mask baseArmorAt: -0.001 ] raise: Error.
	self should: [ mask baseArmorAt: 1.001 ] raise: Error
]

{ #category : 'tests' }
CGTGWearableProgressionTest >> testAuthoredArmorProfilesAreBoundedAndVaryTheSameSlot [
	| release catalog sample defense offense balanced classified |
	release := self catalogAndRelease.
	catalog := release catalog.
	sample := [ :name |
		| set piece |
		set := catalog named: name among: catalog itemSets.
		piece := catalog items
				detect: [ :item | item isGear and: [ item setMembership == set and: [ item type label = 'Mask' ] ] ].
		release
			generateWearable: piece
			atNormalizedLevel: 1
			using: (Random seed: 1)
			requests: #() ].
	defense := sample value: 'Gila Guard'.
	offense := sample value: 'Walker, Harris & Co.'.
	balanced := sample value: 'Edelweiss GPz'.
	classified := sample value: 'Foundry Bulwark'.
	self assert: defense baseArmor equals: 101522.
	self assert: offense baseArmor equals: 91854.
	self assert: balanced baseArmor equals: 96688.
	self assert: classified baseArmor equals: defense baseArmor.
	self assert: classified tier identicalTo: CGItemTier gearSet.
	self assert: (catalog items select: #isGear) size equals: 410.
	self
		assert: ((catalog items select: #isGear)
				allSatisfy: [ :item | item baseArmorMultiplier between: 0.95 and: 1.05 ])
]

{ #category : 'tests' }
CGTGWearableProgressionTest >> testAuthoredPieceCanOverrideItsBrandWithinTheCatalogRange [
	| catalog pointman |
	catalog := ThatGameCatalog buildCatalog.
	pointman := catalog named: 'Pointman' among: catalog items.
	self
		assert: pointman baseArmorMultiplier
		equals: pointman setMembership baseArmorMultiplier.
	pointman baseArmorMultiplier: 1.02.
	self assert: pointman baseArmorMultiplier equals: 1.02.
	self assert: catalog validationErrors isEmpty.
	pointman baseArmorMultiplier: 1.051.
	self
		assert: (catalog validationErrors
				anySatisfy: [ :message |
					message
						includesSubstring: 'Base armor multiplier outside the ThatGame range for Pointman' ]).
	pointman baseArmorMultiplier: 0.949.
	self
		assert: (catalog validationErrors
				anySatisfy: [ :message |
					message
						includesSubstring: 'Base armor multiplier outside the ThatGame range for Pointman' ]).
	pointman baseArmorMultiplier: nil.
	self
		assert: pointman baseArmorMultiplier
		equals: pointman setMembership baseArmorMultiplier
]

{ #category : 'tests' }
CGTGWearableProgressionTest >> testExpertiseAndTheCoreContributeOnce [
	| release definition item progression build profile rule result |
	release := self catalogAndRelease.
	definition := release catalog named: 'Pointman' among: release catalog items.
	item := release
			generateWearable: definition
			atNormalizedLevel: 1
			using: (Random seed: 33)
			requests: #().
	progression := CGPlayerGearProgression atPlayerLevel: 100.
	build := CGGearSet equippedItems: {item} catalogRelease: release.
	build playerProgression: progression.
	build
		receiveConfirmedEvent: (CGItemUseEvent
				confirmedFor: item
				amount: definition type proficiencyTarget
				at: 1).
	progression awardExpertiseLevel: 10 forDefinition: definition.
	profile := item armorAtExpertiseLevel: (build expertiseLevelFor: item).
	self assert: profile baseArmor equals: 199716.
	self assert: profile expertiseArmor equals: 19972.
	self
		assert: profile coreArmor
		equals: item majorAttributeRolls first value magnitude.
	rule := release catalog statRuleFor: item wearableProgression armorAttribute.
	result := build
			calculateStat: rule
			base: 0
			context: (CGStatContext sourceItem: item recipient: nil).
	self assert: result value closeTo: profile totalArmor * 1.05.
	build equippedItems: #() confirmedAt: 2.
	result := build
			calculateStat: rule
			base: 0
			context: (CGStatContext sourceItem: item recipient: nil).
	self assert: result value equals: 0
]

{ #category : 'tests' }
CGTGWearableProgressionTest >> testImportedArmorProfilePreservesTheRealizedLevelAndTier [
	| catalog definition legacy instance rolls legacyArmor |
	catalog := self catalogAndRelease catalog.
	definition := catalog named: 'Pointman' among: catalog items.
	legacy := definition copy.
	legacy baseArmorMultiplier: 1.
	instance := legacy newInstance.
	instance adoptWearableLevel: 0.70 usingDefinition: legacy.
	rolls := instance majorAttributeRolls.
	legacyArmor := instance armorAtExpertiseLevel: 10.
	self assert: legacyArmor baseArmor equals: 92938.
	instance adoptWearableArmorProfileFrom: definition.
	self assert: instance normalizedItemLevel equals: 0.70.
	self assert: instance tier identicalTo: CGItemTier superior.
	self assert: instance item identicalTo: legacy.
	self assert: instance majorAttributeRolls equals: rolls.
	self
		assert: (instance armorAtExpertiseLevel: 10) coreArmor
		equals: legacyArmor coreArmor.
	self assert: (instance armorAtExpertiseLevel: 10) expertiseArmor equals: 9759.
	self assert: instance baseArmor equals: 97585
]

{ #category : 'tests' }
CGTGWearableProgressionTest >> testLegacyPointmanCanAdoptLevelWithoutRecreatingTheItem [
	| catalog definition legacy instance beforeRolls beforeTalents |
	catalog := self catalogAndRelease catalog.
	definition := catalog named: 'Pointman' among: catalog items.
	legacy := definition copy.
	legacy allowedTiers: {CGItemTier highEnd}.
	instance := legacy newInstance.
	beforeRolls := instance majorAttributeRolls.
	beforeTalents := instance talents.
	instance adoptWearableLevel: 0.70 usingDefinition: definition.
	self assert: instance item identicalTo: legacy.
	self assert: instance tier identicalTo: CGItemTier superior.
	self assert: instance baseArmor equals: 97585.
	self assert: instance majorAttributeRolls equals: beforeRolls.
	self assert: instance talents equals: beforeTalents.
	self
		should: [ instance adoptWearableLevel: 1 usingDefinition: definition ]
		raise: Error
]

{ #category : 'tests' }
CGTGWearableProgressionTest >> testNamedGearScalesAndClassifiedAndExoticTiersStayAuthored [
	| release definition classified exotic random |
	release := self catalogAndRelease.
	definition := release catalog named: 'Pointman' among: release catalog items.
	classified := release catalog
			named: 'Virtuoso Mask'
			among: release catalog items.
	exotic := release catalog items
			detect: [ :each | each isGear and: [ each allowsTier: CGItemTier exotic ] ].
	random := Random seed: 35.
	#(#(0 1) #(0.249 1) #(0.25 2) #(0.499 2) #(0.50 3) #(0.799 3) #(0.80 4) #(1 4))
		do: [ :pair |
			| ordinary set rare |
			ordinary := release
					generateWearable: definition
					atNormalizedLevel: pair first
					using: random
					requests: #().
			set := release
					generateWearable: classified
					atNormalizedLevel: pair first
					using: random
					requests: #().
			rare := release
					generateWearable: exotic
					atNormalizedLevel: pair first
					using: random
					requests: #().
			self assert: ordinary normalizedItemLevel equals: pair first.
			self assert: ordinary tier number equals: pair second.
			self assert: set tier identicalTo: CGItemTier gearSet.
			self assert: rare tier identicalTo: CGItemTier exotic.
			self assert: rare normalizedItemLevel equals: 1.0.
			self
				assert: set baseArmor
				equals: (classified type wearableProgression
						baseArmorAt: pair first
						multiplier: classified baseArmorMultiplier).
			self
				assert: rare baseArmor
				equals: (exotic type wearableProgression
						baseArmorAt: 1.0
						multiplier: exotic baseArmorMultiplier) ]
]

{ #category : 'tests' }
CGTGWearableProgressionTest >> testProgressionLootCanRollEveryTierAndAnExactMaximum [
	| release random seen maximum draw forges |
	release := self catalogAndRelease.
	random := Random seed: 305.
	seen := Set new.
	1
		to: 800
		do: [ :index |
			draw := ThatGameCatalog
					drawProgressionWearableFrom: release
					endgame: false
					using: random
					requests: #().
			seen add: draw tier number ].
	self assert: (seen includes: 1).
	self assert: (seen includes: 2).
	self assert: (seen includes: 3).
	draw := release
			drawWearableFromPool: release catalog progressionWearablePool
			atNormalizedLevel: 1
			fixedTier: nil
			using: random
			requests: #()
			blueprints: #().
	self assert: draw tier identicalTo: CGItemTier highEnd.
	maximum := 0.
	forges := 0.
	500
		timesRepeat: [ | level |
			level := ThatGameCatalog rollWearableLevelForEndgame: true using: random.
			level = 1 ifTrue: [ maximum := maximum + 1 ].
			level >= 0.8 ifTrue: [ forges := forges + 1 ] ].
	self assert: (maximum between: 10 and: 45).
	self assert: (forges between: 375 and: 465)
]

{ #category : 'tests' }
CGTGWearableProgressionTest >> testRenamedArmorStatPreservesLegacyCoreExactlyOnce [
	| previous current oldDefinition newDefinition oldArmor newArmor item build context original renamed |
	previous := ThatGameCatalog buildCatalog.
	current := ThatGameCatalog buildCatalog.
	oldDefinition := (previous named: 'Pointman' among: previous items) copy.
	oldDefinition allowedTiers: {CGItemTier highEnd}.
	newDefinition := current named: 'Pointman' among: current items.
	oldArmor := oldDefinition type wearableProgression armorAttribute.
	newArmor := newDefinition type wearableProgression armorAttribute.
	oldArmor instVarNamed: 'catalogKey' put: nil.
	newArmor label: 'Renamed armour'.
	item := oldDefinition newInstance.
	item adoptWearableLevel: 0.7 usingDefinition: newDefinition.
	item := STON fromString: (STON toString: item).
	build := CGGearSet equippedItems: {item}.
	context := CGStatContext sourceItem: item recipient: nil.
	original := build
			calculateStat: (previous statRuleFor: oldArmor)
			base: 0
			context: context.
	renamed := build
			calculateStat: (current statRuleFor: newArmor)
			base: 0
			context: context.
	self assert: (item armorAtExpertiseLevel: 0) coreArmor > 0.
	self assert: renamed value closeTo: original value
]

{ #category : 'tests' }
CGTGWearableProgressionTest >> testTierAndArmorTravelInBothInventoryProjections [
	| release definition instance row item summary detail |
	release := self catalogAndRelease.
	definition := release catalog named: 'Pointman' among: release catalog items.
	instance := release
			generateWearable: definition
			atNormalizedLevel: 0.7
			using: (Random seed: 2)
			requests: #().
	row := CIInventoryGearSummary
			item: 'progression-test-pointman'
			fromDefinition: (CIInventoryItemDefinition
					id: 'gear.chest.named.Pointman'
					name: 'Pointman'
					icon: nil)
			metadata: (Dictionary new
					at: #presentationKind put: 'gear';
					at: #inventoryTypeCount put: 1;
					at: #gearSlotIdentifier put: 'Chest';
					at: #expertiseLevel put: 10;
					yourself).
	row := row withCarriedObject: instance.
	item := instance armorAtExpertiseLevel: 10.
	summary := CGInventoryProfileGraph
			summaryValuesFor: row
			id: 'gear:progression-test-pointman'
			objects: OrderedCollection new.
	detail := CGInventoryProfileGraph
			presentationValuesFor: row
			id: 'gear:progression-test-pointman'
			descriptions: OrderedCollection new
			objects: OrderedCollection new.
	#('tierId' 'gearLevel' 'inspectorArmour' 'itemArmor')
		do: [ :key | self assert: (summary at: key) equals: (detail at: key) ].
	self assert: ((detail at: 'tierId') at: 'value') asString equals: '3'.
	self
		assert: ((detail at: 'inspectorArmour') at: 'value') asString
		equals: item identityArmor asString.
	self
		assert: ((detail at: 'itemArmor') at: 'value') asString
		equals: item totalArmor asString.
	self assert: (detail includesKey: 'inspector')
]
