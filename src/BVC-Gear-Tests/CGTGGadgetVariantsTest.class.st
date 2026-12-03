"
Verifies gadget variant definitions, specialization eligibility and cooldown projections.
"
Class {
	#name : 'CGTGGadgetVariantsTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'tests' }
CGTGGadgetVariantsTest >> testApprovedGadgetBasesUseTheirExistingTierScaling [
	| catalog |
	catalog := ThatGameCatalog buildCatalog.
	#(#('Artificer Hive' 'Drone Speed' multiplier 1 1.6 1.8) #('Booster Hive' 'Drone Speed' multiplier 1 1.3 1.8) #('Restorer Hive' 'Drone Speed' multiplier 1 1.6 1.8) #('Reviver Hive' 'Drone Speed' multiplier 1 1.3 1.8) #('Stinger Hive' 'Drone Speed' multiplier 1 1.3 1.8) #('EMP Sticky Bomb' 'Disrupt Duration' seconds 3 3 3) #('Incinerator Turret' 'Cone Angle' degrees 30 39 90))
		do: [ :entry | 
			| track |
			track := (catalog named: entry first among: catalog items)
					statTrackNamed: entry second.
			self assert: track unit equals: entry third.
			self assert: track baseMagnitude equals: entry fourth.
			self assert: (track magnitudeAtTier: 6) closeTo: (entry at: 5).
			self assert: (track magnitudeAtTier: #overcharge) closeTo: (entry at: 6) ]
]

{ #category : 'tests' }
CGTGGadgetVariantsTest >> testCatalogPublishesEveryGadgetVariantAndItsOwnedTracks [
	| catalog release gadgets |
	catalog := ThatGameCatalog buildCatalog.
	release := CGCatalogServer new publish: catalog.
	gadgets := release catalog items select: #isGadget.
	self assert: gadgets size equals: 43.
	self assert: (gadgets collect: #type) asSet size equals: 12.
	self assert: (gadgets sum: [ :item | item statTracks size ]) equals: 272.
	gadgets
		do: [ :gadget | 
			self assert: gadget cooldownDuration > 0.
			self assert: gadget variantLabel notEmpty.
			self
				assert: (gadget statTracks collect: #label) asSet size
				equals: gadget statTracks size.
			self assert: gadget statTracks first isCatalogSealed ]
]

{ #category : 'tests' }
CGTGGadgetVariantsTest >> testConfirmedCooldownUsesTierAndHasteAfterTheInitialEquipCoolDown [
	| catalog definition gadget build event |
	catalog := ThatGameCatalog buildCatalog.
	definition := catalog named: 'Burn Sticky Bomb' among: catalog items.
	gadget := definition newInstance.
	build := CGGearSet equippedItems: {gadget} confirmedAt: 0.
	self assert: (build gadgetCooldownRemainingFor: gadget) equals: 60.
	event := CGGadgetCooldownStartedEvent
			confirmedFor: gadget
			tier: 1
			haste: 0.35
			at: 60.
	build receiveConfirmedEvent: event.
	self assert: (build gadgetCooldownRemainingFor: gadget) closeTo: 40.
	build advanceConfirmedTimeTo: 79.
	self assert: (build gadgetCooldownRemainingFor: gadget) closeTo: 21.
	self assert: (build receiveConfirmedEvent: event) isEmpty.
	build advanceConfirmedTimeTo: 100.
	self assert: (build isGadgetReady: gadget)
]

{ #category : 'tests' }
CGTGGadgetVariantsTest >> testGadgetTracksApplyBaseValuesTierAdjustmentsAndHaste [
	| catalog smart sniper incinerator trap cooldown |
	catalog := ThatGameCatalog buildCatalog.
	smart := catalog named: 'Precision Smart Cover' among: catalog items.
	self assert: ((smart statTrackNamed: 'Radius') magnitudeAtTier: 3) closeTo: 7.8.
	self assert: ((smart statTrackNamed: 'Cooldown') magnitudeAtTier: 3) equals: 45.
	sniper := catalog named: 'Sniper Turret' among: catalog items.
	self
		assert: ((sniper statTrackNamed: 'Rate of Fire') magnitudeAtTier: 3)
		closeTo: 60 / 2.75.
	incinerator := catalog named: 'Incinerator Turret' among: catalog items.
	self
		assert: ((incinerator statTrackNamed: 'PvP Burn Damage') magnitudeAtTier: 0)
		equals: 8494.
	self
		assert: ((incinerator statTrackNamed: 'Cone Angle') adjustmentAtTier: 4)
		equals: #(relative 0.2).
	self
		assert: ((incinerator statTrackNamed: 'Cone Angle') magnitudeAtTier: 4)
		closeTo: 36.
	trap := catalog named: 'Shock Trap' among: catalog items.
	self
		assert: ((trap statTrackNamed: 'Traps') adjustmentAtTier: 1)
		equals: #(flat 2).
	cooldown := (catalog named: 'Burn Sticky Bomb' among: catalog items)
			statTrackNamed: 'Cooldown'.
	self assert: (cooldown secondsAtTier: 1 additionalHaste: 0.35) closeTo: 40
]

{ #category : 'tests' }
CGTGGadgetVariantsTest >> testLaunchGadgetTracksCarryBaseValuesThroughOvercharge [
	| catalog |
	catalog := ThatGameCatalog buildCatalog.
	#(#('Demolisher Firefly' 'Cooldown' 50) #('Sniper Turret' 'Cooldown' 20) #('Incinerator Turret' 'Burn Duration' 4) #('Reinforcer Chem Launcher' 'Repair Over Time' 39817) #('Reinforcer Chem Launcher' 'PvP Ally Repair' 99543) #('Reinforcer Chem Launcher' 'PvP Repair Over Time' 19908))
		do: [ :entry | 
			| gadget track |
			gadget := catalog named: entry first among: catalog items.
			track := gadget statTrackNamed: entry second.
			#(1 2 3 4 5 6 overcharge)
				do: [ :tier | self assert: (track magnitudeAtTier: tier) equals: entry third ] ]
]

{ #category : 'tests' }
CGTGGadgetVariantsTest >> testSpecializedGadgetsCarryTheAuthoritativeSpecialization [
	| catalog |
	catalog := ThatGameCatalog buildCatalog.
	#(#('Artillery Turret' 'Demolitionist') #('Banshee Pulse' 'Gunner') #('Mender Seeker' 'Survivalist') #('Artificer Hive' 'Technician') #('Tactician Drone' 'Sharpshooter') #('Striker Shield' 'Firewall'))
		do: [ :row | 
			| gadget required build |
			gadget := (catalog named: row first among: catalog items) newInstance.
			required := catalog named: row second among: catalog specializations.
			self assert: gadget item requiredSpecialization identicalTo: required.
			build := CGGearSet new.
			self should: [ build equippedItems: {gadget} ] raise: Error.
			build selectSpecialization: required confirmedAt: 0.
			build equippedItems: {gadget} confirmedAt: 0.
			self assert: build equippedItems first identicalTo: gadget ]
]

{ #category : 'tests' }
CGTGGadgetVariantsTest >> testTurretBaseRatesMatchPveDamagePerSecond [
	| catalog assault sniper assaultRate sniperRate assaultDps sniperDps |
	catalog := ThatGameCatalog buildCatalog.
	assault := catalog named: 'Assault Turret' among: catalog items.
	sniper := catalog named: 'Sniper Turret' among: catalog items.
	assaultRate := assault statTrackNamed: 'Rate of Fire'.
	sniperRate := sniper statTrackNamed: 'Rate of Fire'.
	self assert: assaultRate unit equals: #roundsPerMinute.
	self assert: sniperRate unit equals: #roundsPerMinute.
	self assert: assaultRate baseMagnitude equals: 600.
	self assert: 60 / sniperRate baseMagnitude closeTo: 2.75.
	assaultDps := (assault statTrackNamed: 'Damage') baseMagnitude
			* assaultRate baseMagnitude / 60.
	sniperDps := (sniper statTrackNamed: 'Damage') baseMagnitude
			* sniperRate baseMagnitude / 60.
	self assert: (assaultDps - sniperDps) abs < 1.
	self assert: (assaultRate magnitudeAtTier: #overcharge) equals: 600.
	self
		assert: (sniperRate magnitudeAtTier: #overcharge)
		closeTo: sniperRate baseMagnitude * 2
]

{ #category : 'tests' }
CGTGGadgetVariantsTest >> testWrittenGadgetAdjustmentsUseApprovedLaunchValues [
	| catalog banshee cone |
	catalog := ThatGameCatalog buildCatalog.
	#(#('Banshee Pulse' 'Cooldown' 30 30) #('Banshee Pulse' 'Charge Speed' 1 2) #('Banshee Pulse' 'Cone Angle' 32 50) #('Bombardier Drone' 'Blast Radius' 4.5 9.5) #('Booster Hive' 'Buff Amount' 0.6 1) #('Defender Drone' 'Damage Reduction' 0.5 0.8) #('Fortified Smart Cover' 'Bonus Armor' 1.1 1.5) #('Fortified Smart Cover' 'Explosive Resistance' 0.45 0.65) #('Fortified Smart Cover' 'Pulse Resistance' 0.5 0.5) #('Precision Smart Cover' 'Weapon Handling' 0.9 1.15) #('Precision Smart Cover' 'Damage to targets out of cover' 0.37 0.45) #('Reviver Hive' 'Revive Armor' 0.85 1) #('Striker Shield' 'Damage bonus / (per enemy)' 0.1 0.125))
		do: [ :entry | 
			| track |
			track := (catalog named: entry first among: catalog items)
					statTrackNamed: entry second.
			self assert: (track magnitudeAtTier: 6) closeTo: entry third.
			self assert: (track magnitudeAtTier: #overcharge) closeTo: entry fourth ].
	banshee := catalog named: 'Banshee Pulse' among: catalog items.
	cone := banshee statTrackNamed: 'Cone Angle'.
	self assert: (cone magnitudeAtTier: 2) equals: (cone magnitudeAtTier: 3).
	self
		assert: (banshee cooldownDurationAtTier: #overcharge additionalHaste: 0.5)
		equals: 20
]
