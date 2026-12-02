Class {
	#name : 'CIThatGameLaunchInventoryTest',
	#superclass : 'TestCase',
	#instVars : [
		'directory',
		'service'
	],
	#category : 'BVC-Inventory-Connect-Tests',
	#package : 'BVC-Inventory-Connect-Tests'
}

{ #category : 'support' }
CIThatGameLaunchInventoryTest >> armorKitEncounterIn: catalog named: name selected: selections [
	^ CISpecializationEncounter
		forLoadout: (catalog specializationLoadoutNamed: name selected: selections)
		mode: #pve
		startedAt: 0
]

{ #category : 'support' }
CIThatGameLaunchInventoryTest >> assertSignatureAmmo: grant personal: personal group: group [
	self assert: grant personalPoints equals: personal.
	self assert: grant groupMemberPoints equals: group
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> catalogCombatCoverageReport [
	| checks resultsBySelector |
	checks := {#chemicalAgent -> #(testNamedGearFinalTalentsAfterReload).
			#harrierPride -> #(testNamedGearFinalTalentsAfterReload).
			#abridged
				-> #(testNamedGearFinalTalentsAfterReload testTinkererAppliesSecondaryTalentToPrimaryAfterReload).
			#weakestLink -> #(testNamedGearTargetingAfterReload).
			#ostracize -> #(testNamedGearTargetingAfterReload).
			#bewildered -> #(testNamedGearTargetingAfterReload).
			#standYourGround -> #(testNamedGearMovementAfterReload).
			#escapePlan -> #(testNamedGearMovementAfterReload).
			#parkour
				-> #(testNamedGearMovementAfterReload testBackfireCombatEventsAfterReload).
			#flurry -> #(testNamedGearMovementAfterReload).
			#hoarder -> #(testNamedGearGrenadesAndStatusesAfterReload).
			#fireworksShow -> #(testNamedGearGrenadesAndStatusesAfterReload).
			#overTheTop -> #(testNamedGearGrenadesAndStatusesAfterReload).
			#toxicDelivery -> #(testNamedGearGrenadesAndStatusesAfterReload).
			#ablativeNanoPlating -> #(testNamedGearArmorAndRepairAfterReload).
			#smokeScreen -> #(testNamedGearArmorAndRepairAfterReload).
			#viciousCycle -> #(testNamedGearArmorAndRepairAfterReload).
			#bleedingEdge -> #(testNamedGearArmorAndRepairAfterReload).
			#packInstincts -> #(testNamedGearPassivesAfterReload).
			#bond -> #(testNamedGearPassivesAfterReload).
			#slotted -> #(testNamedGearPassivesAfterReload).
			#challenger -> #(testNamedGearPassivesAfterReload).
			#ironGrip -> #(testNamedGearPassivesAfterReload).
			#impervious -> #(testNamedGearPassivesAfterReload).
			#galvanize -> #(testGalvanizeAfterReload).
			#adrenalineRush -> #(testAdrenalineRushAfterReload).
			#leadership -> #(testLeadershipAfterReload).
			#bloodsucker -> #(testBloodsuckerAfterReload).
			#safeguard -> #(testSafeguardAfterReload).
			#clutch -> #(testClutchAfterReload).
			#opportunistic -> #(testOpportunisticAfterReload).
			#wicked -> #(testWickedAfterReload).
			#companion -> #(testCompanionAfterReload).
			#unstoppableForce -> #(testUnstoppableForceAfterReload).
			#versatile -> #(testVersatileAfterReload).
			#vigilance -> #(testVigilanceAfterReload).
			#shockAndAwe -> #(testShockAndAweAfterReload).
			#trauma -> #(testTraumaAfterReload).
			#madBomber -> #(testMadBomberAfterReload).
			#efficient -> #(testEfficientAfterReload).
			#entrench -> #(testEntrenchAfterReload).
			#protectedReload -> #(testProtectedReloadAfterReload).
			#vanguard -> #(testVanguardAfterReload).
			#overwatch -> #(testOverwatchAfterReload).
			#empathicResolve -> #(testEmpathicResolveAfterReload).
			#headhunter -> #(testHeadhunterAfterReload).
			#intimidate -> #(testIntimidateAfterReload).
			#obliterate -> #(testObliterateAfterReload).
			#spark -> #(testSparkAfterReload).
			#focus -> #(testFocusAfterReload).
			#gunslinger -> #(testGunslingerAfterReload).
			#kineticMomentum -> #(testKineticMomentumAfterReload).
			#explosiveDelivery -> #(testExplosiveDeliveryAfterReload).
			#glassCannon -> #(testPositionAndDamageGearTalentsAfterReload).
			#spotter -> #(testPositionAndDamageGearTalentsAfterReload).
			#braced -> #(testPositionAndDamageGearTalentsAfterReload).
			#equippedEffects -> #(testCatalogRunnerReplaysMementoAndNinjaBike).
			#grenadeRefund
				-> #(testAcostaGoBagRefundsOnActivationAndGrantsTierOrOvercharge).
			#armorKitUtility
				-> #(testEnergizeVariantsRespectCooldownAndPreserveUnknownOverchargeDuration testEnergizeAfterReload).
			#revive -> #(testCombatMedicResolvesReviveProtectionAndOvercharge).
			#hiveTransfer -> #(testTransferenceOverclockUsesRecipientLockout).
			#cooldownReduction
				-> #(testCalculatedVariantsReportCooldownReductionOnlyOnKillsFromCover testOverclockUsesWorkbookRangeAndReducesOnlyActiveCooldowns).
			#cooldownReset
				-> #(testSkilledGearTalentResetsActiveCooldownsAtDocumentedChances testSkilledGearTalentBanksOnlyOneResetForTheNextGadget testSkilledAfterReload).
			#damageLifecycle
				-> #(testGearTalentTimersAndThresholds testTechSupportUsesWorkbookDamageDurationsAndFixedNamedTalent testTechSupportAfterReload testCombinedArmsAfterReload testComposureAfterReload).
			#armorBreak -> #(testUnbreakableAfterReload).
			#deploymentArming -> #(testTamperProofArmsAndCoolsDownPerDeployment).
			#statusSpread -> #(testEquippedCreepingDeathSpreadsWithCooldown)}
			asDictionary.
	resultsBySelector := Dictionary new.
	^ CIGearCatalogRunner new
		combatCoverageFor: CIGameItemTypes buildCatalog
		checkingMechanic: [ :mechanic | 
			| results |
			results := (checks at: mechanic)
					collect: [ :selector | 
						resultsBySelector
							at: selector
							ifAbsentPut: [ (self class selector: selector) run ] ].
			(results allSatisfy: #hasPassed) ifTrue: [ #passed ] ifFalse: [ #failed ] ]
]

{ #category : 'helpers' }
CIThatGameLaunchInventoryTest >> catalogWithPrototypeGearFixtures [
	| catalog |
	catalog := CIGameItemTypes buildCatalog.
	CIThatGameLaunchCatalog gearFamilies
		do: [ :family | 
			CIThatGameLaunchCatalog gearSlots
				do: [ :slot | 
					CIThatGameLaunchCatalog
						registerGear: family
						slot: slot
						in: catalog.
					(#('Mask' 'Chest' 'Backpack') includes: slot first)
						ifTrue: [ catalog modCatalogue
								registerSocket: (CIItemSocket id: 'gearMod' interface: #gearMod)
								forItem: (CIThatGameLaunchCatalog gearIdentifierFor: family slot: slot) ] ] ].
	^ catalog
]

{ #category : 'helpers' }
CIThatGameLaunchInventoryTest >> gearRowsForFamily: familyId slots: slots catalogue: catalog [
	^ slots
		collect: [ :slot | 
			| identifier spec row |
			identifier := 'gear.launch.' , familyId , '.' , slot asLowercase.
			spec := (CIThatGameLaunchCatalog gearFamilies
					detect: [ :entry | entry first = familyId ]) third.
			row := CIItemGenerator new
					generate: identifier
					type: identifier
					values: {spec first -> spec last} asDictionary
					from: catalog
					using: [ 0 ].
			row equippedSlotIdentifier: slot.
			row ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> rowsFor: identity [
	^ (service
		rowsForVerifiedUser: identity
		offset: 0
		limit: 32)
		, (service
				rowsForVerifiedUser: identity
				offset: 32
				limit: 32)
]

{ #category : 'running' }
CIThatGameLaunchInventoryTest >> setUp [
	super setUp.
	directory := FileLocator temp / ('thatgame-inventory-' , UUID new asString).
	directory ensureCreateDirectory
]

{ #category : 'support' }
CIThatGameLaunchInventoryTest >> signatureAmmoEncounterNamed: name selected: perkIds [
	^ CISpecializationEncounter
		forLoadout: (CIGameItemTypes buildCatalog
				specializationLoadoutNamed: name
				selected: perkIds)
		mode: #pve
		startedAt: 0
]

{ #category : 'running' }
CIThatGameLaunchInventoryTest >> startInventory [
	| config |
	config := CIInventoryConfiguration new
			identifier: #inventory;
			label: 'Inventory';
			authoritative: true;
			inventorySnapshotPath: (directory / 'inventory.ston') fullName;
			yourself.
	service := CIInventoryService new installWithConfiguration: config.
	service start
]

{ #category : 'running' }
CIThatGameLaunchInventoryTest >> tearDown [
	[ service ifNotNil: [ service stop ] ]
		ensure: [ directory ensureDeleteAll.
			super tearDown ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testAccurateCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.assaultRifle.AUGA3CQC' 'accurate' nil) #('weapon.assaultRifle.named.TheRailsplitter' 'weapon.assaultRifle.named.TheRailsplitter.talent' 0.80)).
	self deny: ((catalog talentPoolFor: specs first first) includes: 'accurate').
	catalog talentPool: #('accurate') for: specs first first.
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: (catalog typeAt: id) slotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id modifiers |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			self
				assert: (encounter
						recordWeaponShotFrom: 'other'
						magazineCapacity: 30
						roundsBeforeShot: 30
						at: 0) isNil.
			modifiers := encounter
					recordWeaponShotFrom: id
					magazineCapacity: 30
					roundsBeforeShot: 30
					at: 1.
			self assert: (modifiers at: #accuracy) equals: spec third.
			self
				assert: (encounter
						recordWeaponShotFrom: id
						magazineCapacity: 30
						roundsBeforeShot: 1
						at: 10)
				equals: modifiers.
			self
				assert: (encounter
						recordWeaponShotFrom: id
						magazineCapacity: 30
						roundsBeforeShot: 0
						at: 11) isNil ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testAchillesExpertiseAmplifiesOnlyHitsOnMarkedZones [
	| catalog achilles rule |
	catalog := CIGameItemTypes buildCatalog.
	achilles := (catalog gadgetFamilyNamed: 'Pulse') variantNamed: 'Achilles'.
	rule := achilles expertiseRule.
	self assert: rule evidence equals: 'Skill List!M76'.
	self assert: rule operation equals: #amplifier.
	self assert: rule targetTrackLabel isNil.
	self assert: (rule damageMultiplierForMarkedHit: true atGrade: 0) equals: 1.
	self
		assert: (rule damageMultiplierForMarkedHit: true atGrade: 20)
		closeTo: 1.20.
	self assert: (rule damageMultiplierForMarkedHit: false atGrade: 20) equals: 1.
	self
		should: [ rule damageMultiplierForMarkedHit: true atGrade: -1 ]
		raise: Error.
	self deny: ((achilles knownStatsAtTier: 0) includesKey: 'Damage')
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testAcostaGoBagGeneratesAndReloads [
	| catalog type layout talent rule path store item |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'gear.backpack.exotic.AcostasGoBag'.
	layout := type generationLayout.
	talent := (type magritteDescription children
			detect: [ :description | description label = 'Fixed talent' ]) read: type.
	rule := (talent magritteDescription children
			detect: [ :description | description label = 'Gadget talent rule' ])
			read: talent.
	self
		assert: rule
		identicalTo: (catalog namedGearReferenceAt: 'Acosta''s Go-Bag') gadgetTalentRule.
	self assert: talent parameters equals: rule passiveBonuses.
	self assert: layout slots first fixedValue equals: 1.
	self
		assert: layout slots second eligibleAttributeIds asArray
		equals: #('gear.minor.skillDamage').
	self assert: layout slots second minimum equals: 0.013.
	self assert: layout slots second maximum equals: 0.10.
	self
		assert: layout slots third eligibleAttributeIds asArray
		equals: #('gear.minor.skillHaste').
	self assert: layout slots third minimum equals: 0.06.
	self assert: layout slots third maximum equals: 0.12.
	self assert: (layout modSockets collect: #id) equals: #('gearMod1').
	path := (directory / 'acostas-go-bag.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	store
		grantItem: 'acosta'
		type: type id
		values: {'minor1' -> 0.013.
				'minor2' -> 0.12} asDictionary
		from: catalog
		forOwner: 'acosta-owner'.
	item := ((CIInventorySnapshotStore at: path) allRowsForOwner: 'acosta-owner')
			first.
	self assert: item talentIdentifier equals: talent id.
	self assert: (item rolledAttributes collect: #value) equals: #(0.013 0.12).
	self assert: item modSlots size equals: 1
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testAcostaGoBagRefundsOnActivationAndGrantsTierOrOvercharge [
	| catalog rule effects |
	catalog := CIGameItemTypes buildCatalog.
	rule := (catalog namedGearReferenceAt: 'Acosta''s Go-Bag') gadgetTalentRule.
	self assert: (rule evidence includesSubstring: 'Gear Named + Exotics!F79:G79').
	self assert: rule cooldownSeconds equals: 60.
	self
		assert: rule passiveBonuses
		equals: {#armorKitCapacity -> 1.
				#grenadeCapacity -> 3.
				#ammoCapacity -> 0.25.
				#repairSkills -> 0.10.
				#statusEffects -> 0.10} asDictionary.
	effects := rule
			effectsOnGrenadeThrowAtGadgetTier: 5
			secondsSinceLastActivation: nil.
	self assert: (effects at: #grenadesRefunded) equals: 1.
	self assert: (effects at: #gadgetTierBonus) equals: 1.
	self assert: (effects at: #gadgetTierBonusSeconds) equals: 15.
	self
		assertEmpty: (rule effectsOnGrenadeThrowAtGadgetTier: 6 secondsSinceLastActivation: 59.99).
	effects := rule
			effectsOnGrenadeThrowAtGadgetTier: 6
			secondsSinceLastActivation: 60.
	self assert: (effects at: #grenadesRefunded) equals: 1.
	self assert: (effects at: #overchargeSeconds) equals: 15.
	self
		assert: (rule
				effectsOnGrenadeThrowAtGadgetTier: #overcharge
				secondsSinceLastActivation: 60) isNil
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testAcostaKneepadsGeneratesAndReloads [
	| catalog type layout talent path store item |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'gear.kneepads.exotic.AcostaKneepads'.
	layout := type generationLayout.
	talent := (type magritteDescription children
			detect: [ :description | description label = 'Fixed talent' ]) read: type.
	self assert: talent identicalTo: (catalog talentAt: 'escapePlan').
	self assert: (talent parameters at: #maximumMovementSpeedBonus) equals: 0.20.
	self deny: (talent parameters at: #stacksWithOtherMovementSpeedSources).
	self assert: (layout slots collect: #role) equals: #(core minor minor).
	self assert: (layout slots collect: #minimum) equals: #(16594 nil nil).
	self assert: (layout slots collect: #maximum) equals: #(170000 nil nil).
	self assert: layout hasModSocketLayout.
	self assertEmpty: layout modSockets.
	self
		assert: layout slots second eligibleAttributeIds asSet
		equals: #('gear.minor.criticalHitChance' 'gear.minor.criticalHitDamage' 'gear.minor.headshotDamage' 'gear.minor.weaponHandling')
				asSet.
	self
		assert: layout slots third eligibleAttributeIds asSet
		equals: #('gear.minor.armorRegeneration' 'gear.minor.explosiveResistance' 'gear.minor.hazardProtection' 'gear.minor.health')
				asSet.
	path := (directory / 'acostaKneepads.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	store
		grantItem: 'acostaKneepads'
		type: type id
		values: {'core' -> 50000.
				'minor1'
					-> (CIGearAttributeRoll attribute: 'gear.minor.criticalHitChance' value: 0.05).
				'minor2'
					-> (CIGearAttributeRoll attribute: 'gear.minor.health' value: 10000)}
				asDictionary
		from: catalog
		forOwner: 'acostaKneepads-owner'.
	item := ((CIInventorySnapshotStore at: path)
			allRowsForOwner: 'acostaKneepads-owner') first.
	self assert: item talentIdentifier equals: talent id.
	self assert: (item rolledAttributes collect: #value) equals: #(0.05 10000).
	self assertEmpty: item modSlots
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testActumEstCombatEvents [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.assaultRifle.exotic.StElmosEngine' 'weapon.assaultRifle.exotic.StElmosEngine.talent')).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: (catalog typeAt: id) slotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id ammo |
			id := spec first.
			encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
			self deny: (encounter recordEnemyHitFrom: 'other' at: 0).
			99 timesRepeat: [ self assert: (encounter recordEnemyHitFrom: id at: 1) ].
			self assert: encounter actumEstHitStacks equals: 99.
			self assert: (encounter loadActumEstMagazineFrom: id at: 2) isNil.
			self assert: encounter actumEstHitStacks equals: 99.
			self assert: (encounter recordEnemyHitFrom: id at: 3).
			self assert: (encounter recordEnemyHitFrom: id at: 3).
			self assert: encounter actumEstHitStacks equals: 100.
			self assert: (encounter loadActumEstMagazineFrom: 'other' at: 4) isNil.
			ammo := encounter loadActumEstMagazineFrom: id at: 5.
			self assert: (ammo at: #ammoType) equals: #shock.
			self assert: (ammo at: #fillFraction) equals: 1.
			self assert: encounter actumEstHitStacks equals: 0.
			self assert: (encounter loadActumEstMagazineFrom: id at: 6) isNil.
			self assert: (encounter recordEnemyHitFrom: id at: 7).
			self assert: encounter actumEstHitStacks equals: 1 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testAdaptiveInstinctsCombatEvents [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.assaultRifle.exotic.Chameleon' 'weapon.assaultRifle.exotic.Chameleon.talent')).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: (catalog typeAt: id) slotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id bonuses |
			id := spec first.
			encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
			self
				deny: (encounter
						recordAdaptiveInstinctsHitFrom: 'other'
						zone: #head
						at: 0).
			self
				deny: (encounter
						recordAdaptiveInstinctsHitFrom: id
						zone: #other
						at: 0).
			29
				timesRepeat: [ self
						deny: (encounter
								recordAdaptiveInstinctsHitFrom: id
								zone: #head
								at: 1) ].
			64
				timesRepeat: [ self
						deny: (encounter
								recordAdaptiveInstinctsHitFrom: id
								zone: #body
								at: 1) ].
			19
				timesRepeat: [ self
						deny: (encounter
								recordAdaptiveInstinctsHitFrom: id
								zone: #leg
								at: 1) ].
			self
				assert: ((encounter adaptiveInstinctsBonusesAt: 1) values
						allSatisfy: [ :value | value = 0 ]).
			self
				assert: (encounter
						recordAdaptiveInstinctsHitFrom: id
						zone: #head
						at: 2).
			self
				assert: (encounter
						recordAdaptiveInstinctsHitFrom: id
						zone: #body
						at: 3).
			self
				assert: (encounter
						recordAdaptiveInstinctsHitFrom: id
						zone: #leg
						at: 4).
			bonuses := encounter adaptiveInstinctsBonusesAt: 4.
			self assert: (bonuses at: #criticalHitChance) closeTo: 0.20.
			self assert: (bonuses at: #criticalHitDamage) closeTo: 0.50.
			self assert: (bonuses at: #weaponDamage) closeTo: 0.90.
			self assert: (bonuses at: #reloadSpeed) closeTo: 1.50.
			self
				assert: ((encounter adaptiveInstinctsBonusesAt: 46.99) at: #criticalHitChance)
				closeTo: 0.20.
			self
				assert: ((encounter adaptiveInstinctsBonusesAt: 47) at: #criticalHitChance)
				equals: 0.
			encounter refreshAdaptiveInstinctsOutOfCombatAt: 48.
			self
				assert: ((encounter adaptiveInstinctsBonusesAt: 48) at: #weaponDamage)
				equals: 0.
			self
				assert: ((encounter adaptiveInstinctsBonusesAt: 92.99) at: #reloadSpeed)
				closeTo: 1.50.
			self
				assert: ((encounter adaptiveInstinctsBonusesAt: 93) values
						allSatisfy: [ :value | value = 0 ]) ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testAdrenalineRushAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'adrenalineRush' ].
	specs := {{standard id.
				'adrenalineRush'.
				#(10 0.20 5 3).
				#(8 0.06 4 2)}.
			#('gear.backpack.named.Matador' 'perfectAdrenalineRush' #(10 0.23 5 3) #(10 0.10 4 2))}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Backpack'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			#(pve pvp)
				do: [ :mode | 
					| encounter profile radius bonus duration cap observe |
					encounter := service
							gearTalentEncounterFor: spec second
							forVerifiedUser: spec second
							mode: mode.
					profile := mode = #pve ifTrue: [ spec third ] ifFalse: [ spec fourth ].
					radius := profile first.
					bonus := profile second.
					duration := profile third.
					cap := profile fourth.
					observe := [ :enemy :distance :time | 
						encounter
							recordAdrenalineRushEnemy: enemy
							distanceMetres: distance
							at: time ].
					self
						deny: (observe
								value: 'first'
								value: radius + 0.01
								value: 0).
					self assert: (encounter adrenalineRushBonusArmorFractionAt: 0) equals: 0.
					self
						assert: (observe
								value: 'first'
								value: radius
								value: 1).
					self
						assert: (encounter adrenalineRushBonusArmorFractionAt: 1)
						closeTo: bonus.
					self
						deny: (observe
								value: 'first'
								value: radius
								value: 2).
					2
						to: cap
						do: [ :index | 
							self
								assert: (observe
										value: index asString
										value: radius
										value: 2) ].
					self
						deny: (observe
								value: 'extra'
								value: 0
								value: 2).
					self
						deny: (observe
								value: 'first'
								value: radius
								value: duration + 0.99).
					self
						assert: (encounter adrenalineRushBonusArmorFractionAt: duration + 0.99)
						closeTo: bonus * cap.
					self
						assert: (encounter adrenalineRushBonusArmorFractionAt: duration + 1)
						closeTo: bonus * (cap - 1).
					self
						assert: (observe
								value: 'first'
								value: radius
								value: duration + 1).
					self
						assert: (encounter adrenalineRushBonusArmorFractionAt: duration + 1)
						closeTo: bonus * cap.
					self
						assert: (encounter adrenalineRushBonusArmorFractionAt: duration + 2)
						closeTo: bonus.
					self
						assert: (encounter adrenalineRushBonusArmorFractionAt: duration * 2 + 1)
						equals: 0 ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testAiraldiAndTipOfTheSpearThresholdsAndUpgrades [
	| catalog runner loadout activate airaldi tipOfTheSpear variant |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	airaldi := 'brand.workbook.airaldiholdings'.
	tipOfTheSpear := 'tipOfTheSpear'.
	loadout := [ :family :slots | 
		slots
			collect: [ :slot | 
				| type row |
				type := catalog activeDefinitions
						detect: [ :definition | 
							(definition isKindOf: CIWorkbookFamilyGearType)
								and: [ definition gearFamilyIdentifier = family
										and: [ definition gearSlotIdentifier = slot ] ] ].
				row := CIInventoryReadStore new
						grantItem: type id
						type: type id
						values: (runner
								generationValuesFor: type generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'families'
						using: [ 0 ].
				row equippedSlotIdentifier: slot.
				row ] ].
	activate := [ :family :slots :mode | 
		(CILoadoutFamilyEvaluator new
			evaluateRows: (loadout value: family value: slots)
			catalogue: catalog
			mode: mode) detect: [ :activation | activation family id = family ] ].
	#(0 1 2 3)
		do: [ :count | 
			#(pve pvp)
				do: [ :mode | 
					| activation |
					activation := activate
							value: airaldi
							value: (#('Mask' 'Gloves' 'KneePads') first: count)
							value: mode.
					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: ((mode = #pve ifTrue: [ #(0.12 0.26 0.05) ] ifFalse: [ #(0.06 0.10 0.06) ])
								first: count) ] ].
	variant := catalog
			typeAt: (catalog namedGearReferenceAt: 'Pristine Example') itemDefinitionIdentifier.
	self assert: variant gearFamily identicalTo: (catalog gearFamilyAt: airaldi).
	#(1 2 3)
		do: [ :count | 
			| activation |
			activation := activate
					value: tipOfTheSpear
					value: (#('Mask' 'Chest' 'Backpack') first: count)
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: (2 to: count) asArray.
			self
				assertEmpty: (activation aggressiveReconEffectsOnSignatureWeaponKillNumber: 3).
			self assertEmpty: activation aggressiveReconPeriodicAmmoRule.
			self assertEmpty: activation signatureMovesEffectsOnSignatureAmmoDepleted ].
	#(#('Mask' 'Gloves' 'KneePads' 'Chest') #('Mask' 'Gloves' 'KneePads' 'Backpack') #('Mask' 'Gloves' 'Chest' 'Backpack'))
		withIndexDo: [ :slots :index | 
			| activation kill third multiplier |
			activation := activate
					value: tipOfTheSpear
					value: slots
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: #(2 3 4).
			self
				assert: (activation modifiers collect: #magnitude) asArray
				equals: #(0.20 0.10).
			multiplier := #(1 2 2) at: index.
			self
				assert: activation aggressiveReconPeriodicAmmoRule
				equals: {#intervalSeconds -> 60.
						#ammoGenerationMultiplier -> multiplier} asDictionary.
			kill := activation aggressiveReconEffectsOnSignatureWeaponKillNumber: 2.
			self
				assert: kill
				equals: {#signatureWeaponDamageAmplification -> (#(0.30 0.15 0.30) at: index).
						#damageDurationSeconds -> 10.
						#nextReloadSpeedBonus -> 0.25.
						#stacks -> false} asDictionary.
			third := activation aggressiveReconEffectsOnSignatureWeaponKillNumber: 3.
			index = 2
				ifTrue: [ self assert: third equals: kill ]
				ifFalse: [ self assert: (third at: #ammoGenerationMultiplier) equals: multiplier ].
			index = 1
				ifTrue: [ self assertEmpty: activation signatureMovesEffectsOnSignatureAmmoDepleted ]
				ifFalse: [ self
						assert: activation signatureMovesEffectsOnSignatureAmmoDepleted
						equals: {#totalWeaponDamage -> 0.50.
								#durationSeconds -> 15} asDictionary ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testAllDocumentedGadgetHasteTracksResolveAsSpeed [
	| catalog cases track variant result |
	catalog := CIGameItemTypes buildCatalog.
	cases := #(#('Sticky Bomb' 'Burn' 'Cooldown' 60 5) #('Sticky Bomb' 'Explosive' 'Cooldown' 60 5) #('Decoy' 'Holographic Distraction' 'Cooldown' 25 2) #('Pulse' 'Achilles' 'Cooldown' 40 1) #('Hive' 'Restorer' 'Refill Speed' 11 1.5) #('Hive' 'Stinger' 'Refill Speed' 10 3) #('Hive' 'Reviver' 'Refill Speed' 180 10) #('Hive' 'Booster' 'Refill Speed' 11.3 1.5) #('Hive' 'Artificer' 'Refill Speed' 11.3 1.5)).
	cases
		do: [ :row | 
			variant := (catalog gadgetFamilyNamed: row first) variantNamed: row second.
			track := variant trackNamed: row third.
			self
				assert: ((track rawValueAtTier: #overcharge) includesSubstring: 'Skill Haste').
			self assert: (track magnitudeAtTier: 0) equals: row fourth.
			result := (variant knownStatsAtTier: #overcharge) at: row third.
			self assert: result closeTo: row fourth / (1 + row fifth) ].
	variant := (catalog gadgetFamilyNamed: 'Pulse') variantNamed: 'Achilles'.
	self
		assert: ((variant trackNamed: 'Cooldown') magnitudeAtTier: 1)
		closeTo: 40 / 1.1.
	variant := (catalog gadgetFamilyNamed: 'Shield') variantNamed: 'Striker'.
	self
		assert: ((variant trackNamed: 'Damage bonus / (per enemy)') magnitudeAtTier: 1) isNil
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testAllSpecializationGrenadesClaimWithWorkbookStatusAndSource [
	| catalog store owner cases |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	owner := 'specialization-grenade-types'.
	cases := #(#('Sharpshooter' 'sharpshooter.flashbanggrenade' #(blind) 'Specializations!G16:H16') #('Survivalist' 'survivalist.incendiarygrenade' #(burn) 'Specializations!K16:L16') #('Technician' 'technician.empgrenade' #(disrupt) 'Specializations!G36:H36') #('Gunner' 'gunner.riotfoamgrenade' #(ensnare) 'Specializations!K35:L35') #('Demolitionist' 'demolitionist.fragmentationgrenade' #(bleed) 'Specializations!G55:H55') #('Firewall' 'firewall.clustergrenade' #() 'Specializations!K55:L55')).
	cases
		do: [ :row | 
			| item type perk |
			store
				specialization: (CISpecializationSelection specialization: row first perks: {row second})
				forOwner: owner.
			item := store
					claimSpecializationGrenadeForPerk: row second
					from: catalog
					forOwner: owner.
			type := catalog typeAt: item definitionIdentifier.
			perk := type rewardPerk.
			self assert: perk id equals: row second.
			self assert: perk equipmentReward appliedStatuses equals: row third.
			self assert: perk evidence equals: row fourth.
			self assert: item displayName equals: perk name ].
	self assert: (store allRowsForOwner: owner) size equals: 6
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testAllSpecializationRewardsAndUpgradesAfterReload [
	| cases claims |
	cases := #(#('Sharpshooter' 'sharpshooter.tac50crifle' 'TAC-50 C Rifle' 'Specializations!G18' #('sharpshooter.tactician' 'sharpshooter.graphenebattery' 'sharpshooter.carbonfiberframe') #(#('Duration' 300 345) #('Scan Range' 50 50)) 1) #('Survivalist' 'survivalist.crossbow' 'Crossbow' 'Specializations!K18' #('survivalist.mender' 'survivalist.magneticdisc' 'survivalist.larreatridentatainfusion') #(#('Health' 199087 199087) #('Healing' 17918 20605.7)) 1) #('Technician' 'technician.p017launcher' 'P-017 Launcher' 'Specializations!G38' #('technician.artificer' 'technician.upgradedsensorpackage' 'technician.liquidcooling') #(#('Range' 8 8.8) #('Duration' 180 198)) 2) #('Gunner' 'gunner.minigun' 'Minigun' 'Specializations!K37' #('gunner.banshee' 'gunner.microwaveamplifier' 'gunner.directionaltransmitter') #(#('Disorient Duration' 4 4.6) #('Radius' 30 34.5)) 2) #('Demolitionist' 'demolitionist.m32a1multishotgrenadelauncher' 'M32A1 Multi-shot Grenade Launcher' 'Specializations!G57' #('demolitionist.artilleryturret' 'demolitionist.cyclonemagazine' 'demolitionist.shdcpuv2') #(#('Ammo' 3 4) #('Damage' 729985 802983.5)) 2) #('Firewall' 'firewall.k8jetstreamflamethrower' 'K8-JetStream Flamethrower' 'Specializations!K57' #('firewall.strikershield' 'firewall.shockhardenedframe' 'firewall.macromolecularcoverings') #(#('Health' 1327245 1433424.6) #('Active / Regeneration' 39817 43002.36)) 2)).
	self startInventory.
	claims := cases
			collect: [ :spec | 
				| owner gadget weapon |
				owner := spec first.
				service
					selectSpecialization: spec first
					perks: spec fifth
							, {spec second.
									'universal.signatureweapondamage'}
					forVerifiedUser: owner.
				gadget := service
						claimSpecializationGadgetForPerk: spec fifth first
						forVerifiedUser: owner.
				weapon := service
						claimSpecializationSignatureWeaponForPerk: spec second
						forVerifiedUser: owner.
				{gadget.
					weapon} ].
	service stop.
	service := nil.
	self startInventory.
	cases
		withIndexDo: [ :spec :index | 
			| owner gadget weapon loadout stats |
			owner := spec first.
			gadget := (claims at: index) first.
			weapon := (claims at: index) second.
			loadout := service specializationLoadoutForVerifiedUser: owner.
			self
				assert: (loadout definition perkAt: spec second) evidence
				equals: spec fourth.
			self
				assert: (service
						claimSpecializationSignatureWeaponForPerk: spec second
						forVerifiedUser: owner) itemIdentifier
				equals: weapon itemIdentifier.
			self assert: weapon displayName equals: spec third.
			self
				assert: (service
						signatureWeaponDamageMultiplierFor: weapon itemIdentifier
						forVerifiedUser: owner)
				closeTo: 1.40.
			self
				assert: (loadout gadgetUpgradePerksForType: gadget definitionIdentifier) size
				equals: 2.
			self
				assert: (loadout resolvedGadgetUpgradesForType: gadget definitionIdentifier) size
				equals: spec seventh.
			stats := service
					workbookGadgetStatsFor: gadget itemIdentifier
					forVerifiedUser: owner.
			spec sixth
				do: [ :track | self assert: (stats at: track first) closeTo: track third ].
			service
				selectSpecialization: spec first
				perks: {spec second}
				forVerifiedUser: owner.
			stats := service
					workbookGadgetStatsFor: gadget itemIdentifier
					forVerifiedUser: owner.
			spec sixth
				do: [ :track | self assert: (stats at: track first) closeTo: track second ].
			self
				assert: (service
						signatureWeaponDamageMultiplierFor: weapon itemIdentifier
						forVerifiedUser: owner)
				equals: 1 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testAllWorkbookSpecializationGadgetRewardsResolveToTheirRegisteredItemTypes [
	| catalog store owner rows |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	owner := 'all-specialization-gadget-rewards'.
	rows := #(#('Sharpshooter' 'sharpshooter.tactician' 'gadget.workbook.drone.tactician') #('Survivalist' 'survivalist.mender' 'gadget.workbook.seeker.mender') #('Technician' 'technician.artificer' 'gadget.workbook.hive.artificer') #('Gunner' 'gunner.banshee' 'gadget.workbook.pulse.banshee') #('Demolitionist' 'demolitionist.artilleryturret' 'gadget.workbook.turret.artillery') #('Firewall' 'firewall.strikershield' 'gadget.workbook.shield.striker')).
	rows
		do: [ :row | 
			| item |
			store
				specialization: (CISpecializationSelection specialization: row first perks: {row second})
				forOwner: owner.
			item := store
					claimSpecializationGadgetForPerk: row second
					from: catalog
					forOwner: owner.
			self assert: item definitionIdentifier equals: row third ].
	self assert: (store allRowsForOwner: owner) size equals: 6
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testAllegroCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.assaultRifle.AUGA3CQC' 'allegro' nil) #('weapon.assaultRifle.named.InvisibleHand' 'weapon.assaultRifle.named.InvisibleHand.talent' 0.15)).
	self deny: ((catalog talentPoolFor: specs first first) includes: 'allegro').
	catalog talentPool: #('allegro') for: specs first first.
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: (catalog typeAt: id) slotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id modifiers |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			self
				assert: (encounter
						recordWeaponShotFrom: 'other'
						magazineCapacity: 30
						roundsBeforeShot: 30
						at: 0) isNil.
			modifiers := encounter
					recordWeaponShotFrom: id
					magazineCapacity: 30
					roundsBeforeShot: 30
					at: 1.
			self assert: (modifiers at: #rateOfFire) equals: spec third.
			self
				assert: (encounter
						recordWeaponShotFrom: id
						magazineCapacity: 30
						roundsBeforeShot: 1
						at: 10)
				equals: modifiers.
			self
				assert: (encounter
						recordWeaponShotFrom: id
						magazineCapacity: 30
						roundsBeforeShot: 0
						at: 11) isNil ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testAlpsAndHuntersFuryThresholdsAndUpgrades [
	| catalog runner loadout activate alps huntersFury |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	alps := 'brand.workbook.alpssummitarmaments'.
	huntersFury := 'huntersFury'.
	loadout := [ :family :slots | 
		slots
			collect: [ :slot | 
				| type row |
				type := catalog activeDefinitions
						detect: [ :definition | 
							(definition isKindOf: CIWorkbookFamilyGearType)
								and: [ definition gearFamilyIdentifier = family
										and: [ definition gearSlotIdentifier = slot ] ] ].
				row := CIInventoryReadStore new
						grantItem: type id
						type: type id
						values: (runner
								generationValuesFor: type generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'families'
						using: [ 0 ].
				row equippedSlotIdentifier: slot.
				row ] ].
	activate := [ :family :slots :mode | 
		(CILoadoutFamilyEvaluator new
			evaluateRows: (loadout value: family value: slots)
			catalogue: catalog
			mode: mode) detect: [ :activation | activation family id = family ] ].
	#('Percussive Maintenance' 'Motherly Love')
		do: [ :name | 
			| type |
			type := catalog
					typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier.
			self assert: type gearFamily identicalTo: (catalog gearFamilyAt: alps) ].
	#(0 1 2 3)
		do: [ :count | 
			#(pve pvp)
				do: [ :mode | 
					| activation |
					activation := activate
							value: alps
							value: (#('Mask' 'Gloves' 'KneePads') first: count)
							value: mode.
					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: ((mode = #pve ifTrue: [ #(0.18 0.30 0.30) ] ifFalse: [ #(0.18 0.30 0.30) ])
								first: count) ] ].
	#(1 2 3)
		do: [ :count | 
			| activation |
			activation := activate
					value: huntersFury
					value: (#('Mask' 'Chest' 'Backpack') first: count)
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: (2 to: count) asArray.
			self
				assert: (activation apexPredatorWeaponDamageMultiplierAt: 1 activeStacks: 5)
				equals: 1.
			self
				assertEmpty: (activation apexPredatorEffectsOnKillWithWeapon: true targetDebuffed: true) ].
	#(#('Mask' 'Gloves' 'KneePads' 'Chest') #('Mask' 'Gloves' 'KneePads' 'Backpack') #('Mask' 'Gloves' 'Chest' 'Backpack'))
		withIndexDo: [ :slots :index | 
			| activation effect |
			activation := activate
					value: huntersFury
					value: slots
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: #(2 3 4).
			self
				assert: (activation modifiers collect: #magnitude) asArray
				equals: #(0.15 0.15 0.20 0.50).
			effect := activation
					apexPredatorEffectsOnKillWithWeapon: true
					targetDebuffed: true.
			self
				assert: (effect at: #stackDurationSeconds)
				equals: (#(30 10 30) at: index).
			self
				assert: (effect at: #disorientRadiusMetres)
				equals: (#(5 10 10) at: index).
			self assert: (effect at: #maximumStacks) equals: 5.
			self
				assertEmpty: (activation apexPredatorEffectsOnKillWithWeapon: false targetDebuffed: true).
			self
				assertEmpty: (activation apexPredatorEffectsOnKillWithWeapon: true targetDebuffed: false).
			self
				assert: (activation apexPredatorWeaponDamageMultiplierAt: 15 activeStacks: 0)
				closeTo: 1.20.
			self
				assert: (activation apexPredatorWeaponDamageMultiplierAt: 15.01 activeStacks: 2)
				closeTo: 1.1025.
			self
				assert: (activation apexPredatorWeaponDamageMultiplierAt: 15 activeStacks: 6)
				closeTo: 1.531537875 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testArdentCombatEventsAfterReload [
	| catalog type store id item encounter application shot |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'weapon.lmg.exotic.IronLung'.
	store := CIInventoryReadStore new.
	id := 'generated-iron-lung'.
	self startInventory.
	item := store
			grantItem: id
			type: type id
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			forOwner: id
			using: [ 0.5 ].
	self assert: item talentIdentifier equals: type id , '.talent'.
	self assert: type baseMagazineCapacity equals: 50.
	service replaceReadRows: {item} forOwner: id.
	service
		equipWeapon: id
		inSlot: type slotIdentifier
		forVerifiedUser: id.
	service stop.
	service := nil.
	self startInventory.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: encounter evidence equals: 'Weapons Named + Exotics!E122'.
	shot := [ :target :time | 
		encounter
			ardentShotFrom: id
			enemyHit: target
			at: time ].
	self
		assert: (encounter
				ardentShotFrom: 'other'
				enemyHit: 'enemy'
				at: 0) isNil.
	self assert: encounter ardentHeat equals: 0.
	24 timesRepeat: [ self assert: (shot value: nil value: 1) isNil ].
	self assert: encounter ardentHeat equals: 24.
	self assert: (shot value: 'enemy' value: 2) isNil.
	self assert: (encounter ardentHeatDescription read: encounter) equals: 25.
	self assert: (shot value: nil value: 3) isNil.
	application := shot value: 'enemy' value: 4.
	self assert: application statusIdentifier equals: #burn.
	self assert: application targetIdentifier equals: 'enemy'.
	self assert: application durationSeconds isNil.
	self assert: encounter ardentHeat equals: 25.
	encounter recordArdentIdleHeatLoss: 2 at: 5.
	self assert: encounter ardentHeat equals: 23.
	2 timesRepeat: [ self assert: (shot value: 'enemy' value: 6) isNil ].
	self assert: (shot value: 'enemy' value: 7) notNil.
	encounter recordArdentReloadFrom: 'other' at: 8.
	encounter
		recordArdentSwapFrom: id
		to: id
		at: 8.
	self assert: encounter ardentHeat equals: 25.
	encounter recordArdentReloadFrom: id at: 9.
	self assert: encounter ardentHeat equals: 0.
	self assert: (shot value: 'enemy' value: 10) isNil.
	encounter
		recordArdentSwapFrom: id
		to: 'other'
		at: 11.
	self assert: encounter ardentHeat equals: 0.
	shot value: nil value: 12.
	encounter recordArdentIdleHeatLoss: 3 at: 13.
	self assert: encounter ardentHeat equals: 0.
	shot value: nil value: 14.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: encounter ardentHeat equals: 0
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testArmorKitOwnerEffectsPreserveWorkbookValuesAndMissingValues [
	| catalog cases |
	catalog := CIGameItemTypes buildCatalog.
	cases := #(#('Sharpshooter' 'sharpshooter.emegencycleanse' #(#(repair onUse 1 nil #()) #(removeStatusEffects onUse nil nil #()) #(statusResistance timed nil 20 #(bleed poison burn)))) #('Gunner' 'gunner.hardenedarmorkits' #(#(armorRepair onUse 1 nil #()) #(bonusArmor timed 0.30 10 #()))) #('Demolitionist' 'demolitionist.stimulantpatch' #(#(repair onUse 1 nil #()) #(weaponHandling timed 0.30 15 #()))) #('Firewall' 'firewall.extracellularmatrixmesh' #(#(armorRepair overTime 2 10 #()) #(healthRecovery overTime 2 10 #())))).
	cases
		do: [ :row | 
			| encounter effects |
			encounter := self
					armorKitEncounterIn: catalog
					named: row first
					selected: {row second}.
			effects := encounter armorKitEffectsForRecipient: #self atDistance: nil.
			self
				assert: (effects
						collect: [ :each | 
							{each kind.
								each timing.
								each fraction.
								each durationSeconds.
								each statuses} ])
				equals: row third.
			self
				assertEmpty: (encounter armorKitEffectsForRecipient: #groupMember atDistance: 0) ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testArmorKitRecipientsHonorSelectionAndWorkbookRanges [
	| catalog survivalist technician inactive repair proxyEffect |
	catalog := CIGameItemTypes buildCatalog.
	survivalist := self
			armorKitEncounterIn: catalog
			named: 'Survivalist'
			selected: #('survivalist.distributedrepair').
	technician := self
			armorKitEncounterIn: catalog
			named: 'Technician'
			selected: #('technician.emergencypatch').
	inactive := self
			armorKitEncounterIn: catalog
			named: 'Survivalist'
			selected: #().
	repair := (survivalist armorKitEffectsForRecipient: #self atDistance: nil)
			first.
	self assert: repair kind equals: #repair.
	self assert: repair timing equals: #overTime.
	self assert: repair durationSeconds equals: 5.
	self assert: repair fraction isNil.
	repair := (survivalist armorKitEffectsForRecipient: #groupMember atDistance: 20)
			first.
	self assert: repair recipient equals: #groupMember.
	self assert: repair timing equals: #overTime.
	self assert: repair durationSeconds equals: 5.
	self assert: repair fraction isNil.
	self
		assertEmpty: (survivalist armorKitEffectsForRecipient: #groupMember atDistance: 20.01).
	self
		assertEmpty: (survivalist armorKitEffectsForRecipient: #groupMember atDistance: nil).
	self
		assertEmpty: (survivalist armorKitEffectsForRecipient: #friendlySkillProxy atDistance: 1).
	self
		assertEmpty: (inactive armorKitEffectsForRecipient: #groupMember atDistance: 1).
	proxyEffect := (technician
			armorKitEffectsForRecipient: #friendlySkillProxy
			atDistance: 10) first.
	self assert: proxyEffect kind equals: #shareBaseKit.
	self assert: proxyEffect timing equals: #baseKit.
	self assert: proxyEffect fraction isNil.
	self
		assertEmpty: (technician armorKitEffectsForRecipient: #friendlySkillProxy atDistance: 10.01).
	self
		assertEmpty: (technician armorKitEffectsForRecipient: #groupMember atDistance: 1).
	self
		assertEmpty: (technician armorKitEffectsForRecipient: #self atDistance: nil)
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testArtificerExpertiseAddsFromBaseBuffAmountAtEveryTier [
	| catalog variant rule stats |
	catalog := CIGameItemTypes buildCatalog.
	variant := (catalog gadgetFamilyNamed: 'Hive') variantNamed: 'Artificer'.
	rule := variant expertiseRule.
	self assert: rule evidence equals: 'Skill List!M151'.
	self assert: rule operation equals: #additive.
	self assert: (rule buffAmountAtTier: 0 grade: 2) closeTo: 0.102.
	self assert: (rule buffAmountAtTier: 1 grade: 0) closeTo: 0.20.
	self assert: (rule buffAmountAtTier: 1 grade: 5) closeTo: 0.205.
	self assert: (rule buffAmountAtTier: 6 grade: 30) closeTo: 0.73.
	self assert: (rule buffAmountAtTier: #overcharge grade: 30) closeTo: 0.83.
	stats := variant knownStatsAtTier: 1.
	self assert: (stats at: 'Buff Amount') closeTo: 0.20.
	self assert: (stats at: 'Skill Repair') closeTo: 0.10.
	self assert: (stats at: 'Buff Duration') equals: 10
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testAttributeCataloguePreservesScopeMissingValuesAndConflicts [
	| attributes rifle value gearMod notes |
	attributes := CIGameItemTypes buildCatalog attributeCatalogue.
	self assert: (attributes definitionsIn: #gearMod) size equals: 11.
	self assert: (attributes definitionsIn: #watch) size equals: 16.
	self assert: (attributes definitionsIn: #statusImmunity) size equals: 10.
	value := (attributes definitionAt: 'weapon.damage') valueFor: #prototypeMaximum.
	self assert: value magnitude equals: 0.225.
	self assert: value unit equals: #fraction.
	self assert: value evidence equals: 'Attribute Info!F2'.
	rifle := attributes definitionAt: 'weapon.class.rifle'.
	self assert: (rifle valueFor: #standardMaximum) status equals: #documented.
	self assert: (rifle valueFor: #standardMaximum) magnitude equals: 0.34.
	self assert: (rifle valueFor: #standardMaximum) rawText equals: '34'.
	self assert: (rifle valueFor: #prototypeMaximum) status equals: #documented.
	self assert: (rifle valueFor: #prototypeMaximum) magnitude equals: 0.51.
	self assert: (rifle valueFor: #weaponsTabMaximum) magnitude equals: 0.17.
	self assert: (rifle valueFor: #prototypeMaximum) rawText equals: '51%%'.
	self
		assert: ((attributes definitionAt: 'weapon.class.pistol') valueFor: #standardMaximum)
				status
		equals: #inapplicable.
	self
		assert: ((attributes definitionAt: 'weapon.minor.optimalRange')
				valueFor: #prototypeMaximum) status
		equals: #unspecified.
	gearMod := attributes definitionAt: 'gearMod.criticalHitChance'.
	self assert: (gearMod valueFor: #standardMaximum) magnitude equals: 0.06.
	self assert: (gearMod valueFor: #prototypeMaximum) magnitude isNil.
	value := (attributes definitionAt: 'immunity.shock')
			valueFor: #immunityThreshold.
	self assert: value magnitude equals: 0.86.
	notes := (attributes definitionAt: 'immunity.shock') notes.
	self assert: (notes first includesSubstring: 'most enemies').
	self
		assert: ((attributes ruleAt: 'skillEfficiency') parameters at: #affectedStats) size
		equals: 6.
	self
		assert: ((attributes ruleAt: 'expertise.skill') parameters at: #exception)
		equals: #Achilles
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testBTSUDataglovesGeneratesAndReloads [
	| catalog type layout talent rule path store item |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'gear.gloves.exotic.BTSUDatagloves'.
	layout := type generationLayout.
	talent := (type magritteDescription children
			detect: [ :description | description label = 'Fixed talent' ]) read: type.
	rule := (talent magritteDescription children
			detect: [ :description | description label = 'Gadget talent rule' ])
			read: talent.
	self
		assert: rule
		identicalTo: (catalog namedGearReferenceAt: 'BTSU Datagloves') gadgetTalentRule.
	self
		assert: (talent parameters at: #hiveHastePerUtility)
		equals: (rule hiveHasteAtGadgetTier: 1).
	self assert: layout slots first fixedValue equals: 1.
	self
		assert: layout slots second eligibleAttributeIds asArray
		equals: #('gear.minor.skillHaste').
	self assert: layout slots second minimum equals: 0.06.
	self assert: layout slots second maximum equals: 0.12.
	self
		assert: layout slots third eligibleAttributeIds asArray
		equals: #('gear.minor.repairSkills').
	self assert: layout slots third minimum equals: 0.078.
	self assert: layout slots third maximum equals: 0.20.
	self assert: layout hasModSocketLayout.
	self assertEmpty: layout modSockets.
	path := (directory / 'btsu-datagloves.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	store
		grantItem: 'btsu'
		type: type id
		values: {'minor1' -> 0.06.
				'minor2' -> 0.20} asDictionary
		from: catalog
		forOwner: 'btsu-owner'.
	item := ((CIInventorySnapshotStore at: path) allRowsForOwner: 'btsu-owner')
			first.
	self assert: item talentIdentifier equals: talent id.
	self assert: (item rolledAttributes collect: #value) equals: #(0.06 0.20).
	self assertEmpty: item modSlots
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testBackfireCombatEventsAfterReload [
	| catalog type store id owner item kneesType knees parkour encounter damage bonus bleed |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'weapon.smg.exotic.Backfire'.
	store := CIInventoryReadStore new.
	id := 'generated-backfire'.
	owner := 'backfire-owner'.
	self startInventory.
	item := store
			grantItem: id
			type: type id
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			forOwner: owner
			using: [ 0.5 ].
	self assert: item talentIdentifier equals: type id , '.talent'.
	kneesType := catalog typeAt: 'gear.kneepads.exotic.NinjaBikeMessengerKneepads'.
	knees := store
			grantItem: 'parkour-knees'
			type: kneesType id
			values: (CIGearCatalogRunner new
					generationValuesFor: kneesType generationLayout
					layoutBoundary: #maximum)
			from: catalog
			forOwner: owner.
	knees equippedSlotIdentifier: 'Knees'.
	service
		replaceReadRows: {item.
				knees}
		forOwner: owner.
	service
		equipWeapon: id
		inSlot: type slotIdentifier
		forVerifiedUser: owner.
	service stop.
	service := nil.
	self startInventory.
	parkour := service
			gearTalentEncounterFor: 'parkour-knees'
			forVerifiedUser: owner
			mode: #pve.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: owner.
	self assert: encounter evidence equals: 'Weapons Named + Exotics!E128'.
	damage := [ :time | 
		encounter
			recordBackfireDamageFrom: id
			toEnemy: 'enemy'
			amount: 100
			at: time ].
	bonus := [ :time | encounter backfireCriticalHitDamageBonusFrom: id at: time ].
	self
		assert: (encounter
				reloadBackfireFrom: id
				owner: owner
				viaParkour: false
				at: 0) isNil.
	self
		deny: (encounter
				recordBackfireDamageFrom: 'other'
				toEnemy: 'enemy'
				amount: 100
				at: 0).
	self
		deny: (encounter
				recordBackfireDamageFrom: id
				toEnemy: nil
				amount: 100
				at: 0).
	self
		deny: (encounter
				recordBackfireDamageFrom: id
				toEnemy: 'enemy'
				amount: 0
				at: 0).
	self assert: (bonus value: 0) equals: 0.
	self assert: (damage value: 0).
	self assert: (bonus value: 0) equals: 2 / 100.
	bleed := encounter
			reloadBackfireFrom: id
			owner: owner
			viaParkour: false
			at: 0.
	self assert: bleed armorDamageFraction equals: 5 / 1000.
	98 timesRepeat: [ damage value: 1 ].
	self assert: (bonus value: 1) equals: 198 / 100.
	damage value: 2.
	damage value: 3.
	self assert: (bonus value: 3) equals: 2.
	self
		assert: (encounter backfireCriticalHitDamageBonusFrom: 'other' at: 3)
		equals: 0.
	self
		assert: (encounter
				reloadBackfireFrom: 'other'
				owner: owner
				viaParkour: false
				at: 3) isNil.
	#(vault coverToCover)
		do: [ :move | 
			| effects |
			effects := parkour parkourEffectsOnCompletedMove: move drawnWeapon: id.
			self assert: (effects at: #reloadWeaponIdentifier) equals: id.
			self assert: (effects at: #bonusArmorFraction) equals: 0.25.
			self assert: (effects at: #durationSeconds) equals: 5.
			self
				assert: (encounter
						reloadBackfireFrom: (effects at: #reloadWeaponIdentifier)
						owner: owner
						viaParkour: (effects at: #reloadViaParkour)
						at: 3) isNil ].
	self assert: (bonus value: 3) equals: 2.
	bleed := encounter
			reloadBackfireFrom: id
			owner: owner
			viaParkour: false
			at: 3.
	self assert: bleed statusIdentifier equals: #bleed.
	self assert: bleed targetIdentifier equals: owner.
	self assert: bleed durationSeconds equals: 10.
	self assert: (bleed armorDamageFractionDescription read: bleed) equals: 1 / 2.
	self assert: (bonus value: 9.99) equals: 2.
	self assert: (bonus value: 10) equals: 198 / 100.
	self assert: (bonus value: 11) equals: 2 / 100.
	self assert: (bonus value: 12) equals: 0.
	self assert: bleed armorDamageFraction equals: 1 / 2.
	damage value: 13.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: owner.
	self assert: (bonus value: 0) equals: 0
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testBackupBoomstickGeneratesAsShotgunInSidearmSlot [
	| catalog weapon item |
	catalog := CIGameItemTypes buildCatalog.
	weapon := catalog typeAt: 'weapon.workbook.backupBoomstick'.
	self assert: weapon statisticsReference weaponClass equals: #shotgun.
	item := CIItemGenerator new
			generate: 'backupBoomstick'
			type: weapon id
			values: Dictionary new
			from: catalog
			using: [ 0 ].
	self assert: (item permitsCapturedEquipmentSlot: 'LeftHandWeapon').
	self deny: (item permitsCapturedEquipmentSlot: 'RangedWeapon').
	self assert: item comparisonStats first statIdentifier equals: 'weaponDamage'.
	self assert: item comparisonStats first value equals: 0.17
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testBadgerAndUmbraThresholdsAndUpgrades [
	| catalog runner loadout activate badger umbraInitiative variant |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	badger := CIWorkbookFamilyData brandIdentifierFor: 'Badger Tuff'.
	umbraInitiative := 'umbraInitiative'.
	loadout := [ :family :slots | 
		slots
			collect: [ :slot | 
				| type row |
				type := catalog activeDefinitions
						detect: [ :definition | 
							(definition isKindOf: CIWorkbookFamilyGearType)
								and: [ definition gearFamilyIdentifier = family
										and: [ definition gearSlotIdentifier = slot ] ] ].
				row := CIInventoryReadStore new
						grantItem: type id
						type: type id
						values: (runner
								generationValuesFor: type generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'families'
						using: [ 0 ].
				row equippedSlotIdentifier: slot.
				row ] ].
	activate := [ :family :slots :mode | 
		(CILoadoutFamilyEvaluator new
			evaluateRows: (loadout value: family value: slots)
			catalogue: catalog
			mode: mode) detect: [ :activation | activation family id = family ] ].
	#(pve pvp)
		do: [ :mode | 
			(0 to: 3)
				do: [ :count | 
					| activation expected |
					activation := activate
							value: badger
							value: (#('Mask' 'Gloves' 'KneePads') first: count)
							value: mode.
					expected := mode = #pve
							ifTrue: [ #(0.12 0.10 0.15) ]
							ifFalse: [ #(0.10 0.12 0.14) ].
					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: (expected first: count) ] ].
	variant := catalog
			typeAt: (catalog namedGearReferenceAt: 'Zero F’s') itemDefinitionIdentifier.
	self assert: variant gearFamily identicalTo: (catalog gearFamilyAt: badger).
	(1 to: 3)
		do: [ :count | 
			| activation |
			activation := activate
					value: umbraInitiative
					value: (#('Mask' 'Chest' 'Backpack') first: count)
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: (2 to: count) asArray.
			self
				assertEmpty: (activation umbraWeaponBonusesAtLightStacks: 10 inCover: false) ].
	#(#('Mask' 'Gloves' 'KneePads' 'Chest') #('Mask' 'Gloves' 'KneePads' 'Backpack') #('Mask' 'Gloves' 'Chest' 'Backpack'))
		withIndexDo: [ :slots :index | 
			| activation cover outside sprint peace bonuses |
			activation := activate
					value: umbraInitiative
					value: slots
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: #(2 3 4).
			self
				assert: (activation modifiers collect: #magnitude) asArray
				equals: #(0.15 0.30).
			cover := activation
					umbraEffectsForOneSecondFromShadows: 15
					light: 45
					inCover: true
					inCombat: true
					sprinting: false.
			self assert: (cover at: #lightStacks) equals: (#(65 50 65) at: index).
			self assert: (cover at: #shadowsStacks) equals: 5.
			self assert: (cover at: #armorRegen) equals: 0.08.
			outside := activation
					umbraEffectsForOneSecondFromShadows: 45
					light: 15
					inCover: false
					inCombat: true
					sprinting: false.
			self assert: (outside at: #shadowsStacks) equals: (#(50 65 65) at: index).
			self assert: (outside at: #lightStacks) equals: 13.
			sprint := activation
					umbraEffectsForOneSecondFromShadows: 45
					light: 15
					inCover: false
					inCombat: true
					sprinting: true.
			self assert: (sprint at: #lightStacks) equals: 14.
			peace := activation
					umbraEffectsForOneSecondFromShadows: 45
					light: 0
					inCover: false
					inCombat: false
					sprinting: false.
			self assert: (peace at: #shadowsStacks) equals: 45.
			self assert: (peace at: #lightStacks) equals: 0.
			self
				assertEmpty: (activation umbraWeaponBonusesAtLightStacks: 10 inCover: true).
			bonuses := activation umbraWeaponBonusesAtLightStacks: 10 inCover: false.
			self assert: (bonuses at: #criticalHitDamage) equals: 0.12.
			self assert: (bonuses at: #rateOfFire) equals: 0.04 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testBeaconGeneratesAndReloads [
	| catalog type layout talent path store item |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'gear.chest.exotic.Beacon'.
	layout := type generationLayout.
	talent := (type magritteDescription children
			detect: [ :description | description label = 'Fixed talent' ]) read: type.
	self assert: talent identicalTo: (catalog talentAt: 'bond').
	self assert: (talent parameters at: #allyRadiusMetres) equals: 10.
	self assert: (talent parameters at: #buffGroupPolicy) equals: #highestOnly.
	self assert: (layout slots collect: #role) equals: #(core minor minor).
	self assert: (layout slots collect: #minimum) equals: #(0.015 0.012 0.06).
	self assert: (layout slots collect: #maximum) equals: #(0.15 0.06 0.12).
	self assert: (layout modSockets collect: #id) equals: #('gearMod1').
	path := (directory / 'beacon.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	store
		grantItem: 'beacon'
		type: type id
		values: {'core' -> 0.10.
				'minor1' -> 0.012.
				'minor2' -> 0.12} asDictionary
		from: catalog
		forOwner: 'beacon-owner'.
	item := ((CIInventorySnapshotStore at: path) allRowsForOwner: 'beacon-owner')
			first.
	self assert: item talentIdentifier equals: talent id.
	self assert: (item rolledAttributes collect: #value) equals: #(0.012 0.12).
	self assert: item modSlots size equals: 1
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testBehindYouCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.rifle.ACRSS' 'behindYou' 1.20) #('weapon.rifle.named.Whisper' 'weapon.rifle.named.Whisper.talent' 1.20) #('weapon.marksmanRifle.named.Brutus' 'weapon.marksmanRifle.named.Brutus.talent' 1.25)).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: (catalog typeAt: id) slotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: id
						targetAimingAtWearer: true
						at: 0)
				equals: 1.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: 'other'
						targetAimingAtWearer: false
						at: 1)
				equals: 1.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: id
						targetAimingAtWearer: false
						at: 2)
				closeTo: spec third.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: id
						targetAimingAtWearer: true
						at: 3)
				equals: 1.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: id
						targetAimingAtWearer: nil
						at: 4)
				equals: 1 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testBelstoneAndVirtuosoThresholdsAndUpgrades [
	| catalog runner loadout activate belstone virtuoso |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	belstone := CIWorkbookFamilyData brandIdentifierFor: 'Belstone Armory'.
	virtuoso := 'virtuoso'.
	loadout := [ :family :slots | 
		slots
			collect: [ :slot | 
				| type row |
				type := catalog activeDefinitions
						detect: [ :definition | 
							(definition isKindOf: CIWorkbookFamilyGearType)
								and: [ definition gearFamilyIdentifier = family
										and: [ definition gearSlotIdentifier = slot ] ] ].
				row := CIInventoryReadStore new
						grantItem: type id
						type: type id
						values: (runner
								generationValuesFor: type generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'families'
						using: [ 0 ].
				row equippedSlotIdentifier: slot.
				row ] ].
	activate := [ :family :slots :mode | 
		(CILoadoutFamilyEvaluator new
			evaluateRows: (loadout value: family value: slots)
			catalogue: catalog
			mode: mode) detect: [ :activation | activation family id = family ] ].
	#(pve pvp)
		do: [ :mode | 
			(0 to: 3)
				do: [ :count | 
					| activation expected |
					activation := activate
							value: belstone
							value: (#('Mask' 'Gloves' 'KneePads') first: count)
							value: mode.
					expected := mode = #pve
							ifTrue: [ #(0.01 1 0.36) ]
							ifFalse: [ #(0.01 1 0.20) ].
					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: (expected first: count) ] ].
	#('Liquid Engineer' 'Everyday Carrier')
		do: [ :name | 
			| variant |
			variant := catalog
					typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier.
			self assert: variant gearFamily identicalTo: (catalog gearFamilyAt: belstone) ].
	(1 to: 3)
		do: [ :count | 
			| activation |
			activation := activate
					value: virtuoso
					value: (#('Mask' 'Chest' 'Backpack') first: count)
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: (2 to: count) asArray.
			self
				assertEmpty: (activation
						symphonyOnKillAtMetres: 25
						stacks: 0
						qualifiesForStack: true
						talentActive: false) ].
	#(#('Mask' 'Gloves' 'KneePads' 'Chest') #('Mask' 'Gloves' 'KneePads' 'Backpack') #('Mask' 'Gloves' 'Chest' 'Backpack'))
		withIndexDo: [ :slots :index | 
			| activation threshold weaponBonus close far pending combined active |
			activation := activate
					value: virtuoso
					value: slots
					value: #pve.
			threshold := #(4 3 3) at: index.
			weaponBonus := #(0.80 0.40 0.80) at: index.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: #(2 3 4).
			self
				assert: (activation modifiers collect: #magnitude) asArray
				equals: #(0.15 0.15 0.15).
			close := activation
					symphonyOnKillAtMetres: 25
					stacks: 0
					qualifiesForStack: false
					talentActive: false.
			self assert: (close at: #profiles) keys asArray equals: #(close).
			self
				assert: (((close at: #profiles) at: #close) at: #headshotDamage)
				equals: 0.30.
			self
				assert: ((((close at: #profiles) at: #close) at: #weaponDamageByClass) at: #rifle)
				equals: weaponBonus.
			far := activation
					symphonyOnKillAtMetres: 25.1
					stacks: 0
					qualifiesForStack: false
					talentActive: false.
			self assert: (far at: #profiles) keys asArray equals: #(far).
			self assert: (((far at: #profiles) at: #far) at: #bonusArmor) equals: 0.25.
			self
				assert: ((((far at: #profiles) at: #far) at: #weaponDamageByClass) at: #smg)
				equals: weaponBonus.
			pending := activation
					symphonyOnKillAtMetres: 25
					stacks: threshold - 2
					qualifiesForStack: true
					talentActive: false.
			self assert: (pending at: #stacks) equals: threshold - 1.
			self deny: (pending at: #combinedTriggered).
			combined := activation
					symphonyOnKillAtMetres: 26
					stacks: threshold - 1
					qualifiesForStack: true
					talentActive: false.
			self assert: (combined at: #combinedTriggered).
			self assert: (combined at: #durationSeconds) equals: 15.
			self
				assert: (((combined at: #profiles) at: #far) at: #bonusArmor)
				equals: 0.375.
			self
				assert: (((((combined at: #profiles) at: #close) at: #weaponDamageByClass) at: #rifle)
						- (weaponBonus * 1.5)) abs < 0.00001.
			active := activation
					symphonyOnKillAtMetres: 25
					stacks: threshold - 1
					qualifiesForStack: true
					talentActive: true.
			self assert: (active at: #stacks) equals: threshold - 1.
			self deny: (active at: #combinedTriggered) ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testBigGameHunterCombatEvents [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.assaultRifle.exotic.TheBighorn' 'weapon.assaultRifle.exotic.TheBighorn.talent')).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: (catalog typeAt: id) slotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id shot stacks |
			id := spec first.
			encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
			self
				assert: (encounter
						bigGameHunterShotFrom: id
						scoped: false
						at: 0) isNil.
			self
				assert: (encounter
						bigGameHunterShotFrom: 'other'
						scoped: true
						at: 0) isNil.
			shot := encounter
					bigGameHunterShotFrom: id
					scoped: true
					at: 0.
			self assert: (shot at: #fireMode) equals: #semiAutomatic.
			self assert: 100 * (shot at: #weaponDamageMultiplier) equals: 450.
			stacks := [ :seconds | (encounter bigGameHunterBonusesAt: seconds) at: #headshotStacks ].
			encounter recordBigGameHunterHeadshotFrom: 'other' at: 1.
			24 timesRepeat: [ encounter recordBigGameHunterHeadshotFrom: id at: 1 ].
			self assert: (stacks value: 10) equals: 24.
			encounter recordBigGameHunterHeadshotFrom: id at: 10.
			self
				assert: ((encounter bigGameHunterBonusesAt: 13.99) at: #headshotDamage)
				closeTo: 1.50.
			self assert: (stacks value: 14) equals: 15.
			self assert: (stacks value: 18) equals: 5.
			self assert: (stacks value: 22) equals: 0.
			25 timesRepeat: [ encounter recordBigGameHunterHeadshotFrom: id at: 23 ].
			encounter recordBigGameHunterHeadshotFrom: id at: 24.
			self assert: ((encounter bigGameHunterBonusesAt: 24) at: #nextDecayAt) isNil.
			self assert: (stacks value: 27) equals: 25.
			encounter recordBigGameHunterObservedDecayAt: 28.
			self assert: (stacks value: 28) equals: 15.
			self assert: (stacks value: 36) equals: 0 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testBinaryTriggerCombatEventsAfterReload [
	| catalog store variants |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	variants := #(#('Ruthless' 'Weapons Named + Exotics!E150') #('Merciless' 'Weapons Named + Exotics!E152')).
	self startInventory.
	variants
		do: [ :spec | 
			| type id item |
			id := spec first.
			type := catalog typeAt: 'weapon.rifle.exotic.' , id.
			item := store
					grantItem: id
					type: type id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ 0.5 ].
			self assert: item talentIdentifier equals: type id , '.talent'.
			service replaceReadRows: {item} forOwner: id.
			service
				equipWeapon: id
				inSlot: type slotIdentifier
				forVerifiedUser: id ].
	service stop.
	service := nil.
	self startInventory.
	variants
		do: [ :spec | 
			| id encounter fire outcome |
			id := spec first.
			encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
			self assert: encounter evidence equals: spec second.
			fire := [ :edge :target | 
				encounter
					binaryTriggerShotFrom: id
					edge: edge
					enemy: target
					at: 1 ].
			self
				assert: (encounter
						binaryTriggerShotFrom: 'other'
						edge: #pull
						enemy: 'a'
						at: 0) isNil.
			self assert: (fire value: #release value: 'a') isNil.
			self assert: (fire value: #pull value: 'a') damageMultiplier equals: 1.
			self assert: (fire value: #pull value: 'b') isNil.
			self assert: (fire value: #release value: 'b') damageMultiplier equals: 1.
			self assert: (fire value: #pull value: nil) notNil.
			self assert: (fire value: #release value: 'a') notNil.
			self assert: encounter binaryTriggerStacks equals: 0.
			7
				timesRepeat: [ self assert: (fire value: #pull value: 'a') explosionRadiusMetres isNil.
					self assert: (fire value: #release value: 'a') damageMultiplier equals: 1 ].
			self
				assert: (encounter binaryTriggerStacksDescription read: encounter)
				equals: 7.
			self assert: (fire value: #pull value: nil) damageMultiplier equals: 1.
			self assert: encounter binaryTriggerStacks equals: 7.
			outcome := fire value: #release value: 'b'.
			self assert: outcome damageMultiplier equals: 6.
			self
				assert: (outcome explosionRadiusMetresDescription read: outcome)
				equals: 7.
			self assert: outcome explosionWeaponDamageMultiplier equals: 5.
			self assert: encounter binaryTriggerStacks equals: 0.
			7
				timesRepeat: [ fire value: #pull value: 'a'.
					fire value: #release value: 'a' ].
			self assert: (fire value: #pull value: 'a') damageMultiplier equals: 6.
			self assert: (fire value: #release value: 'a') damageMultiplier equals: 1.
			self assert: encounter binaryTriggerStacks equals: 0.
			fire value: #pull value: 'a'.
			encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
			self assert: (fire value: #release value: 'a') isNil.
			self assert: encounter binaryTriggerStacks equals: 0 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testBirdieQuickFixPackGeneratesAndReloads [
	| catalog type layout talent rule path store item |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'gear.backpack.exotic.BirdiesQuickFixPack'.
	layout := type generationLayout.
	talent := (type magritteDescription children
			detect: [ :description | description label = 'Fixed talent' ]) read: type.
	rule := (talent magritteDescription children
			detect: [ :description | description label = 'Gadget talent rule' ])
			read: talent.
	self
		assert: rule
		identicalTo: (catalog namedGearReferenceAt: 'Birdie''s Quick Fix Pack') gadgetTalentRule.
	self
		assert: (talent parameters at: #hiveEfficiencyBonus)
		equals: rule hiveEfficiencyBonus.
	self assert: layout slots first fixedValue equals: 1.
	self
		assert: layout slots second eligibleAttributeIds asArray
		equals: #('gear.minor.skillHaste').
	self assert: layout slots second minimum equals: 0.06.
	self assert: layout slots second maximum equals: 0.12.
	self
		assert: layout slots third eligibleAttributeIds asArray
		equals: #('gear.minor.repairSkills').
	self assert: layout slots third minimum equals: 0.078.
	self assert: layout slots third maximum equals: 0.20.
	self assert: (layout modSockets collect: #id) equals: #('gearMod1').
	path := (directory / 'birdies-quick-fix-pack.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	store
		grantItem: 'birdie'
		type: type id
		values: {'minor1' -> 0.06.
				'minor2' -> 0.20} asDictionary
		from: catalog
		forOwner: 'birdie-owner'.
	item := ((CIInventorySnapshotStore at: path) allRowsForOwner: 'birdie-owner')
			first.
	self assert: item talentIdentifier equals: talent id.
	self assert: (item rolledAttributes collect: #value) equals: #(0.06 0.20).
	self assert: item modSlots size equals: 1
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testBlacklistersGeneratesAndReloads [
	| catalog type layout talent path store item |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'gear.kneepads.exotic.Blacklisters'.
	layout := type generationLayout.
	talent := (type magritteDescription children
			detect: [ :description | description label = 'Fixed talent' ]) read: type.
	self assert: talent identicalTo: (catalog talentAt: 'ostracize').
	self assert: (talent parameters at: #maximumActiveMarks) equals: 1.
	self assert: (talent parameters at: #markDurationSeconds) equals: 15.
	self assert: (layout slots collect: #role) equals: #(core minor minor).
	self assert: (layout slots collect: #minimum) equals: #(0.015 0.012 0.06).
	self assert: (layout slots collect: #maximum) equals: #(0.15 0.06 0.12).
	self assert: layout hasModSocketLayout.
	self assertEmpty: layout modSockets.
	path := (directory / 'blacklisters.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	store
		grantItem: 'blacklisters'
		type: type id
		values: {'core' -> 0.10.
				'minor1' -> 0.012.
				'minor2' -> 0.12} asDictionary
		from: catalog
		forOwner: 'blacklisters-owner'.
	item := ((CIInventorySnapshotStore at: path)
			allRowsForOwner: 'blacklisters-owner') first.
	self assert: item talentIdentifier equals: talent id.
	self assert: (item rolledAttributes collect: #value) equals: #(0.012 0.12).
	self assertEmpty: item modSlots
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testBloodsuckerAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'bloodsucker' ].
	specs := {{standard id.
				'bloodsucker'.
				#(0.10 10).
				#(0.15 2)}.
			#('gear.backpack.named.LiquidEngineer' 'perfectBloodsucker' #(0.12 10) #(0.25 2))}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Backpack'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			#(pve pvp)
				do: [ :mode | 
					| encounter profile cap bonus |
					encounter := service
							gearTalentEncounterFor: spec second
							forVerifiedUser: spec second
							mode: mode.
					profile := mode = #pve ifTrue: [ spec third ] ifFalse: [ spec fourth ].
					bonus := profile first.
					cap := profile second.
					encounter recordEnemyShotCritical: true at: 0.
					self assert: (encounter bloodsuckerBonusArmorFractionAt: 0) equals: 0.
					encounter recordBloodsuckerEnemyKillAt: 1.
					self assert: (encounter bloodsuckerBonusArmorFractionAt: 1) closeTo: bonus.
					cap - 1 timesRepeat: [ encounter recordBloodsuckerEnemyKillAt: 2 ].
					self
						assert: (encounter bloodsuckerBonusArmorFractionAt: 2)
						closeTo: bonus * cap.
					encounter recordBloodsuckerEnemyKillAt: 3.
					self
						assert: (encounter bloodsuckerBonusArmorFractionAt: 12.99)
						closeTo: bonus * cap.
					self assert: (encounter bloodsuckerBonusArmorFractionAt: 13) equals: 0.
					encounter recordBloodsuckerEnemyKillAt: 13.
					self assert: (encounter bloodsuckerBonusArmorFractionAt: 13) closeTo: bonus ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testBloodyKnucklesGeneratesAndReloads [
	| catalog type layout talent path store item |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'gear.gloves.exotic.BloodyKnuckles'.
	layout := type generationLayout.
	talent := (type magritteDescription children
			detect: [ :description | description label = 'Fixed talent' ]) read: type.
	self assert: talent identicalTo: (catalog talentAt: 'overTheTop').
	self assert: (talent parameters at: #durationSeconds) equals: 20.
	self assert: (talent parameters at: #cooldownSeconds) equals: 60.
	self assert: (layout slots collect: #role) equals: #(core minor minor).
	self assert: (layout slots collect: #minimum) equals: #(0.015 0.012 0.06).
	self assert: (layout slots collect: #maximum) equals: #(0.15 0.06 0.12).
	self assert: layout hasModSocketLayout.
	self assertEmpty: layout modSockets.
	path := (directory / 'bloodyKnuckles.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	store
		grantItem: 'bloodyKnuckles'
		type: type id
		values: {'core' -> 0.10.
				'minor1' -> 0.012.
				'minor2' -> 0.12} asDictionary
		from: catalog
		forOwner: 'bloodyKnuckles-owner'.
	item := ((CIInventorySnapshotStore at: path)
			allRowsForOwner: 'bloodyKnuckles-owner') first.
	self assert: item talentIdentifier equals: talent id.
	self assert: (item rolledAttributes collect: #value) equals: #(0.012 0.12).
	self assertEmpty: item modSlots
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testBlossomHarvestCombatEvents [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.assaultRifle.named.FirstBloom' 'weapon.assaultRifle.named.FirstBloom.talent')).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: (catalog typeAt: id) slotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id hit |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			hit := [ :remaining :seconds | 
				encounter
					blossomHarvestMultiplierOnHitFrom: id
					combinedArmorAndHealthRemaining: remaining
					maximum: 1000
					at: seconds ].
			self
				assert: (encounter
						blossomHarvestMultiplierOnHitFrom: 'other'
						combinedArmorAndHealthRemaining: 1000
						maximum: 1000
						at: 0)
				equals: 1.
			self assert: (hit value: 1000 value: 1) closeTo: 1.33.
			self assert: (hit value: 999 value: 2) closeTo: 1.297.
			self assert: (hit value: 400 value: 3) closeTo: 1.132.
			self assert: (hit value: 100 value: 4) closeTo: 1.033.
			self assert: (hit value: 99 value: 5) equals: 1.
			self assert: (hit value: 0 value: 6) equals: 1.
			self assert: (hit value: nil value: 7) isNil ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testBluescreenCombatEventsAfterReload [
	| catalog type store id item encounter firstMark refreshedMark nearby result |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'weapon.launch.bluescreen'.
	store := CIInventoryReadStore new.
	id := 'generated-bluescreen'.
	self startInventory.
	item := store
			grantItem: id
			type: type id
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			forOwner: id
			using: [ 0.5 ].
	self assert: item talentIdentifier equals: 'disruptorRounds'.
	self assert: type baseMagazineCapacity equals: 200.
	service replaceReadRows: {item} forOwner: id.
	service
		equipWeapon: id
		inSlot: type slotIdentifier
		forVerifiedUser: id.
	service stop.
	service := nil.
	self startInventory.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: encounter evidence equals: 'Weapons Named + Exotics!E120'.
	self deny: (encounter recordBluescreenHitFrom: 'other' on: 'ineligible').
	self assert: (encounter bluescreenMarkOn: 'ineligible') isNil.
	self assert: (encounter recordBluescreenHitFrom: id on: 'refresh').
	firstMark := encounter bluescreenMarkOn: 'refresh'.
	self assert: (encounter recordBluescreenHitFrom: id on: 'refresh').
	refreshedMark := encounter bluescreenMarkOn: 'refresh'.
	self deny: refreshedMark == firstMark.
	self
		assert: (refreshedMark targetIdentifierDescription read: refreshedMark)
		equals: 'refresh'.
	encounter expireBluescreenMark: firstMark.
	self assert: (encounter bluescreenMarkOn: 'refresh') == refreshedMark.
	encounter expireBluescreenMark: refreshedMark.
	self assert: (encounter bluescreenMarkOn: 'refresh') isNil.
	self
		assertEmpty: (encounter
				bluescreenApplicationsOnDeployingShield: false
				nearbyByMarkedTarget: Dictionary new).
	nearby := {'marked'
				-> {'edge' -> 10.
						'outside' -> 10.01} asDictionary} asDictionary.
	#(#(1 #(pulse)) #(10 #(pulse)) #(11 #(pulse disrupt)) #(25 #(pulse disrupt)) #(26 #(pulse disrupt disorient)) #(49 #(pulse disrupt disorient)) #(50 #(pulse disrupt disorient)) #(51 #(pulse disrupt disorient)))
		do: [ :spec | 
			spec first timesRepeat: [ encounter recordBluescreenHitFrom: id on: 'marked' ].
			self
				assertEmpty: (encounter
						bluescreenApplicationsOnDeployingShield: true
						nearbyByMarkedTarget: nearby).
			self
				assertEmpty: (encounter
						bluescreenApplicationsOnKillOf: 'unmarked'
						nearbyByMarkedTarget: nearby).
			result := encounter
					bluescreenApplicationsOnDeployingShield: false
					nearbyByMarkedTarget: nearby.
			self
				assert: (result collect: #statusIdentifier) asSet
				equals: spec second asSet.
			self
				assert: (result collect: #targetIdentifier) asSet
				equals: (spec first < 50 ifTrue: [ #('marked') ] ifFalse: [ #('edge' 'marked') ]) asSet.
			self
				assert: (result allSatisfy: [ :application | application durationSeconds = 5 ]).
			self
				assertEmpty: (encounter
						bluescreenApplicationsOnDeployingShield: false
						nearbyByMarkedTarget: nearby) ].
	50 timesRepeat: [ encounter recordBluescreenHitFrom: id on: 'marked' ].
	result := encounter
			bluescreenApplicationsOnKillOf: 'marked'
			nearbyByMarkedTarget: nearby.
	self
		assert: (result collect: #targetIdentifier)
		equals: #('edge' 'edge' 'edge').
	self
		assert: (result collect: #statusIdentifier)
		equals: #(pulse disrupt disorient).
	self assert: (encounter bluescreenMarkOn: 'marked') isNil.
	self
		assertEmpty: (encounter
				bluescreenApplicationsOnDeployingShield: false
				nearbyByMarkedTarget: nearby).
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: (encounter bluescreenMarkOn: 'marked') isNil
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testBluescreenStackBandsShieldGateAndMarkedKill [
	| catalog bluescreen result nearby |
	catalog := CIGameItemTypes buildCatalog.
	bluescreen := CIExoticWeaponEncounter
			weapon: 'bluescreen'
			talent: (catalog talentAt: 'disruptorRounds')
			magazineCapacity: nil.
	11
		timesRepeat: [ bluescreen recordBluescreenHitFrom: 'bluescreen' on: 'marked' ].
	self
		assertEmpty: (bluescreen
				bluescreenApplicationsOnDeployingShield: true
				nearbyByMarkedTarget: Dictionary new).
	result := bluescreen
			bluescreenApplicationsOnDeployingShield: false
			nearbyByMarkedTarget: Dictionary new.
	self assert: (result collect: #statusIdentifier) equals: #(pulse disrupt).
	self
		assert: (result allSatisfy: [ :application | application durationSeconds = 5 ]).
	self
		assertEmpty: (bluescreen
				bluescreenApplicationsOnDeployingShield: false
				nearbyByMarkedTarget: Dictionary new).
	52
		timesRepeat: [ bluescreen recordBluescreenHitFrom: 'bluescreen' on: 'marked' ].
	nearby := {'marked'
				-> {'edge' -> 10.
						'outside' -> 11} asDictionary} asDictionary.
	self
		assertEmpty: (bluescreen
				bluescreenApplicationsOnKillOf: 'unmarked'
				nearbyByMarkedTarget: nearby).
	result := bluescreen
			bluescreenApplicationsOnKillOf: 'marked'
			nearbyByMarkedTarget: nearby.
	self
		assert: (result collect: #statusIdentifier)
		equals: #(pulse disrupt disorient).
	self
		assert: (result allSatisfy: [ :application | application targetIdentifier = 'edge' ])
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testBoomerangCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.rifle.ACRSS' 'boomerang' 0.50 0.40) #('weapon.rifle.named.TheVirginian' 'weapon.rifle.named.TheVirginian.talent' 0.75 0.50)).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: 'RangedWeapon'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			self
				assert: (encounter
						recordBoomerangHitFrom: id
						critical: false
						at: 0
						using: [ self error: 'Noncritical hit sampled' ])
				equals: 0.
			self
				assert: (encounter
						recordBoomerangHitFrom: 'other'
						critical: true
						at: 0
						using: [ self error: 'Other weapon sampled' ])
				equals: 0.
			self
				assert: (encounter
						recordBoomerangHitFrom: id
						critical: true
						at: 1
						using: [ spec third ])
				equals: 0.
			self assert: (encounter consumeBoomerangShotDamageFrom: id at: 2) equals: 0.
			self
				assert: (encounter
						recordBoomerangHitFrom: id
						critical: true
						at: 3
						using: [ spec third - 0.001 ])
				equals: 1.
			self
				assert: (encounter consumeBoomerangShotDamageFrom: 'other' at: 4)
				equals: 0.
			self
				assert: (encounter consumeBoomerangShotDamageFrom: id at: 4)
				closeTo: spec fourth.
			self assert: (encounter consumeBoomerangShotDamageFrom: id at: 5) equals: 0 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testBrazenCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.shotgun.DoubleBarrelShotgun' 'brazen' 6 0.035 0.02) #('weapon.shotgun.named.LikeGlue' 'weapon.shotgun.named.LikeGlue.talent' 4 0.01 0.03) #('weapon.shotgun.named.Thorn' 'weapon.shotgun.named.Thorn.talent' 4 0.01 0.03)).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: (catalog typeAt: id) slotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			encounter
				recordBrazenPelletHitsFrom: id
				pelletsOnTarget: spec third - 1
				at: 0.
			encounter
				recordBrazenPelletHitsFrom: 'other'
				pelletsOnTarget: 8
				at: 0.
			self
				assert: (encounter
						consumeBrazenShotMultiplierFrom: id
						mode: #pve
						at: 1)
				equals: 1.
			encounter
				recordBrazenPelletHitsFrom: id
				pelletsOnTarget: spec third
				at: 2.
			self
				assert: (encounter
						consumeBrazenShotMultiplierFrom: 'other'
						mode: #pve
						at: 3)
				equals: 1.
			self
				assert: (encounter
						consumeBrazenShotMultiplierFrom: id
						mode: #pve
						at: 3)
				closeTo: 1 + (spec third * spec fourth).
			self
				assert: (encounter
						consumeBrazenShotMultiplierFrom: id
						mode: #pve
						at: 4)
				equals: 1.
			encounter
				recordBrazenPelletHitsFrom: id
				pelletsOnTarget: 8
				at: 5.
			self
				assert: (encounter
						consumeBrazenShotMultiplierFrom: id
						mode: #pve
						at: 6)
				closeTo: 1 + (8 * spec fourth).
			encounter
				recordBrazenPelletHitsFrom: id
				pelletsOnTarget: 8
				at: 7.
			self
				assert: (encounter
						consumeBrazenShotMultiplierFrom: id
						mode: #pvp
						at: 8)
				closeTo: 1 + (8 * spec fifth) ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testBrazosAndAcesThresholdsAndUpgrades [
	| catalog runner loadout activate brazos acesAndEights |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	brazos := CIWorkbookFamilyData brandIdentifierFor: 'Brazos de Arcabuz'.
	acesAndEights := 'acesAndEights'.
	loadout := [ :family :slots | 
		slots
			collect: [ :slot | 
				| type row |
				type := catalog activeDefinitions
						detect: [ :definition | 
							(definition isKindOf: CIWorkbookFamilyGearType)
								and: [ definition gearFamilyIdentifier = family
										and: [ definition gearSlotIdentifier = slot ] ] ].
				row := CIInventoryReadStore new
						grantItem: type id
						type: type id
						values: (runner
								generationValuesFor: type generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'families'
						using: [ 0 ].
				row equippedSlotIdentifier: slot.
				row ] ].
	activate := [ :family :slots :mode | 
		(CILoadoutFamilyEvaluator new
			evaluateRows: (loadout value: family value: slots)
			catalogue: catalog
			mode: mode) detect: [ :activation | activation family id = family ] ].
	#(pve pvp)
		do: [ :mode | 
			(0 to: 3)
				do: [ :count | 
					| activation |
					activation := activate
							value: brazos
							value: (#('Mask' 'Gloves' 'KneePads') first: count)
							value: mode.
					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: (#(0.10 1 0.50) first: count) ] ].
	self
		assert: (catalog
				typeAt: (catalog namedGearReferenceAt: 'Hermano') itemDefinitionIdentifier)
				gearFamily
		identicalTo: (catalog gearFamilyAt: brazos).
	(1 to: 3)
		do: [ :count | 
			| activation |
			activation := activate
					value: acesAndEights
					value: (#('Mask' 'Chest' 'Backpack') first: count)
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: (2 to: count) asArray.
			self
				assertEmpty: (activation
						deadMansHandCardProgressFrom: 4
						onHitWith: #rifle
						headshot: true) ].
	#(#('Mask' 'Gloves' 'KneePads' 'Chest') #('Mask' 'Gloves' 'KneePads' 'Backpack') #('Mask' 'Gloves' 'Chest' 'Backpack'))
		withIndexDo: [ :slots :index | 
			| activation progress |
			activation := activate
					value: acesAndEights
					value: slots
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: #(2 3 4).
			self
				assert: (activation modifiers collect: #magnitude) asArray
				equals: #(0.30 0.30 0.30 0.30).
			progress := activation
					deadMansHandCardProgressFrom: 3
					onHitWith: #rifle
					headshot: false.
			self assert: (progress at: #cardsFlipped) equals: 1.
			self deny: (progress at: #handReady).
			progress := activation
					deadMansHandCardProgressFrom: 3
					onHitWith: #marksmanRifle
					headshot: true.
			self assert: (progress at: #cardsFlipped) equals: 2.
			self assert: (progress at: #handReady).
			progress := activation
					deadMansHandCardProgressFrom: 4
					onHitWith: #shotgun
					headshot: true.
			self assert: (progress at: #cardsFlipped) equals: 0.
			self deny: (progress at: #handReady).
			#(fourOfAKind fullHouse acesAndEights other)
				withIndexDo: [ :hand :handIndex | 
					| bonus |
					bonus := activation deadMansHandBonusesForRevealedHand: hand.
					self
						assert: (bonus at: #damageAmplification)
						equals: (#(1.0 0.75 1.0) at: index).
					self
						assert: (bonus at: #amplifiedShots)
						equals: (#(4 3 2 1) at: handIndex) + (#(0 1 1) at: index) ].
			self assertEmpty: (activation deadMansHandBonusesForRevealedHand: nil) ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testBreadbasketCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.pistol.M1911' 'breadbasket' 0.55 3) #('weapon.pistol.named.MozambiqueSpecial' 'weapon.pistol.named.MozambiqueSpecial.talent' 0.70 2)).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: (catalog typeAt: id) slotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			encounter recordBreadbasketBodyHitFrom: 'other' at: 0.
			self
				assert: (encounter consumeBreadbasketHeadshotDamageFrom: id at: 0)
				equals: 0.
			encounter recordBreadbasketBodyHitFrom: id at: 1.
			self
				assert: (encounter consumeBreadbasketHeadshotDamageFrom: 'other' at: 2)
				equals: 0.
			self
				assert: (encounter consumeBreadbasketHeadshotDamageFrom: id at: 2)
				closeTo: spec third.
			self
				assert: (encounter consumeBreadbasketHeadshotDamageFrom: id at: 3)
				equals: 0.
			spec fourth + 1
				timesRepeat: [ encounter recordBreadbasketBodyHitFrom: id at: 4 ].
			self
				assert: (encounter consumeBreadbasketHeadshotDamageFrom: id at: 5)
				closeTo: spec third * spec fourth.
			encounter recordBreadbasketBodyHitFrom: id at: 6.
			encounter recordBreadbasketBodyHitFrom: id at: 7.
			self
				assert: (encounter consumeBreadbasketHeadshotDamageFrom: id at: 16)
				closeTo: spec third.
			encounter recordBreadbasketBodyHitFrom: id at: 17.
			self
				assert: (encounter consumeBreadbasketHeadshotDamageFrom: id at: 27)
				equals: 0 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testBulletHellCombatEvents [
	| catalog store definition id item encounter effect restored report |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	definition := 'weapon.lmg.exotic.BulletKing'.
	id := 'bullet-king'.
	self startInventory.
	item := store
			grantItem: id
			type: definition
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			forOwner: id
			using: [ 0.5 ].
	self assert: item talentIdentifier equals: definition , '.talent'.
	self
		assert: ((catalog typeAt: definition) statisticsReference fieldAt: #baseMagazine)
		equals: '100*'.
	service replaceReadRows: {item} forOwner: id.
	self
		should: [ service exoticWeaponEncounterFor: id forVerifiedUser: id ]
		raise: Error.
	service
		equipWeapon: id
		inSlot: (catalog typeAt: definition) slotIdentifier
		forVerifiedUser: id.
	service stop.
	service := nil.
	self startInventory.
	self
		should: [ service exoticWeaponEncounterFor: id forVerifiedUser: 'other-owner' ]
		raise: Error.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	restored := ((CIInventorySnapshotStore
			at: (directory / 'inventory.ston') fullName) allRowsForOwner: id)
			detect: [ :row | row itemIdentifier = id ].
	report := service modEvaluationFor: {id} forVerifiedUser: id.
	self
		assert: (report
				magazineCapacityFor: restored
				base: (catalog typeAt: definition) baseMagazineCapacity)
		equals: 100.
	self assert: encounter evidence equals: 'Weapons Named + Exotics!E116'.
	self deny: (encounter canFireWithoutReloadFrom: 'other-weapon').
	101
		timesRepeat: [ self assert: (encounter canFireWithoutReloadFrom: id).
			self
				assert: (encounter
						bulletHellShotFrom: id
						hitEnemy: false
						at: 0) isNil ].
	99
		timesRepeat: [ self
				assert: (encounter
						bulletHellShotFrom: id
						hitEnemy: true
						at: 1) isNil ].
	self
		assert: (encounter
				bulletHellShotFrom: 'other-weapon'
				hitEnemy: true
				at: 2) isNil.
	self
		assert: (encounter
				bulletHellShotFrom: id
				hitEnemy: false
				at: 2) isNil.
	effect := encounter
			bulletHellShotFrom: id
			hitEnemy: true
			at: 3.
	self assert: effect sourceWeaponIdentifier equals: id.
	self assert: effect sourceWeaponRounds equals: 100.
	self assert: effect includesAllies.
	self assert: (effect sourceWeaponRoundsDescription read: effect) equals: 100.
	99
		timesRepeat: [ self
				assert: (encounter
						bulletHellShotFrom: id
						hitEnemy: true
						at: 4) isNil ].
	self
		assert: (encounter
				bulletHellShotFrom: id
				hitEnemy: true
				at: 5) notNil.
	self
		assert: (encounter
				bulletHellShotFrom: id
				hitEnemy: true
				at: 6) isNil.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	99
		timesRepeat: [ self
				assert: (encounter
						bulletHellShotFrom: id
						hitEnemy: true
						at: 0) isNil ].
	self
		assert: (encounter
				bulletHellShotFrom: id
				hitEnemy: true
				at: 1) notNil
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testBusyLittleBeeCombatEventsAfterReload [
	| catalog type store id item encounter hit swap multiplier |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'weapon.pistol.exotic.BusyLittleBee'.
	store := CIInventoryReadStore new.
	id := 'generated-busy-little-bee'.
	self startInventory.
	item := store
			grantItem: id
			type: type id
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			forOwner: id
			using: [ 0.5 ].
	self assert: item talentIdentifier equals: type id , '.talent'.
	service replaceReadRows: {item} forOwner: id.
	service
		equipWeapon: id
		inSlot: type slotIdentifier
		forVerifiedUser: id.
	service stop.
	service := nil.
	self startInventory.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: encounter evidence equals: 'Weapons Named + Exotics!E177'.
	hit := [ :target :time | 
		encounter
			recordBeeHitFrom: id
			target: target
			at: time ].
	swap := [ :from :to :time | 
		encounter
			recordBeeSwapFrom: from
			to: to
			at: time ].
	multiplier := [ :weapon :time | encounter beeShotDamageMultiplierFrom: weapon at: time ].
	self
		deny: (encounter
				recordBeeHitFrom: 'other'
				target: 'a'
				at: 0).
	self deny: (hit value: nil value: 0).
	self assert: (hit value: 'a' value: 1).
	self assert: (hit value: 'b' value: 1).
	self deny: (hit value: 'a' value: 1).
	self assert: (encounter beePendingStacksDescription read: encounter) equals: 2.
	self assert: (multiplier value: id value: 1) equals: 1.
	self
		deny: (swap
				value: 'other'
				value: 'first'
				value: 1).
	self
		assert: (swap
				value: id
				value: 'first'
				value: 2).
	self assert: encounter beePendingStacks equals: 0.
	self assert: (multiplier value: 'first' value: 2) equals: 7 / 5.
	self assert: (multiplier value: 'other' value: 2) equals: 1.
	self
		assert: (encounter
				beeShotDamageFrom: 'first'
				shotDamage: 100
				headhunterBonus: 20
				at: 2)
		equals: 160.
	self
		deny: (swap
				value: 'first'
				value: 'first'
				value: 3).
	self assert: (multiplier value: 'first' value: 3) equals: 7 / 5.
	self
		deny: (swap
				value: 'first'
				value: id
				value: 4).
	self assert: (multiplier value: 'first' value: 4) equals: 1.
	self assert: (hit value: 'a' value: 5).
	1 to: 8 do: [ :index | self assert: (hit value: index asString value: 5) ].
	self assert: encounter beePendingStacks equals: 9.
	self assert: (hit value: 'tenth' value: 5).
	self deny: (hit value: 'eleventh' value: 5).
	self assert: encounter beePendingStacks equals: 10.
	self
		assert: (swap
				value: id
				value: 'second'
				value: 6).
	self assert: (multiplier value: 'second' value: 15.99) equals: 3.
	self assert: (multiplier value: 'second' value: 16) equals: 1.
	self assert: encounter beeBonusUntil isNil.
	self
		deny: (swap
				value: 'second'
				value: id
				value: 17).
	self
		deny: (swap
				value: id
				value: 'first'
				value: 17)
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testCaduceusPTSCombatEvents [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.assaultRifle.exotic.CaduceusPTS' 'weapon.assaultRifle.exotic.CaduceusPTS.talent')).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: (catalog typeAt: id) slotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id effect |
			id := spec first.
			encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
			self
				assert: (encounter
						caduceusRepairOnHitFrom: 'other'
						critical: true
						damageDealt: 1000
						at: 0) isNil.
			self
				assert: (encounter
						caduceusRepairOnHitFrom: id
						critical: false
						damageDealt: 1000
						at: 1) isNil.
			self
				assert: (encounter
						caduceusRepairOnHitFrom: id
						critical: true
						damageDealt: 0
						at: 2) isNil.
			effect := encounter
					caduceusRepairOnHitFrom: id
					critical: true
					damageDealt: 1000
					at: 3.
			self assert: (effect at: #repairAmount) closeTo: 15.
			self assert: (effect at: #appliesToWearer).
			self assert: (effect at: #appliesToAllies).
			self
				assert: ((encounter
						caduceusRepairOnHitFrom: id
						critical: true
						damageDealt: 500
						at: 3) at: #repairAmount)
				closeTo: 7.5 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testCalculatedVariantsReportCooldownReductionOnlyOnKillsFromCover [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'calculated' ].
	specs := {{standard id.
				'calculated'.
				0.10}.
			#('gear.backpack.named.BatteryPack' 'perfectlyCalculated' 0.15)}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Backpack'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter |
			self assert: ((catalog talentAt: spec second) parametersForMode: #pvp) isNil.
			encounter := service
					pveGearTalentEncounterFor: spec second
					forVerifiedUser: spec second.
			self
				assert: (encounter gadgetCooldownReductionFractionOnEnemyKillAt: 0)
				equals: 0.
			encounter coverState: #inCover at: 1.
			self
				assert: (encounter gadgetCooldownReductionFractionOnEnemyKillAt: 1)
				closeTo: spec third.
			self
				assert: (encounter gadgetCooldownReductionFractionOnEnemyKillAt: 2)
				closeTo: spec third.
			encounter coverState: #coverMove at: 3.
			self
				assert: (encounter gadgetCooldownReductionFractionOnEnemyKillAt: 3)
				equals: 0.
			encounter coverState: #inCover at: 4.
			self
				assert: (encounter gadgetCooldownReductionFractionOnEnemyKillAt: 4)
				closeTo: spec third.
			encounter coverState: #exposed at: 5.
			self
				assert: (encounter gadgetCooldownReductionFractionOnEnemyKillAt: 5)
				equals: 0 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testCapacitorAndLibertyHitStacksUseWorkbookParameters [
	| catalog capacitor liberty type store owner id item |
	catalog := CIGameItemTypes buildCatalog.
	capacitor := CIExoticWeaponEncounter
			weapon: 'capacitor'
			talent: (catalog talentAt: 'capacitance')
			magazineCapacity: 41.
	50 timesRepeat: [ capacitor recordEnemyHitFrom: 'capacitor' at: 0 ].
	self assert: (capacitor capacitorSkillDamageBonusAt: 5) closeTo: 0.60.
	self assert: (capacitor capacitorSkillDamageBonusAt: 6) closeTo: 0.585.
	self assert: (capacitor capacitorSkillDamageBonusAt: 7) closeTo: 0.57.
	self assert: (capacitor capacitorSkillDamageBonusAt: 7) closeTo: 0.57.
	capacitor recordEnemyHitFrom: 'capacitor' at: 7.
	self assert: (capacitor capacitorSkillDamageBonusAt: 12) closeTo: 0.585.
	self assert: (capacitor capacitorWeaponDamageBonusAtSkillTier: 6) closeTo: 0.45.
	type := catalog typeAt: 'weapon.launch.liberty'.
	store := CIInventoryReadStore new.
	owner := 'liberty-owner'.
	id := 'generated-liberty'.
	self startInventory.
	item := store
			grantItem: id
			type: type id
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			forOwner: owner
			using: [ 0.5 ].
	self assert: item talentIdentifier equals: 'libertyOrDeath'.
	service replaceReadRows: {item} forOwner: owner.
	service
		equipWeapon: id
		inSlot: type slotIdentifier
		forVerifiedUser: owner.
	service stop.
	service := nil.
	self startInventory.
	liberty := service exoticWeaponEncounterFor: id forVerifiedUser: owner.
	self assert: liberty evidence equals: 'Weapons Named + Exotics!E173'.
	self deny: (liberty recordEnemyHitFrom: 'other' at: 0).
	self assert: liberty libertyWeaponDamageBonus equals: 0.
	self assert: (liberty consumeLibertyStacksOnHeadshotFrom: id) equals: 0.
	self assert: (liberty recordEnemyHitFrom: id at: 1).
	self assert: liberty libertyWeaponDamageBonus closeTo: 0.02.
	self assert: (liberty consumeLibertyStacksOnHeadshotFrom: id) closeTo: 0.03.
	self assert: liberty libertyWeaponDamageBonus equals: 0.
	29 timesRepeat: [ self assert: (liberty recordEnemyHitFrom: id at: 2) ].
	self assert: liberty libertyWeaponDamageBonus closeTo: 0.58.
	self assert: (liberty recordEnemyHitFrom: id at: 3).
	self assert: liberty libertyWeaponDamageBonus closeTo: 0.60.
	self assert: (liberty recordEnemyHitFrom: id at: 3).
	self assert: liberty libertyWeaponDamageBonus closeTo: 0.60.
	self assert: (liberty consumeLibertyStacksOnHeadshotFrom: 'other') equals: 0.
	self assert: liberty libertyWeaponDamageBonus closeTo: 0.60.
	self assert: (liberty consumeLibertyStacksOnHeadshotFrom: id) closeTo: 0.90.
	self assert: liberty libertyWeaponDamageBonus equals: 0.
	self assert: (liberty consumeLibertyStacksOnHeadshotFrom: id) equals: 0.
	self assert: (liberty recordEnemyHitFrom: id at: 4).
	liberty := service exoticWeaponEncounterFor: id forVerifiedUser: owner.
	self assert: liberty libertyWeaponDamageBonus equals: 0
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testCapacitorGenerationUsesTypedFixedTalentAndFactoryAttachments [
	| catalog type policy generationField store path item restored report |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'weapon.launch.capacitor'.
	generationField := type magritteDescription children
			detect: [ :description | description label = 'Exotic generation policy' ].
	policy := generationField read: type.
	self assert: policy fixedTalent id equals: 'capacitance'.
	self assert: policy classRule identicalTo: type classGenerationRule.
	self assert: (policy classRule maximumFor: #standardMaximum) equals: 0.12.
	self assert: (policy classRule maximumFor: #prototypeMaximum) isNil.
	self
		deny: (policy minorRule attributeIdentifiers includes: 'weapon.minor.damageToArmor').
	self
		assert: (policy factoryAttachments
				collect: [ :attachment | attachment socket mountKind ])
		equals: #(optics magazine muzzle underbarrel).
	self
		assert: (policy factoryAttachments
				collect: [ :attachment | attachment effects first magnitude ])
		equals: #(0.15 11 0.20 0.10).
	self
		assert: (policy factoryAttachments
				allSatisfy: [ :attachment | attachment socket interface isNil ]).
	path := (directory / 'capacitor-policy.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	item := store
			grantItem: 'capacitor'
			type: type id
			values: {'weaponDamage' -> 0.1.
					'damageToArmor' -> 0.11} asDictionary
			from: catalog
			forOwner: 'capacitor-owner'
			using: [ self error: 'Fixed talent used the sampler' ].
	self assert: item modSlots size equals: 4.
	self assert: (item modSlots allSatisfy: #isLocked).
	restored := ((CIInventorySnapshotStore at: path)
			allRowsForOwner: 'capacitor-owner') first.
	self assert: restored rolledWeaponTalent id equals: 'capacitance'.
	self assert: restored exoticGenerationPolicy factoryAttachments size equals: 4.
	report := CIEquipmentModEvaluator new
			evaluateEquipment: {restored}
			owned: #()
			catalogue: catalog modCatalogue.
	self
		assert: (report magazineCapacityFor: restored base: type baseMagazineCapacity)
		equals: 41.
	self
		assert: (report contributionsFor: #criticalHitChance on: 'capacitor') first value
		equals: 0.15.
	self
		assert: (report contributionsFor: #criticalHitDamage on: 'capacitor') first value
		equals: 0.20
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testCapitulateCombatEventsAfterReload [
	| catalog type store id item encounter hit slow |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'weapon.shotgun.exotic.Overlord'.
	store := CIInventoryReadStore new.
	id := 'generated-overlord'.
	self startInventory.
	item := store
			grantItem: id
			type: type id
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			forOwner: id
			using: [ 0.5 ].
	self assert: item talentIdentifier equals: type id , '.talent'.
	service replaceReadRows: {item} forOwner: id.
	service
		equipWeapon: id
		inSlot: type slotIdentifier
		forVerifiedUser: id.
	service stop.
	service := nil.
	self startInventory.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: encounter evidence equals: 'Weapons Named + Exotics!E144'.
	hit := [ :target :pellets :time | 
		encounter
			recordCapitulateHitFrom: id
			target: target
			pellets: pellets
			at: time ].
	slow := [ :target :time | encounter capitulateMovementSpeedReductionOn: target at: time ].
	self
		deny: (encounter
				recordCapitulateHitFrom: 'other'
				target: 'a'
				pellets: 3
				at: 0).
	self
		deny: (hit
				value: nil
				value: 3
				value: 0).
	self assert: (slow value: 'a' value: 0) equals: 0.
	self
		assert: (hit
				value: 'a'
				value: 3
				value: 1).
	self assert: (slow value: 'a' value: 1) equals: 3 / 25.
	self
		assert: (hit
				value: 'b'
				value: 2
				value: 2).
	self assert: (slow value: 'b' value: 2) equals: 2 / 25.
	self
		assert: (hit
				value: 'a'
				value: 1
				value: 3).
	self assert: (slow value: 'a' value: 3) equals: 1 / 25.
	self
		deny: (hit
				value: 'a'
				value: 0
				value: 4).
	self
		should: [ hit
				value: 'a'
				value: -1
				value: 4 ]
		raise: Error.
	self assert: (slow value: 'a' value: 6) equals: 1 / 25.
	self assert: (slow value: 'b' value: 6.99) equals: 2 / 25.
	self assert: (slow value: 'b' value: 7) equals: 0.
	self assert: (slow value: 'a' value: 7.99) equals: 1 / 25.
	self assert: (slow value: 'a' value: 8) equals: 0.
	self
		assert: (hit
				value: 'a'
				value: 4
				value: 9).
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: (slow value: 'a' value: 0) equals: 0
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testCatalogCombatCoverageReportsUnimplementedTalents [
	| report counts |
	report := self catalogCombatCoverageReport.
	counts := Bag new.
	report do: [ :row | counts add: row third ].
	self assert: report size equals: 85.
	self assert: (counts occurrencesOf: #passed) equals: 71.
	self assert: (counts occurrencesOf: #needsExecutableRule) equals: 0.
	self assert: (counts occurrencesOf: #noTalent) equals: 14.
	self assert: (counts occurrencesOf: #failed) equals: 0.
	self
		assert: (report detect: [ :row | row second = 'Combat Medic' ]) third
		equals: #passed.
	self
		assert: (report detect: [ :row | row second = 'Chemical Agent' ]) third
		equals: #passed
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testCatalogMagritteComposesStandardRelationDescriptions [
	| catalog definition rifle |
	catalog := CIGameItemTypes buildCatalog.
	self assert: (catalog isKindOf: CFObject).
	self deny: (catalog class includesSelector: #magritteDescription).
	self deny: (catalog class includesSelector: #asGtMagritteViewModel).
	definition := catalog magritteDescription children
			detect: [ :field | field label = 'Definitions' ].
	self assert: (definition isKindOf: MAToManyRelationDescription).
	rifle := (definition read: catalog)
			detect: [ :item | item displayName = 'Pathfinder Carbine' ].
	self
		assert: (definition reference children first read: rifle)
		equals: 'Pathfinder Carbine'
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testCatalogRunnerGeneratesAndReloadsAllWorkbookGear [
	| catalog path store owner report |
	catalog := CIGameItemTypes buildCatalog.
	path := (directory / 'catalog-sweep.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	owner := 'catalog-sweep'.
	report := CIGearCatalogRunner new
			generationReportFor: catalog
			grant: [ :instance :type :values | 
				store
					grantItem: instance
					type: type
					values: values
					from: catalog
					forOwner: owner
					using: [ 0 ] ]
			reload: [ (CIInventorySnapshotStore at: path) allRowsForOwner: owner ].
	self assert: report size equals: 85.
	self
		assert: (report reject: [ :row | (row at: #status) = #passed ]) asArray
		equals: #()
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testCatalogRunnerReplaysMementoAndNinjaBike [
	| catalog store runner rifle pack bike jupiter lotus families equipped before during trace |
	catalog := self catalogWithPrototypeGearFixtures.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	rifle := store
			grantItem: 'rifle'
			type: 'weapon.ranged.pathfinder'
			values: {'weaponDamage' -> 0.05} asDictionary
			from: catalog
			forOwner: 'combat-runner'
			using: [ 0 ].
	pack := store
			grantItem: 'memento'
			type: 'gear.backpack.exotic.Memento'
			values: {'core' -> 0.10.
					'armorCore' -> 50000} asDictionary
			from: catalog
			forOwner: 'combat-runner'.
	trace := runner
			mementoReplayFor: rifle
			and: pack
			talent: (catalog talentAt: 'killConfirmed')
			events: #(#(0 trophyPickup) #(0 hit) #(1 enemyKill) #(1 hit) #(2 trophyPickup) #(2 hit) #(12 hit) #(302 hit) #(303 enemyKill) #(304 trophyPickup) #(304 unequip) #(304 hit)).
	equipped := #('gear.launch.jupiterTechnologies.mask' 'gear.launch.redLotusAssault.chest' 'gear.backpack.exotic.NinjaBikeMessengerBackpack')
			collect: [ :id | 
				| values definition |
				definition := catalog typeAt: id.
				values := id = 'gear.launch.redLotusAssault.chest'
						ifTrue: [ {'weaponDamage' -> 0.10} asDictionary ]
						ifFalse: [ Dictionary new ].
				id = 'gear.backpack.exotic.NinjaBikeMessengerBackpack'
					ifTrue: [ values
							at: 'core' put: 0.10;
							at: 'armorCore' put: 50000 ].
				(store
					grantItem: id
					type: id
					values: values
					from: catalog
					forOwner: 'combat-runner'
					using: [ 0 ]) -> definition ].
	families := catalog gearFamilies
			select: [ :family | #('jupiterTechnologies' 'redLotusAssault') includes: family id ].
	before := runner
			activeSetTiersFor: equipped allButLast
			families: families
			resourceful: (catalog talentAt: 'resourceful').
	during := runner
			activeSetTiersFor: equipped
			families: families
			resourceful: (catalog talentAt: 'resourceful').
	self
		assert: (trace
				collect: [ :row | 
					{row second roundTo: 0.01.
						row third} ])
		equals: #(#(28.75 0) #(28.75 0) #(30.25 2) #(29.0 1) #(28.75 0) #(26.25 0)).
	families
		do: [ :family | 
			self assertEmpty: (before at: family id).
			self assert: (during at: family id) equals: #(2).
			self
				assertEmpty: ((runner
						activeSetTiersFor: equipped allButLast
						families: families
						resourceful: (catalog talentAt: 'resourceful')) at: family id) ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testCeskaAndAegisThresholdsAndUpgrades [
	| catalog runner loadout activate ceska aegis |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	ceska := CIWorkbookFamilyData brandIdentifierFor: 'Česká Výroba s.r.o.'.
	aegis := 'aegis'.
	loadout := [ :family :slots | 
		slots
			collect: [ :slot | 
				| type row |
				type := catalog activeDefinitions
						detect: [ :definition | 
							(definition isKindOf: CIWorkbookFamilyGearType)
								and: [ definition gearFamilyIdentifier = family
										and: [ definition gearSlotIdentifier = slot ] ] ].
				row := CIInventoryReadStore new
						grantItem: type id
						type: type id
						values: (runner
								generationValuesFor: type generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'families'
						using: [ 0 ].
				row equippedSlotIdentifier: slot.
				row ] ].
	activate := [ :family :slots :mode | 
		(CILoadoutFamilyEvaluator new
			evaluateRows: (loadout value: family value: slots)
			catalogue: catalog
			mode: mode) detect: [ :activation | activation family id = family ] ].
	#(pve pvp)
		do: [ :mode | 
			(0 to: 3)
				do: [ :count | 
					| activation expected |
					activation := activate
							value: ceska
							value: (#('Mask' 'Gloves' 'KneePads') first: count)
							value: mode.
					expected := mode = #pve
							ifTrue: [ #(0.08 0.24 0.30) ]
							ifFalse: [ #(0.06 0.12 0.40) ].
					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: (expected first: count) ] ].
	#('Devil''s Due' 'Turmoil')
		do: [ :name | 
			| variant |
			variant := catalog
					typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier.
			self assert: variant gearFamily identicalTo: (catalog gearFamilyAt: ceska) ].
	(1 to: 3)
		do: [ :count | 
			| activation |
			activation := activate
					value: aegis
					value: (#('Mask' 'Chest' 'Backpack') first: count)
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: (2 to: count) asArray.
			self
				assert: (activation
						stoicResistanceAgainst: #(one)
						decoyAttackers: #(two)
						groupAgentCount: 4)
				equals: 0 ].
	#(#('Mask' 'Gloves' 'KneePads' 'Chest') #('Mask' 'Gloves' 'KneePads' 'Backpack') #('Mask' 'Gloves' 'Chest' 'Backpack'))
		withIndexDo: [ :slots :index | 
			| activation resistance |
			activation := activate
					value: aegis
					value: slots
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: #(2 3 4).
			self
				assert: (activation modifiers collect: #magnitude) asArray
				equals: #(0.70 0.15).
			resistance := activation
					stoicResistanceAgainst: #(one two)
					decoyAttackers: #(two three)
					groupAgentCount: 4.
			self assert: (resistance - (#(0.168 0.14 0.21) at: index)) abs < 0.00001.
			self
				assert: (activation
						stoicResistanceAgainst: #()
						decoyAttackers: #()
						groupAgentCount: 1)
				equals: 0 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testChatterboxReloadAndRefillUseEffectiveMagazine [
	| catalog owner row encounter distances |
	self startInventory.
	catalog := CIGameItemTypes buildCatalog.
	owner := 'chatterbox-combat'.
	row := CIItemGenerator new
			generate: 'chatterbox'
			type: 'weapon.launch.chatterbox'
			values: {'weaponDamage' -> 0.1} asDictionary
			from: catalog
			using: [ 0 ].
	self assert: row talentIdentifier equals: 'incessantChatter'.
	service replaceReadRows: {row} forOwner: owner.
	service
		equipWeapon: 'chatterbox'
		inSlot: 'RangedWeapon'
		forVerifiedUser: owner.
	service stop.
	service := nil.
	self startInventory.
	encounter := service
			exoticWeaponEncounterFor: 'chatterbox'
			forVerifiedUser: owner.
	self assert: encounter evidence equals: 'Weapons Named + Exotics!E130'.
	distances := {'a' -> 4.
			'b' -> 15.
			'c' -> 15.01} asDictionary.
	self
		deny: (encounter recordReloadFrom: 'another' enemiesAtDistances: distances).
	self assert: encounter rateOfFireBonus equals: 0.
	self
		assert: (encounter recordReloadFrom: 'chatterbox' enemiesAtDistances: distances).
	self assert: encounter rateOfFireBonus equals: 0.50.
	self
		assert: (encounter magazineRefillOnKillFrom: 'another' remaining: 8)
		equals: 0.
	self
		assert: (encounter magazineRefillOnKillFrom: 'chatterbox' remaining: 8)
		equals: 30.
	self
		assert: (encounter magazineRefillOnKillFrom: 'chatterbox' remaining: 55)
		equals: 5.
	self
		assert: (encounter magazineRefillOnKillFrom: 'chatterbox' remaining: 60)
		equals: 0.
	encounter recordMagazineEndedFrom: 'another'.
	self assert: encounter rateOfFireBonus equals: 0.50.
	1 to: 8 do: [ :index | distances at: index put: 3 ].
	encounter recordReloadFrom: 'chatterbox' enemiesAtDistances: distances.
	self assert: encounter rateOfFireBonus equals: 1.25.
	encounter recordMagazineEndedFrom: 'chatterbox'.
	self assert: encounter rateOfFireBonus equals: 0.
	encounter recordReloadFrom: 'chatterbox' enemiesAtDistances: distances.
	encounter recordReloadFrom: 'chatterbox' enemiesAtDistances: Dictionary new.
	self assert: encounter rateOfFireBonus equals: 0
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testChemLauncherAmmoCooldownWithCrunchTimeAfterReload [
	| catalog store specs pool |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('reinforcer' 2 30) #('firestarter' 1 30) #('riotfoam' 1 30) #('oxidizer' 1 25)).
	pool := catalog talentPoolFor: 'weapon.assaultRifle.ACR'.
	self startInventory.
	specs
		do: [ :spec | 
			| owner gadget weapon |
			owner := spec first.
			gadget := store
					grantItem: 'launcher'
					type: 'gadget.workbook.chemlauncher.' , owner
					values: Dictionary new
					from: catalog
					forOwner: owner.
			gadget equippedSlotIdentifier: 'GadgetLeft'.
			weapon := store
					grantItem: 'weapon'
					type: 'weapon.assaultRifle.ACR'
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: owner
					using: [ ((pool indexOf: 'futurePerfect') - 0.5) / pool size ].
			weapon equippedSlotIdentifier: 'RangedWeapon'.
			service
				replaceReadRows: {gadget.
						weapon}
				forOwner: owner.
			service
				selectSpecialization: 'Survivalist'
				perks: #('survivalist.crunchtime')
				forVerifiedUser: owner ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| owner encounter covered exposed |
			owner := spec first.
			encounter := service
					gadgetEncounterFor: 'launcher'
					weapon: 'weapon'
					forVerifiedUser: owner.
			exposed := encounter statsAt: 0 inCover: false.
			covered := encounter statsAt: 0 inCover: true.
			self assert: (exposed at: 'Ammo Cooldown') equals: spec third.
			self assert: (covered at: 'Ammo Cooldown') closeTo: spec third / 1.10.
			self assert: (covered at: 'Ammo') equals: spec second.
			self assert: (encounter recordWeaponKillFrom: 'weapon' at: 1).
			covered := encounter statsAt: 1 inCover: true.
			self assert: (covered at: 'Ammo') equals: spec second + 1.
			self assert: (covered at: 'Ammo Cooldown') closeTo: spec third / 1.10.
			service
				selectSpecialization: 'Survivalist'
				perks: #()
				forVerifiedUser: owner.
			encounter := service
					gadgetEncounterFor: 'launcher'
					weapon: 'weapon'
					forVerifiedUser: owner.
			self
				assert: ((encounter statsAt: 0 inCover: true) at: 'Ammo Cooldown')
				equals: spec third ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testChillOutUsesOneMinorAndTwoIndependentGearSockets [
	| catalog type layout minor values store path item restored description |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'gear.mask.named.ChillOut'.
	description := type magritteDescription children
			detect: [ :field | field label = 'Generation layout' ].
	layout := description read: type.
	self assert: (layout slots collect: #role) equals: #(core minor).
	minor := layout slots second.
	self assert: minor fixedValue isNil.
	self assert: minor minimum isNil.
	self
		assert: (minor eligibleAttributes collect: #id) asSet
		equals: ((catalog attributeCatalogue definitionsIn: #gearMinor) collect: #id) asSet.
	self assert: (layout modSockets collect: #id) equals: #('gearMod1' 'gearMod2').
	layout modSockets
		do: [ :socket | 
			self assert: socket interface equals: #gearMod.
			self assert: socket fixedModIdentifier isNil.
			self
				assert: (catalog modCatalogue socketAt: socket id forItem: type id)
				identicalTo: socket ].
	values := {'core' -> 170000.
			'minor1'
				-> (CIGearAttributeRoll attribute: 'gear.minor.criticalHitChance' value: 0.06)}
			asDictionary.
	self
		should: [ layout completeValues: {'core' -> 170000} asDictionary ]
		raise: Error.
	self
		should: [ layout
				completeValues: (values copy
						at: 'minor2' put: (values at: 'minor1');
						yourself) ]
		raise: Error.
	path := (directory / 'chill-out-policy.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	item := store
			grantItem: 'chill'
			type: type id
			values: values
			from: catalog
			forOwner: 'chill-owner'.
	self assert: item rolledAttributes size equals: 1.
	self
		assert: (item modSlots allSatisfy: [ :entry | entry equippedModIdentifier isNil ]).
	store
		grantGearMod: 'first-mod'
		definition: 'gearMod.criticalHitChance'
		tier: 2
		value: 0.03
		from: catalog
		forOwner: 'chill-owner'.
	store
		grantGearMod: 'second-mod'
		definition: 'gearMod.criticalHitChance'
		tier: 2
		value: 0.04
		from: catalog
		forOwner: 'chill-owner'.
	store
		installMod: 'first-mod'
		on: 'chill'
		socket: 'gearMod1'
		from: catalog
		forOwner: 'chill-owner'.
	store
		installMod: 'second-mod'
		on: 'chill'
		socket: 'gearMod2'
		from: catalog
		forOwner: 'chill-owner'.
	restored := ((CIInventorySnapshotStore at: path) allRowsForOwner: 'chill-owner')
			detect: [ :entry | entry itemIdentifier = 'chill' ].
	self
		assert: restored rolledAttributes first generationSlotIdentifier
		equals: 'minor1'.
	self
		assert: (restored modSlots collect: #equippedModIdentifier)
		equals: #('first-mod' 'second-mod').
	description := restored magritteDescription children
			detect: [ :field | field label = 'Generation layout' ].
	self
		assert: ((description read: restored) modSockets collect: #id)
		equals: #('gearMod1' 'gearMod2')
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testChinaLightAndMeasuredAssemblyThresholdsAndUpgrades [
	| catalog runner loadout activate chinaLight measuredAssembly |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	chinaLight := 'brand.workbook.chinalightindustries'.
	measuredAssembly := 'measuredAssembly'.
	loadout := [ :family :slots | 
		slots
			collect: [ :slot | 
				| type row |
				type := catalog activeDefinitions
						detect: [ :definition | 
							(definition isKindOf: CIWorkbookFamilyGearType)
								and: [ definition gearFamilyIdentifier = family
										and: [ definition gearSlotIdentifier = slot ] ] ].
				row := CIInventoryReadStore new
						grantItem: type id
						type: type id
						values: (runner
								generationValuesFor: type generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'families'
						using: [ 0 ].
				row equippedSlotIdentifier: slot.
				row ] ].
	activate := [ :family :slots :mode | 
		(CILoadoutFamilyEvaluator new
			evaluateRows: (loadout value: family value: slots)
			catalogue: catalog
			mode: mode) detect: [ :activation | activation family id = family ] ].
	#('Strategic Alignment')
		do: [ :name | 
			| type |
			type := catalog
					typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier.
			self assert: type gearFamily identicalTo: (catalog gearFamilyAt: chinaLight) ].
	#(0 1 2 3)
		do: [ :count | 
			#(pve pvp)
				do: [ :mode | 
					| activation |
					activation := activate
							value: chinaLight
							value: (#('Mask' 'Gloves' 'KneePads') first: count)
							value: mode.
					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: ((mode = #pve
								ifTrue: [ mode = #pvp ifTrue: [ #(0.15 0.08 0.20) ] ifFalse: [ #(0.15 0.20 0.30) ] ]
								ifFalse: [ mode = #pvp ifTrue: [ #(0.15 0.08 0.20) ] ifFalse: [ #(0.15 0.20 0.30) ] ])
								first: count) ] ].
	#(1 2 3)
		do: [ :count | 
			| activation |
			activation := activate
					value: measuredAssembly
					value: (#('Mask' 'Chest' 'Backpack') first: count)
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: (2 to: count) asArray.
			self assert: activation activeHuddleRule isNil.
			self
				assert: (activation
						huddleOverchargeSecondsAtUtility: 6
						secondsQualifying: 4
						secondsSinceLastActivation: nil)
				equals: 0 ].
	#(#('Mask' 'Gloves' 'KneePads' 'Chest') #('Mask' 'Gloves' 'KneePads' 'Backpack') #('Mask' 'Gloves' 'Chest' 'Backpack'))
		withIndexDo: [ :slots :index | 
			| activation rule cooldown |
			activation := activate
					value: measuredAssembly
					value: slots
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: #(2 3 4).
			self
				assert: (activation modifiers collect: #magnitude) asArray
				equals: #(0.15 0.60 0.40).
			rule := activation activeHuddleRule.
			self
				assert: rule
				identicalTo: (catalog gearFamilyReferenceAt: 'Measured Assembly') gadgetTalentRule.
			self
				assert: (rule
						gadgetTierBonusForAlliesInRange: 2
						equippedPieces: activation equippedCount)
				equals: 2.
			self
				assert: (rule
						interceptsTargetEnteringRange: #mortar
						equippedPieces: activation equippedCount
						cooldownReady: true).
			self
				deny: (rule
						interceptsTargetEnteringRange: #allyGadget
						equippedPieces: activation equippedCount
						cooldownReady: true).
			self
				assert: activation huddleBaseInterceptionCooldownSeconds
				equals: (#(10 1 1) at: index).
			cooldown := #(25 40 25) at: index.
			self
				assert: (activation
						huddleOverchargeSecondsAtUtility: 6
						secondsQualifying: 4
						secondsSinceLastActivation: cooldown - 0.01)
				equals: 0.
			self
				assert: (activation
						huddleOverchargeSecondsAtUtility: 6
						secondsQualifying: 3.99
						secondsSinceLastActivation: cooldown)
				equals: 0.
			self
				assert: (activation
						huddleOverchargeSecondsAtUtility: 6
						secondsQualifying: 4
						secondsSinceLastActivation: cooldown)
				equals: 15 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testClassifiedUpgradesFollowEquippedSlots [
	| catalog evaluator rows chest backup red jupiter |
	catalog := self catalogWithPrototypeGearFixtures.
	evaluator := CILoadoutFamilyEvaluator new.
	rows := self
			gearRowsForFamily: 'redLotusAssault'
			slots: #('Chest' 'Backpack' 'Mask' 'Gloves' 'KneePads')
			catalogue: catalog.
	chest := rows first.
	backup := rows second.
	red := [ (evaluator
			evaluateRows: rows
			catalogue: catalog
			mode: #pve)
			detect: [ :activation | activation family id = 'redLotusAssault' ] ].
	chest equippedSlotIdentifier: nil.
	self assert: red value equippedCount equals: 4.
	self
		assert: (red value activeTalents collect: #id)
		equals: #('strikersGamble' 'riskManagement').
	self assert: (red value effectiveSetParameters at: #maxStacks) equals: 100.
	self
		assert: (red value effectiveSetParameters at: #damagePerStack)
		equals: 0.009.
	chest equippedSlotIdentifier: 'Chest'.
	self assert: (red value effectiveSetParameters at: #maxStacks) equals: 200.
	chest equippedSlotIdentifier: nil.
	backup equippedSlotIdentifier: nil.
	self assertEmpty: red value activeTalents.
	self assert: red value effectiveSetParameters isNil.
	rows := self
			gearRowsForFamily: 'jupiterTechnologies'
			slots: #('Chest' 'Backpack' 'Mask' 'Gloves')
			catalogue: catalog.
	jupiter := (evaluator
			evaluateRows: rows
			catalogue: catalog
			mode: #pve)
			detect: [ :activation | activation family id = 'jupiterTechnologies' ].
	self
		assert: (jupiter effectiveSetParameters at: #spreadRadiusMetres)
		equals: 15.
	self
		assert: (jupiter effectiveSetParameters at: #durationRefreshFraction)
		equals: 0.75.
	self
		assert: (jupiter effectiveSetParameters at: #damageAmplificationToStatusTargets)
		equals: 0.30
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testCloseAndPersonalCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.assaultRifle.AUGA3CQC' 'closeAndPersonal' 0.30) #('weapon.assaultRifle.named.SavageWolverine' 'weapon.assaultRifle.named.SavageWolverine.talent' 0.38)).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: 'RangedWeapon'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id bonus |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			bonus := [ :seconds | (encounter damageBonusesAt: seconds) at: #weaponDamage ].
			encounter
				recordEnemyHitFrom: id
				distanceMetres: 3
				at: 0.
			encounter
				recordEnemyKillFrom: 'other'
				distanceMetres: 3
				at: 1.
			encounter
				recordEnemyKillFrom: id
				distanceMetres: 7.01
				at: 2.
			self assert: (bonus value: 2) equals: 0.
			encounter
				recordEnemyKillFrom: id
				distanceMetres: 7
				at: 3.
			self assert: (bonus value: 3) closeTo: spec third.
			self assert: (bonus value: 12.99) closeTo: spec third.
			self assert: (bonus value: 13) equals: 0.
			encounter
				recordEnemyKillFrom: id
				distanceMetres: 2
				at: 14.
			self assert: (bonus value: 14) closeTo: spec third ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testClutchAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'clutch' ].
	specs := {{standard id.
				'clutch'.
				#(0.15 0.025 4 10).
				#(0.15 0.04 8 8)}.
			#('gear.backpack.named.DevilsDue' 'perfectClutch' #(0.20 0.025 4 10) #(0.25 0.04 6 6))}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Backpack'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			#(pve pvp)
				do: [ :mode | 
					| encounter profile threshold repair hit |
					encounter := service
							gearTalentEncounterFor: spec second
							forVerifiedUser: spec second
							mode: mode.
					profile := mode = #pve ifTrue: [ spec third ] ifFalse: [ spec fourth ].
					threshold := profile first.
					repair := profile second.
					hit := [ :critical :armor :time | 
						encounter
							clutchArmorRepairFractionOnWeaponHitCritical: critical
							armorFraction: armor
							at: time ].
					self
						assert: (hit
								value: false
								value: 0
								value: 0)
						equals: 0.
					self
						assert: (hit
								value: true
								value: threshold
								value: 0)
						equals: 0.
					self
						assert: (hit
								value: true
								value: 0.10
								value: 0)
						closeTo: 0.90 * repair.
					encounter recordClutchEnemyKillWithRedCoreCount: 0 at: 1.
					self
						assert: (hit
								value: true
								value: 1
								value: 1)
						equals: 0.
					self
						assert: (hit
								value: false
								value: 0.5
								value: 1)
						equals: 0.
					self
						assert: (hit
								value: true
								value: 0.5
								value: profile third + 0.99)
						closeTo: 0.5 * repair.
					self
						assert: (hit
								value: true
								value: 0.5
								value: profile third + 1)
						equals: 0.
					encounter recordClutchEnemyKillWithRedCoreCount: 6 at: 20.
					self
						assert: (hit
								value: true
								value: 0.5
								value: profile fourth + 19.99)
						closeTo: 0.5 * repair.
					self
						assert: (hit
								value: true
								value: 0.5
								value: profile fourth + 20)
						equals: 0.
					self
						assert: (hit
								value: true
								value: 0
								value: profile fourth + 20)
						closeTo: repair ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testCollectorGeneratesAndReloads [
	| catalog type layout talent path store item |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'gear.chest.exotic.Collector'.
	layout := type generationLayout.
	talent := (type magritteDescription children
			detect: [ :description | description label = 'Fixed talent' ]) read: type.
	self assert: talent identicalTo: (catalog talentAt: 'hoarder').
	self assert: (talent parameters at: #regenerationBelowGrenadeCount) equals: 2.
	self assert: (talent parameters at: #regenerationIntervalSeconds) equals: 30.
	self assert: (layout slots collect: #role) equals: #(core minor minor).
	self assert: (layout slots collect: #minimum) equals: #(0.015 0.012 0.06).
	self assert: (layout slots collect: #maximum) equals: #(0.15 0.06 0.12).
	self assert: (layout modSockets collect: #id) equals: #('gearMod1').
	path := (directory / 'collector.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	store
		grantItem: 'collector'
		type: type id
		values: {'core' -> 0.10.
				'minor1' -> 0.012.
				'minor2' -> 0.12} asDictionary
		from: catalog
		forOwner: 'collector-owner'.
	item := ((CIInventorySnapshotStore at: path) allRowsForOwner: 'collector-owner')
			first.
	self assert: item talentIdentifier equals: talent id.
	self assert: (item rolledAttributes collect: #value) equals: #(0.012 0.12).
	self assert: item modSlots size equals: 1
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testCombatMedicResolvesReviveProtectionAndOvercharge [
	| reference rule effects |
	reference := CIGameItemTypes buildCatalog
			namedGearReferenceAt: 'Birdie''s Quick Fix Pack'.
	rule := reference gadgetTalentRule.
	self assert: (rule evidence includesSubstring: 'Gear Named + Exotics!F81:G81').
	self assert: rule manualReviveSpeedBonus equals: 0.80.
	self assert: rule weakenedDurationReduction equals: 0.50.
	self assert: rule hiveEfficiencyBonus equals: 0.45.
	self assert: (rule damageResistanceDuringReviveFor: #reviver) equals: 0.50.
	self assert: (rule damageResistanceDuringReviveFor: #revivedAgent) equals: 0.50.
	self assert: (rule damageResistanceDuringReviveFor: #bystander) equals: 0.
	self
		assert: (rule
				damageResistanceAfterSuccessfulRevive: #hive
				for: #revivedAgent
				elapsedSeconds: 4.99)
		equals: 0.50.
	self
		assert: (rule
				damageResistanceAfterSuccessfulRevive: #hive
				for: #revivedAgent
				elapsedSeconds: 5)
		equals: 0.
	self
		assert: (rule
				damageResistanceAfterSuccessfulRevive: #manual
				for: #reviver
				elapsedSeconds: 9.99)
		equals: 0.50.
	self
		assert: (rule
				damageResistanceAfterSuccessfulRevive: #manual
				for: #reviver
				elapsedSeconds: 10)
		equals: 0.
	self
		assert: (rule
				damageResistanceAfterSuccessfulRevive: nil
				for: #reviver
				elapsedSeconds: 0) isNil.
	effects := rule effectsOnSuccessfulReviveAtGadgetTier: 5.
	self assert: (effects at: #gadgetTierBonus) equals: 1.
	self assert: (effects at: #gadgetTierBonusSeconds) equals: 5.
	self
		assert: ((rule effectsOnSuccessfulReviveAtGadgetTier: 6) at: #overchargeSeconds)
		equals: 15.
	self assert: (rule effectsOnSuccessfulReviveAtGadgetTier: #overcharge) isNil
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testCombinedArmsAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'combinedArms' ].
	specs := {{standard id.
				'combinedArms'.
				0.25.
				0.12}.
			#('gear.backpack.named.ForceMultiplier' 'perfectCombinedArms' 0.30 0.16)}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Backpack'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			#(pve pvp)
				do: [ :mode | 
					| encounter bonus duration |
					encounter := service
							gearTalentEncounterFor: spec second
							forVerifiedUser: spec second
							mode: mode.
					bonus := mode = #pve ifTrue: [ spec third ] ifFalse: [ spec fourth ].
					duration := mode = #pve ifTrue: [ 3 ] ifFalse: [ 4 ].
					self assert: (encounter totalSkillDamageBonusAt: 0) equals: 0.
					encounter recordEnemyShotCritical: false at: 1.
					self assert: (encounter totalSkillDamageBonusAt: 1) closeTo: bonus.
					self
						assert: (encounter totalSkillDamageBonusAt: duration + 0.99)
						closeTo: bonus.
					self assert: (encounter totalSkillDamageBonusAt: duration + 1) equals: 0.
					encounter recordEnemyShotCritical: true at: duration + 2.
					encounter recordEnemyShotCritical: false at: duration + 3.
					self
						assert: (encounter totalSkillDamageBonusAt: duration * 2 + 2.99)
						closeTo: bonus.
					self
						assert: (encounter totalSkillDamageBonusAt: duration * 2 + 3)
						equals: 0 ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testCompanionAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'companion' ].
	specs := {{standard id.
				'companion'.
				5.
				0.15.
				'Backpack'}.
			#('gear.chest.named.Henri' 'perfectCompanion' 10 0.20 'Chest')}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: spec fifth.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter radius bonus proximity |
			self assert: ((catalog talentAt: spec second) parametersForMode: #pvp) isNil.
			encounter := service
					pveGearTalentEncounterFor: spec second
					forVerifiedUser: spec second.
			radius := spec third.
			bonus := spec fourth.
			proximity := [ :ally :gadget | 
				encounter
					companionWeaponDamageBonusAtAllyDistanceMetres: ally
					gadgetDistanceMetres: gadget ].
			self assert: (proximity value: nil value: nil) equals: 0.
			self assert: (proximity value: radius + 0.01 value: nil) equals: 0.
			self assert: (proximity value: radius value: nil) closeTo: bonus.
			self assert: (proximity value: nil value: radius) closeTo: bonus.
			self assert: (proximity value: radius value: radius) closeTo: bonus.
			self assert: (proximity value: -1 value: radius + 0.01) equals: 0.
			self assert: (proximity value: radius + 0.01 value: radius + 0.01) equals: 0 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testComposureAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'composure' ].
	specs := {{standard id.
				'composure'.
				0.15}.
			#('gear.backpack.named.Bulldog' 'perfectComposure' 0.20)}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Backpack'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter |
			self assert: ((catalog talentAt: spec second) parametersForMode: #pvp) isNil.
			encounter := service
					pveGearTalentEncounterFor: spec second
					forVerifiedUser: spec second.
			self assert: (encounter totalWeaponDamageBonusAt: 0) equals: 0.
			encounter coverState: #inCover at: 1.
			self assert: (encounter totalWeaponDamageBonusAt: 1) closeTo: spec third.
			encounter coverState: #coverMove at: 2.
			self assert: (encounter totalWeaponDamageBonusAt: 2) equals: 0.
			encounter coverState: #inCover at: 3.
			self assert: (encounter totalWeaponDamageBonusAt: 3) closeTo: spec third.
			encounter coverState: #exposed at: 4.
			self assert: (encounter totalWeaponDamageBonusAt: 4) equals: 0 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testConcussionAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'concussion' ].
	specs := {{standard id.
				'concussion'.
				0.10}.
			{standard id.
				'perfectConcussion'.
				0.20}}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.	"The workbook documents Perfect values without an acquisition item."
			id = 'perfectConcussion' ifTrue: [ catalog talentPool: {id} for: type id ].
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Backpack'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter bonus |
			self assert: ((catalog talentAt: spec second) parametersForMode: #pvp) isNil.
			encounter := service
					pveGearTalentEncounterFor: spec second
					forVerifiedUser: spec second.
			bonus := spec third.
			encounter
				recordConcussionEnemyWeaponHitHeadshot: false
				killed: true
				weaponClass: #rifle
				at: 0.
			self assert: (encounter totalWeaponDamageBonusAt: 0) equals: 0.
			encounter
				recordConcussionEnemyWeaponHitHeadshot: true
				killed: false
				weaponClass: #rifle
				at: 1.
			self assert: (encounter totalWeaponDamageBonusAt: 2.49) closeTo: bonus.
			self assert: (encounter totalWeaponDamageBonusAt: 2.5) equals: 0.
			encounter
				recordConcussionEnemyWeaponHitHeadshot: true
				killed: true
				weaponClass: #marksmanRifle
				at: 3.
			self assert: (encounter totalWeaponDamageBonusAt: 7.99) closeTo: bonus + 0.15.
			self assert: (encounter totalWeaponDamageBonusAt: 8) closeTo: 0.15.
			encounter
				recordConcussionEnemyWeaponHitHeadshot: true
				killed: false
				weaponClass: #rifle
				at: 12.
			self assert: (encounter totalWeaponDamageBonusAt: 12) closeTo: bonus + 0.15.
			self assert: (encounter totalWeaponDamageBonusAt: 13) closeTo: bonus.
			self assert: (encounter totalWeaponDamageBonusAt: 13.5) equals: 0 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testCoreStrengthCoreChoicesSurviveReload [
	| catalog store type slot runner values snapshot |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	type := catalog typeAt: 'gear.classified.CoreStrength.mask.CoreStrengthMask'.
	slot := type generationLayout slots first.
	runner := CIGearCatalogRunner new.
	values := runner
			generationValuesFor: type generationLayout
			layoutBoundary: #maximum.
	self
		assert: slot eligibleAttributeIds asArray
		equals: #('gear.core.armor' 'gear.core.skillTier' 'gear.core.weaponDamage').
	slot eligibleAttributes
		do: [ :definition | 
			values
				at: slot id
				put: (CIGearAttributeRoll
						attribute: definition id
						value: (slot maximumFor: definition)).
			store
				grantItem: definition id
				type: type id
				values: values
				from: catalog
				forOwner: 'core-choices' ].
	snapshot := (directory / 'core-strength-choices.ston') fullName.
	(CIInventorySnapshotStore at: snapshot)
		replaceRows: (store allRowsForOwner: 'core-choices')
		forOwner: 'core-choices'.
	self
		assert: (((CIInventorySnapshotStore at: snapshot) allRowsForOwner: 'core-choices')
				collect: [ :row | row primaryAttribute attributeIdentifier ]) sorted asArray
		equals: #('armor' 'skillTier' 'weaponDamage')
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testCoverShooterCombatEvents [
	| catalog type store definition id item encounter shot bonus |
	catalog := CIGameItemTypes buildCatalog.
	definition := 'weapon.lmg.exotic.BigAlejandro'.
	type := catalog typeAt: definition.
	id := 'big-alejandro'.
	store := CIInventoryReadStore new.
	self startInventory.
	item := store
			grantItem: id
			type: definition
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			forOwner: id
			using: [ 0.5 ].
	self assert: item talentIdentifier equals: definition , '.talent'.
	service replaceReadRows: {item} forOwner: id.
	service
		equipWeapon: id
		inSlot: type slotIdentifier
		forVerifiedUser: id.
	service stop.
	service := nil.
	self startInventory.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: encounter evidence equals: 'Weapons Named + Exotics!E118'.
	shot := [ :weapon :cover :time | 
		encounter
			coverShooterShotFrom: weapon
			inCover: cover
			at: time ].
	bonus := [ :time | encounter coverShooterWeaponDamageBonusFrom: id at: time ].
	self
		assert: (shot
				value: 'other'
				value: true
				value: 0)
		equals: 0.
	self
		assert: (shot
				value: id
				value: false
				value: 0)
		equals: 0.
	encounter
		recordCoverShooterKillFrom: id
		inCover: true
		at: 0.
	self assert: encounter coverShooterExpiresAt isNil.
	self
		assert: (shot
				value: id
				value: true
				value: 1)
		equals: 0.
	self
		assert: (shot
				value: id
				value: false
				value: 2)
		equals: 1 / 100.
	self assert: (bonus value: 2) equals: 1 / 100.
	98
		timesRepeat: [ shot
				value: id
				value: true
				value: 3 ].
	self assert: (bonus value: 3) equals: 99 / 100.
	self
		assert: (shot
				value: id
				value: true
				value: 4)
		equals: 99 / 100.
	self
		assert: (shot
				value: id
				value: true
				value: 4)
		equals: 1.
	self assert: (bonus value: 4) equals: 1.
	encounter
		recordCoverShooterKillFrom: 'other'
		inCover: true
		at: 10.
	encounter
		recordCoverShooterKillFrom: id
		inCover: false
		at: 11.
	self assert: (bonus value: 15.99) equals: 1.
	self assert: (bonus value: 16) equals: 0.
	shot
		value: id
		value: true
		value: 17.
	encounter
		recordCoverShooterKillFrom: id
		inCover: true
		at: 30.
	self
		assert: (encounter coverShooterExpiresAtDescription read: encounter)
		equals: 45.
	self assert: (bonus value: 44.99) equals: 1 / 100.
	self assert: (bonus value: 45) equals: 0.
	shot
		value: id
		value: true
		value: 46.
	encounter recordCoverShooterReloadFrom: 'other' at: 47.
	encounter
		recordCoverShooterSwapFrom: 'other'
		to: 'third'
		at: 47.
	encounter
		recordCoverShooterSwapFrom: id
		to: id
		at: 47.
	self assert: (bonus value: 47) equals: 1 / 100.
	encounter recordCoverShooterReloadFrom: id at: 48.
	self assert: (bonus value: 48) equals: 0.
	shot
		value: id
		value: true
		value: 49.
	encounter
		recordCoverShooterSwapFrom: id
		to: 'other'
		at: 50.
	self assert: (bonus value: 50) equals: 0.
	shot
		value: id
		value: true
		value: 51.
	encounter recordCoverShooterCombatExitAt: 52.
	self assert: (bonus value: 52) equals: 0.
	shot
		value: id
		value: true
		value: 53.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: (bonus value: 0) equals: 0
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testDeterminedCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.rifle.ACRSS' 'determined' false) #('weapon.marksmanRifle.named.Relic' 'weapon.marksmanRifle.named.Relic.talent' true) #('weapon.pistol.named.Prophet' 'weapon.pistol.named.Prophet.talent' true)).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: (catalog typeAt: id) slotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id hit |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			encounter
				recordDeterminedKillFrom: id
				headshot: false
				usedDetermined: false
				at: 0.
			encounter
				recordDeterminedKillFrom: 'other'
				headshot: true
				usedDetermined: false
				at: 0.
			self
				assert: (encounter
						consumeDeterminedHitFrom: id
						landed: true
						at: 1) isNil.
			encounter
				recordDeterminedKillFrom: id
				headshot: true
				usedDetermined: false
				at: 2.
			self
				assert: (encounter
						consumeDeterminedHitFrom: id
						landed: false
						at: 3) isNil.
			self
				assert: (encounter
						consumeDeterminedHitFrom: 'other'
						landed: true
						at: 4) isNil.
			hit := encounter
					consumeDeterminedHitFrom: id
					landed: true
					at: 5.
			self assert: (hit at: #headshot).
			self assert: (hit includesKey: #critical) equals: spec third.
			spec third
				ifTrue: [ self assert: (hit at: #critical).
					encounter
						recordDeterminedKillFrom: id
						headshot: true
						usedDetermined: true
						at: 5 ].
			self
				assert: (encounter
						consumeDeterminedHitFrom: id
						landed: true
						at: 6) isNil.
			encounter
				recordDeterminedKillFrom: id
				headshot: true
				usedDetermined: false
				at: 7.
			self
				assert: ((encounter
						consumeDeterminedHitFrom: id
						landed: true
						at: 8) at: #headshot) ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testDiamondbackCombatEventsAfterReload [
	| catalog type store id item encounter select shot choice distances outcome |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'weapon.rifle.exotic.Diamondback'.
	store := CIInventoryReadStore new.
	id := 'generated-diamondback'.
	self startInventory.
	item := store
			grantItem: id
			type: type id
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			forOwner: id
			using: [ 0.5 ].
	self assert: item talentIdentifier equals: type id , '.talent'.
	service replaceReadRows: {item} forOwner: id.
	service
		equipWeapon: id
		inSlot: type slotIdentifier
		forVerifiedUser: id.
	service stop.
	service := nil.
	self startInventory.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: encounter evidence equals: 'Weapons Named + Exotics!E154'.
	select := [ :ranges :reload :chooser :time | 
		encounter
			selectDiamondbackMarkFrom: id
			enemyDistances: ranges
			reloading: reload
			choose: chooser
			at: time ].
	shot := [ :target :time | 
		encounter
			diamondbackShotFrom: id
			target: target
			at: time ].
	distances := {'edge' -> 20.
			'near' -> 8.
			'outside' -> 20.01} asDictionary.
	choice := [ :candidates | 
		self assert: candidates asArray equals: #('edge' 'near').
		candidates first ].
	self
		assert: (select
				value: Dictionary new
				value: false
				value: choice
				value: 0) isNil.
	self
		assert: (select
				value: distances
				value: false
				value: choice
				value: 0)
		equals: 'edge'.
	self
		assert: (encounter diamondbackMarkedTargetDescription read: encounter)
		equals: 'edge'.
	self
		assert: (encounter
				diamondbackShotFrom: 'other'
				target: 'edge'
				at: 0) isNil.
	self deny: (shot value: nil value: 0) guaranteedCritical.
	self deny: (shot value: 'near' value: 0) guaranteedCritical.
	outcome := shot value: 'edge' value: 1.
	self assert: (outcome guaranteedCriticalDescription read: outcome).
	self assert: outcome damageMultiplier equals: 6 / 5.
	self assert: encounter diamondbackMarkedTarget isNil.
	self assert: (shot value: 'near' value: 2) guaranteedCritical.
	self assert: (shot value: 'near' value: 2) damageMultiplier equals: 1.
	self
		assert: (select
				value: distances
				value: false
				value: choice
				value: 5.99) isNil.
	self assert: (shot value: 'edge' value: 5.99) guaranteedCritical.
	self deny: (shot value: 'edge' value: 6) guaranteedCritical.
	self
		assert: (select
				value: distances
				value: false
				value: [ :ids | ids last ]
				value: 6)
		equals: 'near'.
	self
		assert: (select
				value: {'far' -> 35.
						'nearest' -> 21} asDictionary
				value: true
				value: choice
				value: 7)
		equals: 'nearest'.
	self assert: (shot value: 'nearest' value: 7) damageMultiplier equals: 6 / 5.
	self
		assert: (select
				value: distances
				value: true
				value: choice
				value: 8)
		equals: 'edge'.
	self assert: (shot value: 'near' value: 8) guaranteedCritical.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: encounter diamondbackMarkedTarget isNil.
	self deny: (shot value: 'edge' value: 0) guaranteedCritical
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testDistanceCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.assaultRifle.AUGA3CQC' 'distance' nil) #('weapon.shotgun.named.TheSendOff' 'weapon.shotgun.named.TheSendOff.talent' 1.0)).
	self deny: ((catalog talentPoolFor: specs first first) includes: 'distance').
	catalog talentPool: #('distance') for: specs first first.
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: (catalog typeAt: id) slotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id modifiers |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			self
				assert: (encounter
						recordWeaponShotFrom: 'other'
						magazineCapacity: 30
						roundsBeforeShot: 30
						at: 0) isNil.
			modifiers := encounter
					recordWeaponShotFrom: id
					magazineCapacity: 30
					roundsBeforeShot: 30
					at: 1.
			self assert: (modifiers at: #optimalRange) equals: spec third.
			self
				assert: (encounter
						recordWeaponShotFrom: id
						magazineCapacity: 30
						roundsBeforeShot: 1
						at: 10)
				equals: modifiers.
			self
				assert: (encounter
						recordWeaponShotFrom: id
						magazineCapacity: 30
						roundsBeforeShot: 0
						at: 11) isNil ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testDoctorHomeMarksExpireAndNemesisKeepsItsDocumentedBounds [
	| catalog type store id item doctor nemesis pickup |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'weapon.launch.doctorHome'.
	store := CIInventoryReadStore new.
	id := 'generated-doctor-home'.
	self startInventory.
	item := store
			grantItem: id
			type: type id
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			forOwner: id
			using: [ 0.5 ].
	self assert: item talentIdentifier equals: 'doctorHome'.
	service replaceReadRows: {item} forOwner: id.
	service
		equipWeapon: id
		inSlot: type slotIdentifier
		forVerifiedUser: id.
	type := catalog typeAt: 'weapon.launch.nemesis'.
	item := store
			grantItem: 'generated-nemesis'
			type: type id
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			forOwner: 'nemesis-owner'
			using: [ 0.5 ].
	self assert: item talentIdentifier equals: 'electromagneticAccelerator'.
	service replaceReadRows: {item} forOwner: 'nemesis-owner'.
	service
		equipWeapon: 'generated-nemesis'
		inSlot: type slotIdentifier
		forVerifiedUser: 'nemesis-owner'.
	service stop.
	service := nil.
	self startInventory.
	doctor := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: doctor evidence equals: 'Weapons Named + Exotics!E156'.
	self
		deny: (doctor
				recordDoctorHomeHitFrom: 'other'
				on: 'target'
				at: 0).
	self assert: (doctor doctorHomePickupOnKillOf: 'target' at: 0) isNil.
	self
		assert: (doctor
				recordDoctorHomeHitFrom: id
				on: 'target'
				at: 1).
	self
		assert: (doctor
				recordDoctorHomeHitFrom: id
				on: 'expired'
				at: 1).
	self assert: (doctor doctorHomePickupOnKillOf: 'unmarked' at: 2) isNil.
	pickup := doctor doctorHomePickupOnKillOf: 'target' at: 5.99.
	self assert: pickup class equals: CIPartyArmorRepairPickup.
	self assert: pickup fraction equals: 0.10.
	self deny: pickup grantsBonusArmor.
	self assert: (doctor doctorHomePickupOnKillOf: 'target' at: 5.99) isNil.
	self assert: (doctor doctorHomePickupOnKillOf: 'expired' at: 6) isNil.
	self
		assert: (doctor
				recordDoctorHomeHitFrom: id
				on: 'fresh'
				at: 7).
	doctor := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: (doctor doctorHomePickupOnKillOf: 'fresh' at: 0) isNil.
	nemesis := service
			exoticWeaponEncounterFor: 'generated-nemesis'
			forVerifiedUser: 'nemesis-owner'.
	self assert: nemesis evidence equals: 'Weapons Named + Exotics!E167'.
	self assert: nemesis nemesisChargeDamageBounds equals: #(0 1).
	#(0 0.5 1)
		do: [ :fraction | 
			self
				assert: (nemesis damageMultiplierForResolvedNemesisCharge: fraction)
				equals: fraction ].
	self assert: (doctor damageMultiplierForResolvedNemesisCharge: 0.5) isNil.
	self
		should: [ nemesis damageMultiplierForResolvedNemesisCharge: -0.01 ]
		raise: Error.
	self
		should: [ nemesis damageMultiplierForResolvedNemesisCharge: 1.01 ]
		raise: Error.
	self
		should: [ nemesis damageMultiplierForResolvedNemesisCharge: nil ]
		raise: Error
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testDouglasAndBreakingPointThresholdsAndUpgrades [
	| catalog runner loadout activate douglas breakingPoint |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	douglas := CIWorkbookFamilyData brandIdentifierFor: 'Douglas & Harding'.
	breakingPoint := 'breakingPoint'.
	loadout := [ :family :slots | 
		slots
			collect: [ :slot | 
				| type row |
				type := catalog activeDefinitions
						detect: [ :definition | 
							(definition isKindOf: CIWorkbookFamilyGearType)
								and: [ definition gearFamilyIdentifier = family
										and: [ definition gearSlotIdentifier = slot ] ] ].
				row := CIInventoryReadStore new
						grantItem: type id
						type: type id
						values: (runner
								generationValuesFor: type generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'families'
						using: [ 0 ].
				row equippedSlotIdentifier: slot.
				row ] ].
	activate := [ :family :slots :mode | 
		(CILoadoutFamilyEvaluator new
			evaluateRows: (loadout value: family value: slots)
			catalogue: catalog
			mode: mode) detect: [ :activation | activation family id = family ] ].
	#(pve pvp)
		do: [ :mode | 
			(0 to: 3)
				do: [ :count | 
					| activation |
					activation := activate
							value: douglas
							value: (#('Mask' 'Gloves' 'KneePads') first: count)
							value: mode.
					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: (#(0.24 0.20 0.50) first: count) ] ].
	self
		assert: (catalog
				typeAt: (catalog namedGearReferenceAt: 'Punch Drunk') itemDefinitionIdentifier)
				gearFamily
		identicalTo: (catalog gearFamilyAt: douglas).
	(1 to: 3)
		do: [ :count | 
			| activation |
			activation := activate
					value: breakingPoint
					value: (#('Mask' 'Chest' 'Backpack') first: count)
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: (2 to: count) asArray.
			self
				assertEmpty: (activation onPointEffectsOnReloadWithStacks: 2 bonusActive: false) ].
	#(#('Mask' 'Gloves' 'KneePads' 'Chest') #('Mask' 'Gloves' 'KneePads' 'Backpack') #('Mask' 'Gloves' 'Chest' 'Backpack'))
		withIndexDo: [ :slots :index | 
			| activation reload |
			activation := activate
					value: breakingPoint
					value: slots
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: #(2 3 4).
			self
				assert: (activation modifiers collect: #magnitude) asArray
				equals: #(0.30 0.30 0.30 0.30).
			self
				assert: (activation
						onPointStacksFrom: 2
						hitWith: #rifle
						magazineCapacity: 3
						bonusActive: false)
				equals: 3.
			self
				assert: (activation
						onPointStacksFrom: 3
						hitWith: #marksmanRifle
						magazineCapacity: 3
						bonusActive: false)
				equals: 3.
			self
				assert: (activation
						onPointStacksFrom: 2
						hitWith: #shotgun
						magazineCapacity: 3
						bonusActive: false)
				equals: 2.
			self
				assert: (activation
						onPointStacksFrom: 2
						hitWith: #rifle
						magazineCapacity: 3
						bonusActive: true)
				equals: 2.
			self
				assertEmpty: (activation onPointEffectsOnReloadWithStacks: 0 bonusActive: false).
			reload := activation onPointEffectsOnReloadWithStacks: 2 bonusActive: false.
			self assert: (reload at: #consumeStacks) equals: 2.
			self assert: (reload at: #refillMagazine).
			self assert: (reload at: #weaponHandling) equals: 0.04.
			self
				assert: (reload at: #additiveWeaponDamage)
				equals: (#(0.08 0.18 0.18) at: index).
			self assert: (reload at: #durationSeconds) equals: (#(40 20 40) at: index).
			self
				assert: ((activation onPointEffectsOnReloadWithStacks: 0 bonusActive: true)
						at: #endBonus).
			self assert: (activation onPointEffectsOnBonusExpiry at: #refillMagazine) ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testEagleStrikeCombatEvents [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.assaultRifle.exotic.EagleBearer' 'weapon.assaultRifle.exotic.EagleBearer.talent')).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: (catalog typeAt: id) slotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id settlement |
			id := spec first.
			encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
			self
				assert: (encounter eagleStrikeAccuracyCapWhileContinuouslyFiringFrom: id at: 0)
				equals: 0.30.
			self
				assert: (encounter eagleStrikeAccuracyCapWhileContinuouslyFiringFrom: 'other' at: 0)
						isNil.
			encounter
				recordEagleStrikeKillFrom: id
				headshot: false
				at: 1.
			encounter
				recordEagleStrikeKillFrom: 'other'
				headshot: true
				at: 1.
			self
				assert: ((encounter recordEagleStrikeDamageTaken: 100 at: 1) at: #immediateDamage)
				equals: 100.
			encounter
				recordEagleStrikeKillFrom: id
				headshot: true
				at: 2.
			self
				assert: ((encounter recordEagleStrikeDamageTaken: 100 at: 2) at: #deferredDamage)
				equals: 40.
			encounter
				recordEagleStrikeHitFrom: id
				zone: #body
				at: 3.
			self
				assert: ((encounter recordEagleStrikeDamageTaken: 100 at: 3) at: #deferredDamage)
				equals: 41.
			encounter
				recordEagleStrikeHitFrom: id
				zone: #head
				at: 4.
			self
				assert: ((encounter recordEagleStrikeDamageTaken: 100 at: 4) at: #deferredDamage)
				equals: 46.
			10
				timesRepeat: [ encounter
						recordEagleStrikeHitFrom: id
						zone: #head
						at: 5 ].
			self
				assert: ((encounter recordEagleStrikeDamageTaken: 100 at: 5) at: #deferredDamage)
				equals: 80.
			self assertEmpty: (encounter takeEagleStrikeSettlementsAt: 16.99).
			settlement := (encounter takeEagleStrikeSettlementsAt: 17) first.
			self assert: (settlement at: #damageDue) equals: 207.
			self
				assert: ((encounter recordEagleStrikeDamageTaken: 100 at: 17) at: #deferredDamage)
				equals: 0.
			encounter
				recordEagleStrikeKillFrom: id
				headshot: true
				at: 18.
			encounter recordEagleStrikeDamageTaken: 100 at: 18.
			encounter
				recordEagleStrikeKillFrom: id
				headshot: false
				at: 19.
			self
				assert: ((encounter takeEagleStrikeSettlementsAt: 33) first at: #damageDue) isNil.
			encounter
				recordEagleStrikeKillFrom: id
				headshot: true
				at: 34.
			encounter recordEagleStrikeDamageTaken: 100 at: 34.
			encounter
				recordEagleStrikeKillFrom: 'other'
				headshot: true
				at: 35.
			2
				timesRepeat: [ encounter
						recordEagleStrikeKillFrom: id
						headshot: false
						at: 36 ].
			settlement := (encounter takeEagleStrikeSettlementsAt: 49) first.
			self assert: (settlement at: #kills) equals: 3.
			self assert: (settlement at: #damageDue) equals: 0.
			self assertEmpty: (encounter takeEagleStrikeSettlementsAt: 49) ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testEdelweissAndStrikersBattlegearThresholdsAndUpgrades [
	| catalog runner loadout activate edelweiss strikersBattlegear |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	edelweiss := 'brand.workbook.edelweissgpz'.
	strikersBattlegear := 'strikersBattlegear'.
	loadout := [ :family :slots | 
		slots
			collect: [ :slot | 
				| type row |
				type := catalog activeDefinitions
						detect: [ :definition | 
							(definition isKindOf: CIWorkbookFamilyGearType)
								and: [ definition gearFamilyIdentifier = family
										and: [ definition gearSlotIdentifier = slot ] ] ].
				row := CIInventoryReadStore new
						grantItem: type id
						type: type id
						values: (runner
								generationValuesFor: type generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'families'
						using: [ 0 ].
				row equippedSlotIdentifier: slot.
				row ] ].
	activate := [ :family :slots :mode | 
		(CILoadoutFamilyEvaluator new
			evaluateRows: (loadout value: family value: slots)
			catalogue: catalog
			mode: mode) detect: [ :activation | activation family id = family ] ].
	#('Momma Badger' 'Benefactor')
		do: [ :name | 
			| type |
			type := catalog
					typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier.
			self assert: type gearFamily identicalTo: (catalog gearFamilyAt: edelweiss) ].
	#(0 1 2 3)
		do: [ :count | 
			#(pve pvp)
				do: [ :mode | 
					| activation |
					activation := activate
							value: edelweiss
							value: (#('Mask' 'Gloves' 'KneePads') first: count)
							value: mode.
					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: ((mode = #pve ifTrue: [ #(0.18 0.20 0.08) ] ifFalse: [ #(0.18 0.20 0.08) ])
								first: count) ] ].
	#(1 2 3)
		do: [ :count | 
			| activation state |
			activation := activate
					value: strikersBattlegear
					value: (#('Mask' 'Chest' 'Backpack') first: count)
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: (2 to: count) asArray.
			state := CIRedLotusEncounterState forActivation: activation.
			self assert: state recordWeaponHit equals: 0.
			self assert: state damageMultiplier equals: 1 ].
	#(#('Mask' 'Gloves' 'KneePads' 'Chest') #('Mask' 'Gloves' 'KneePads' 'Backpack') #('Mask' 'Gloves' 'Chest' 'Backpack'))
		withIndexDo: [ :slots :index | 
			| activations activation state encounter cap decay perStack |
			activations := CILoadoutFamilyEvaluator new
					evaluateRows: (loadout value: strikersBattlegear value: slots)
					catalogue: catalog
					mode: #pve.
			activation := activations
					detect: [ :each | each family id = strikersBattlegear ].
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: #(2 3 4).
			self
				assert: (activation modifiers collect: #magnitude) asArray
				equals: #(0.15 0.15).
			state := CIRedLotusEncounterState forActivation: activation.
			encounter := CIClassifiedEncounter forActivations: activations.
			cap := #(200 100 200) at: index.
			decay := #(3 2 3) at: index.
			perStack := #(0.0065 0.009 0.009) at: index.
			50 timesRepeat: [ state recordWeaponHit ].
			self assert: state decayTick equals: 49.
			51 timesRepeat: [ state recordWeaponHit ].
			self assert: state decayTick equals: 98.
			201
				timesRepeat: [ state recordWeaponHit.
					encounter recordWeaponHit ].
			self assert: state stacks equals: cap.
			self assert: state damageMultiplier closeTo: 1 + (cap * perStack).
			self
				assert: encounter redLotusDamageMultiplier
				closeTo: state damageMultiplier.
			self assert: state decayTick equals: cap - decay ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testEfficientAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'efficient' ].
	specs := {{standard id.
				'efficient'.
				#(10 0.50 2).
				#(14 0.35 1.30)}.
			#('gear.chest.named.EverydayCarrier' 'perfectlyEfficient' #(10 0.75 2) #(14 0.50 1.40))}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Chest'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			#(pve pvp)
				do: [ :mode | 
					| encounter profile delay chance multiplier result |
					encounter := service
							gearTalentEncounterFor: spec second
							forVerifiedUser: spec second
							mode: mode.
					profile := mode = #pve ifTrue: [ spec third ] ifFalse: [ spec fourth ].
					delay := profile first.
					chance := profile second.
					multiplier := profile third.
					result := encounter recordEfficientArmorKitUseWithRoll: 0 at: 0.
					self deny: (result at: #retainsArmorKit).
					self assert: (result at: #specializationArmorKitBonusMultiplier) equals: 1.
					encounter recordEfficientEquipped: true at: 1.
					encounter recordEfficientEquipped: true at: 2.
					result := encounter recordEfficientArmorKitUseWithRoll: 0 at: delay + 0.99.
					self deny: (result at: #retainsArmorKit).
					self assert: (result at: #specializationArmorKitBonusMultiplier) equals: 1.
					result := encounter
							recordEfficientArmorKitUseWithRoll: chance
							at: delay + 1.
					self deny: (result at: #retainsArmorKit).
					self
						assert: (result at: #specializationArmorKitBonusMultiplier)
						closeTo: multiplier.
					result := encounter
							recordEfficientArmorKitUseWithRoll: chance - 0.001
							at: delay + 2.
					self assert: (result at: #retainsArmorKit).
					self
						assert: (result at: #specializationArmorKitBonusMultiplier)
						closeTo: multiplier.
					encounter recordEfficientEquipped: false at: delay + 3.
					result := encounter recordEfficientArmorKitUseWithRoll: 0 at: delay + 3.
					self deny: (result at: #retainsArmorKit).
					self assert: (result at: #specializationArmorKitBonusMultiplier) equals: 1.
					encounter recordEfficientEquipped: true at: delay + 4.
					result := encounter
							recordEfficientArmorKitUseWithRoll: 0
							at: 2 * delay + 3.99.
					self deny: (result at: #retainsArmorKit).
					result := encounter recordEfficientArmorKitUseWithRoll: 0 at: 2 * delay + 4.
					self assert: (result at: #retainsArmorKit) ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testElectriqueAndNegotiatorsDilemmaThresholdsAndUpgrades [
	| catalog runner loadout activate electrique negotiatorsDilemma |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	electrique := 'brand.workbook.electrique'.
	negotiatorsDilemma := 'negotiatorsDilemma'.
	loadout := [ :family :slots | 
		slots
			collect: [ :slot | 
				| type row |
				type := catalog activeDefinitions
						detect: [ :definition | 
							(definition isKindOf: CIWorkbookFamilyGearType)
								and: [ definition gearFamilyIdentifier = family
										and: [ definition gearSlotIdentifier = slot ] ] ].
				row := CIInventoryReadStore new
						grantItem: type id
						type: type id
						values: (runner
								generationValuesFor: type generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'families'
						using: [ 0 ].
				row equippedSlotIdentifier: slot.
				row ] ].
	activate := [ :family :slots :mode | 
		(CILoadoutFamilyEvaluator new
			evaluateRows: (loadout value: family value: slots)
			catalogue: catalog
			mode: mode) detect: [ :activation | activation family id = family ] ].
	#('Lavoisier' 'Henri' 'Snow Machine')
		do: [ :name | 
			| type |
			type := catalog
					typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier.
			self assert: type gearFamily identicalTo: (catalog gearFamilyAt: electrique) ].
	#(0 1 2 3)
		do: [ :count | 
			#(pve pvp)
				do: [ :mode | 
					| activation |
					activation := activate
							value: electrique
							value: (#('Mask' 'Gloves' 'KneePads') first: count)
							value: mode.
					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: ((mode = #pve ifTrue: [ #(0.10 0.20 0.08) ] ifFalse: [ #(0.06 0.30 0.06) ])
								first: count) ] ].
	#(1 2 3)
		do: [ :count | 
			| activation state |
			activation := activate
					value: negotiatorsDilemma
					value: (#('Mask' 'Chest' 'Backpack') first: count)
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: (2 to: count) asArray.
			state := CINegotiatorsDilemmaEncounterState forActivation: activation.
			self deny: (state markOnCriticalHit: 1 at: 0) ].
	#(#('Mask' 'Gloves' 'KneePads' 'Chest') #('Mask' 'Gloves' 'KneePads' 'Backpack') #('Mask' 'Gloves' 'Chest' 'Backpack'))
		withIndexDo: [ :slots :index | 
			| activation state cap transfer damage |
			activation := activate
					value: negotiatorsDilemma
					value: slots
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: #(2 3 4).
			self
				assert: (activation modifiers collect: #magnitude) asArray
				equals: #(0.15 0.20).
			state := CINegotiatorsDilemmaEncounterState forActivation: activation.
			cap := #(5 3 5) at: index.
			transfer := #(60 112 112) at: index.
			1
				to: cap
				do: [ :enemy | self assert: (state markOnCriticalHit: enemy at: 0) ].
			self deny: (state markOnCriticalHit: cap + 1 at: 0).
			damage := state
					damageTransferredFromCriticalHitOn: 1
					damageDealt: 100
					at: 19.99.
			self assert: damage size equals: cap - 1.
			self deny: (damage includesKey: 1).
			damage valuesDo: [ :amount | self assert: amount closeTo: transfer ].
			self
				assertEmpty: (state
						damageTransferredFromCriticalHitOn: 1
						damageDealt: 100
						at: 20).
			1
				to: 11
				do: [ :enemy | 
					self assert: (state markOnCriticalHit: enemy at: 20).
					state recordEnemyDeath: enemy at: 20 ].
			self assert: state criticalHitDamageBonus closeTo: 1.
			self assert: (state markOnCriticalHit: 1 at: 20).
			state endCombat.
			self assert: state criticalHitDamageBonus equals: 0.
			self assert: state markedEnemyCount equals: 0 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testEmpathicResolveAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'empathicResolve' ].
	specs := {{standard id.
				'empathicResolve'.
				#(20 0.15 0.07).
				#(7 0.12 0.07)}.
			#('gear.chest.named.Benefactor' 'perfectEmpathicResolve' #(10 0.20 0.15) #(7 0.15 0.10))}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Chest'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			#(pve pvp)
				do: [ :mode | 
					| encounter profile duration allyMax selfMax bonus |
					encounter := service
							gearTalentEncounterFor: spec second
							forVerifiedUser: spec second
							mode: mode.
					profile := mode = #pve ifTrue: [ spec third ] ifFalse: [ spec fourth ].
					duration := profile first.
					allyMax := profile second.
					selfMax := profile third.
					bonus := [ :recipient :time | encounter empathicResolveDamageBonusRangeFor: recipient at: time ].
					self
						deny: (encounter
								recordEmpathicResolveRepairTo: 'enemy'
								role: #enemy
								utility: 6
								at: 0).
					self
						deny: (encounter
								recordEmpathicResolveRepairTo: nil
								role: #ally
								utility: 6
								at: 0).
					self assert: (bonus value: 'enemy' value: 0) equals: #(0 0).
					self
						assert: (encounter
								recordEmpathicResolveRepairTo: 'owner'
								role: #self
								utility: 0
								at: 1).
					self assert: (bonus value: 'owner' value: 1) equals: #(0.01 0.01).
					self
						assert: (encounter
								recordEmpathicResolveRepairTo: 'ally'
								role: #ally
								utility: 6
								at: 2).
					self
						assert: (bonus value: 'ally' value: 2)
						equals: {allyMax.
								allyMax}.
					self
						assert: (encounter
								recordEmpathicResolveRepairTo: 'other'
								role: #ally
								utility: 3
								at: 3).
					self
						assert: (bonus value: 'other' value: 3)
						equals: {0.03.
								allyMax}.
					self
						assert: (bonus value: 'owner' value: duration + 0.99)
						equals: #(0.01 0.01).
					self assert: (bonus value: 'owner' value: duration + 1) equals: #(0 0).
					self
						assert: (bonus value: 'ally' value: duration + 1)
						equals: {allyMax.
								allyMax}.
					self
						assert: (encounter
								recordEmpathicResolveRepairTo: 'owner'
								role: #self
								utility: 6
								at: duration + 1).
					self
						assert: (bonus value: 'owner' value: duration + 1)
						equals: {selfMax.
								selfMax}.
					self assert: (bonus value: 'ally' value: duration + 2) equals: #(0 0).
					self assert: (bonus value: 'other' value: duration + 3) equals: #(0 0) ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testEmpressAndOngoingDirectiveThresholdsAndUpgrades [
	| catalog runner loadout activate empress ongoingDirective |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	empress := 'brand.workbook.empressinternational'.
	ongoingDirective := 'ongoingDirective'.
	loadout := [ :family :slots | 
		slots
			collect: [ :slot | 
				| type row |
				type := catalog activeDefinitions
						detect: [ :definition | 
							(definition isKindOf: CIWorkbookFamilyGearType)
								and: [ definition gearFamilyIdentifier = family
										and: [ definition gearSlotIdentifier = slot ] ] ].
				row := CIInventoryReadStore new
						grantItem: type id
						type: type id
						values: (runner
								generationValuesFor: type generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'families'
						using: [ 0 ].
				row equippedSlotIdentifier: slot.
				row ] ].
	activate := [ :family :slots :mode | 
		(CILoadoutFamilyEvaluator new
			evaluateRows: (loadout value: family value: slots)
			catalogue: catalog
			mode: mode) detect: [ :activation | activation family id = family ] ].
	#('Battery Pack' 'Caesar''s Guard')
		do: [ :name | 
			| type |
			type := catalog
					typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier.
			self assert: type gearFamily identicalTo: (catalog gearFamilyAt: empress) ].
	#(0 1 2 3)
		do: [ :count | 
			#(pve pvp)
				do: [ :mode | 
					| activation |
					activation := activate
							value: empress
							value: (#('Mask' 'Gloves' 'KneePads') first: count)
							value: mode.
					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: ((mode = #pve
								ifTrue: [ mode = #pvp ifTrue: [ #(0.10 0.13 0.08) ] ifFalse: [ #(0.10 0.13 0.08) ] ]
								ifFalse: [ mode = #pvp ifTrue: [ #(0.10 0.13 0.08) ] ifFalse: [ #(0.10 0.13 0.08) ] ])
								first: count) ] ].
	#(1 2 3)
		do: [ :count | 
			| activation state |
			activation := activate
					value: ongoingDirective
					value: (#('Mask' 'Chest' 'Backpack') first: count)
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: (2 to: count) asArray.
			state := CIOngoingDirectiveEncounterState forActivation: activation.
			self
				deny: (state
						recordShotOn: 'target'
						statusAffected: true
						at: 0) ].
	#(#('Mask' 'Gloves' 'KneePads' 'Chest') #('Mask' 'Gloves' 'KneePads' 'Backpack') #('Mask' 'Gloves' 'Chest' 'Backpack'))
		withIndexDo: [ :slots :index | 
			| activation state ammo bleed |
			activation := activate
					value: ongoingDirective
					value: slots
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: #(2 3 4).
			self
				assert: (activation modifiers collect: #magnitude) asArray
				equals: #(0.15 0.30).
			state := CIOngoingDirectiveEncounterState forActivation: activation.
			self
				deny: (state
						recordShotOn: 'unaffected'
						statusAffected: false
						at: 0).
			self
				assert: (state
						recordShotOn: 'fresh'
						statusAffected: true
						at: 0).
			self
				assert: (state
						recordShotOn: 'expiring'
						statusAffected: true
						at: 0).
			ammo := state hollowPointAmmoOnMarkedKillOf: 'fresh' at: 9.99.
			self
				assert: ammo
				equals: {#wearerMagazineFraction -> 1.
						#partyMagazineFraction -> 0.50.
						#wearerDamageMultiplier -> (#(1.60 1.40 1.60) at: index).
						#partyDamageMultiplier -> 1.40.
						#onHitStatus -> #bleed} asDictionary.
			self assertEmpty: (state hollowPointAmmoOnMarkedKillOf: 'fresh' at: 9.99).
			self assertEmpty: (state hollowPointAmmoOnMarkedKillOf: 'expiring' at: 10).
			bleed := state wearerBleedModifiers.
			self
				assert: (bleed at: #durationMultiplier)
				equals: (#(1 1.50 1.50) at: index).
			self assert: (bleed at: #damageMultiplier) equals: (#(1 2 2) at: index) ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testEnergizeAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'energize' ].
	specs := {{standard id.
				'energize'.
				60}.
			#('gear.backpack.named.Axel' 'perfectEnergize' 30)}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Backpack'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter cooldown effects |
			encounter := service
					pveGearTalentEncounterFor: spec second
					forVerifiedUser: spec second.
			cooldown := spec third.
			self assert: (encounter energizeUtilityBonusAt: 0) equals: 0.
			effects := encounter recordArmorKitUseAtGadgetTier: 5 at: 1.
			self assert: (effects at: #gadgetTierBonus) equals: 1.
			self assert: (effects at: #gadgetTierBonusSeconds) equals: 15.
			self assert: (encounter energizeUtilityBonusAt: 15.99) equals: 1.
			self assert: (encounter energizeUtilityBonusAt: 16) equals: 0.
			self
				assertEmpty: (encounter recordArmorKitUseAtGadgetTier: 6 at: cooldown + 0.99).
			effects := encounter recordArmorKitUseAtGadgetTier: 6 at: cooldown + 1.
			self assert: (effects at: #overcharge).
			self deny: (effects includesKey: #overchargeSeconds).
			self assert: (encounter energizeUtilityBonusAt: cooldown + 1) equals: 0.
			self
				assertEmpty: (encounter recordArmorKitUseAtGadgetTier: 5 at: cooldown * 2).
			self
				assert: (encounter recordArmorKitUseAtGadgetTier: #overcharge at: cooldown * 2 + 1)
						isNil.
			effects := encounter recordArmorKitUseAtGadgetTier: 5 at: cooldown * 2 + 1.
			self assert: (effects at: #gadgetTierBonus) equals: 1 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testEnergizeVariantsRespectCooldownAndPreserveUnknownOverchargeDuration [
	| catalog reference standard perfect tierBonus overcharge |
	catalog := CIGameItemTypes buildCatalog.
	reference := catalog talentReferenceAt: 'Gear Talents!D44'.
	standard := reference gadgetTalentRule.
	perfect := reference perfectGadgetTalentRule.
	self
		assert: (catalog namedGearReferenceAt: 'Axel') gadgetTalentRule
		identicalTo: perfect.
	self assert: standard cooldownSeconds equals: 60.
	self assert: perfect cooldownSeconds equals: 30.
	tierBonus := standard
			effectsOnArmorKitUseAtGadgetTier: 5
			secondsSinceLastActivation: nil.
	self assert: (tierBonus at: #gadgetTierBonus) equals: 1.
	self assert: (tierBonus at: #gadgetTierBonusSeconds) equals: 15.
	self
		assertEmpty: (standard effectsOnArmorKitUseAtGadgetTier: 5 secondsSinceLastActivation: 59.99).
	self
		assert: (standard effectsOnArmorKitUseAtGadgetTier: 5 secondsSinceLastActivation: 60)
		equals: tierBonus.
	self
		assertEmpty: (perfect effectsOnArmorKitUseAtGadgetTier: 6 secondsSinceLastActivation: 29.99).
	overcharge := perfect
			effectsOnArmorKitUseAtGadgetTier: 6
			secondsSinceLastActivation: 30.
	self assert: (overcharge at: #overcharge).
	self deny: (overcharge includesKey: #overchargeSeconds).
	self
		assert: (perfect
				effectsOnArmorKitUseAtGadgetTier: #overcharge
				secondsSinceLastActivation: 30) isNil
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testEntrenchAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'entrench' ].
	specs := {{standard id.
				'entrench'.
				#(2 0.30 0.20).
				#(3 0.40 0.20)}.
			#('gear.chest.named.Bober' 'perfectEntrench' #(2 0.30 0.30) #(5 0.40 0.40))}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Chest'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			#(pve pvp)
				do: [ :mode | 
					| encounter profile cooldown threshold repair hit |
					encounter := service
							gearTalentEncounterFor: spec second
							forVerifiedUser: spec second
							mode: mode.
					profile := mode = #pve ifTrue: [ spec third ] ifFalse: [ spec fourth ].
					cooldown := profile first.
					threshold := profile second.
					repair := profile third.
					hit := [ :headshot :armor :time | 
						encounter
							entrenchArmorRepairFractionOnWeaponHitHeadshot: headshot
							armorFraction: armor
							at: time ].
					self
						assert: (hit
								value: true
								value: 0.1
								value: 0)
						equals: 0.
					encounter coverState: #coverMove at: 0.
					self
						assert: (hit
								value: true
								value: 0.1
								value: 0)
						equals: 0.
					encounter coverState: #inCover at: 1.
					self
						assert: (hit
								value: false
								value: 0.1
								value: 1)
						equals: 0.
					self
						assert: (hit
								value: true
								value: threshold
								value: 1)
						equals: 0.
					self
						assert: (hit
								value: true
								value: threshold - 0.001
								value: 1)
						closeTo: repair.
					self
						assert: (hit
								value: true
								value: 0.1
								value: cooldown + 0.99)
						equals: 0.
					self
						assert: (hit
								value: true
								value: 0.1
								value: cooldown + 1)
						closeTo: repair.
					self
						assert: (hit
								value: true
								value: 0.1
								value: cooldown + 1)
						equals: 0 ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testEquipmentExpertiseContributesOnePercentOfItemBaseStatPerGrade [
	| attributes weapon armor |
	attributes := CIGameItemTypes buildCatalog attributeCatalogue.
	weapon := attributes ruleAt: 'expertise.weapon'.
	armor := attributes ruleAt: 'expertise.armor'.
	self assert: (weapon parameters at: #operation) equals: #additive.
	self assert: (weapon parameters at: #baseStat) equals: #baseWeaponDamage.
	self assert: (armor parameters at: #operation) equals: #additive.
	self assert: (armor parameters at: #baseStat) equals: #baseArmor.
	self assert: (weapon contributionAtGrade: 0) equals: 0.
	self assert: (weapon contributionAtGrade: 30) closeTo: 0.30.
	self assert: (weapon bonusAtGrade: 15 onBase: 100000) closeTo: 15000.
	self assert: (armor bonusAtGrade: 27 onBase: 157961) closeTo: 42649.47.
	self should: [ armor contributionAtGrade: -1 ] raise: Error.
	self should: [ weapon bonusAtGrade: 1 onBase: -1 ] raise: Error
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testEquippedCreepingDeathSpreadsWithCooldown [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'creepingDeath' ].
	specs := {{standard id.
				'creepingDeath'.
				8.
				15}.
			#('gear.backpack.named.TheCourier' 'perfectCreepingDeath' 10 10)}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			service replaceReadRows: {item} forOwner: id.
			self
				should: [ service pveGearTalentEncounterFor: id forVerifiedUser: id ]
				raise: Error.
			item equippedSlotIdentifier: 'Backpack'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter radius cooldown application distances targets |
			self assert: ((catalog talentAt: spec second) parametersForMode: #pvp) isNil.
			encounter := service
					pveGearTalentEncounterFor: spec second
					forVerifiedUser: spec second.
			radius := spec third.
			cooldown := spec fourth.
			application := CICombatStatusApplication
					status: #burn
					target: 'primary'
					durationSeconds: 5.
			distances := {'primary' -> 0.
					'edge' -> radius.
					'outside' -> (radius + 0.01)} asDictionary.
			targets := encounter
					spreadStatus: application
					targetsAtDistances: distances
					at: 0.
			self assert: (targets collect: #targetIdentifier) equals: #('edge').
			self assert: targets first statusIdentifier equals: #burn.
			self assert: targets first durationSeconds equals: 5.
			self
				assertEmpty: (encounter
						spreadStatus: application
						targetsAtDistances: distances
						at: cooldown - 0.01).
			application := CICombatStatusApplication status: #blind target: 'primary'.
			targets := encounter
					spreadStatus: application
					targetsAtDistances: distances
					at: cooldown.
			self assert: (targets collect: #targetIdentifier) equals: #('edge').
			self assert: targets first statusIdentifier equals: #blind.
			self assert: targets first durationSeconds isNil.
			self
				assertEmpty: (encounter
						spreadStatus: application
						targetsAtDistances: distances
						at: cooldown) ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testEventKneepadsGenerateDocumentedTalentsAttributesAndSockets [
	| catalog snow turmoil basic rolls store path snowItem turmoilItem restored |
	catalog := CIGameItemTypes buildCatalog.
	snow := catalog typeAt: 'gear.kneepads.named.SnowMachine'.
	turmoil := catalog typeAt: 'gear.kneepads.named.Turmoil'.
	basic := ((catalog attributeCatalogue definitionsIn: #gearMinor) collect: #id)
			asSet.
	{snow.
		turmoil}
		do: [ :type | 
			| layout talent |
			layout := type generationLayout.
			talent := (type magritteDescription children
					detect: [ :description | description label = 'Fixed talent' ]) read: type.
			self assert: talent identicalTo: (catalog talentAt: talent id).
			self assert: layout hasModSocketLayout.
			self assertEmpty: layout modSockets.
			self assertEmpty: (catalog modCatalogue socketsFor: type id) ].
	self assert: snow fixedTalent id equals: 'flurry'.
	self
		assert: snow fixedTalent parameters
		equals: {#trigger -> #statusEffectApplied.
				#effect -> #snowfall} asDictionary.
	self assert: turmoil fixedTalent id equals: 'bewildered'.
	self assert: (turmoil fixedTalent parameters at: #redirectFraction) equals: 0.5.
	self
		assert: (turmoil fixedTalent parameters at: #maximumDistanceMetres)
		equals: 30.
	self assert: (turmoil fixedTalent parameters at: #excludesArmorPlates).
	self
		assert: (snow generationLayout slots collect: #role)
		equals: #(core minor minor minor).
	self assert: snow generationLayout slots first fixedValue equals: 1.
	snow generationLayout slots allButFirst
		do: [ :slot | 
			self assert: slot eligibleAttributeIds asSet equals: basic.
			self assert: slot fixedValue isNil.
			self assert: slot minimum isNil ].
	self
		assert: (turmoil generationLayout slots collect: #fixedValue)
		equals: #(0.15 0.12 0.06).
	rolls := {'minor1'
				-> (CIGearAttributeRoll attribute: 'gear.minor.criticalHitChance' value: 0.05).
			'minor2'
				-> (CIGearAttributeRoll attribute: 'gear.minor.criticalHitDamage' value: 0.10).
			'minor3'
				-> (CIGearAttributeRoll attribute: 'gear.minor.statusEffects' value: 0.08)}
			asDictionary.
	path := (directory / 'event-kneepads.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	snowItem := store
			grantItem: 'snow'
			type: snow id
			values: rolls
			from: catalog
			forOwner: 'event-owner'.
	turmoilItem := store
			grantItem: 'turmoil'
			type: turmoil id
			values: Dictionary new
			from: catalog
			forOwner: 'event-owner'.
	self
		assert: (snowItem rolledAttributes collect: #value)
		equals: #(0.05 0.10 0.08).
	self
		assert: (turmoilItem rolledAttributes collect: #value)
		equals: #(0.12 0.06).
	restored := (CIInventorySnapshotStore at: path) allRowsForOwner: 'event-owner'.
	self
		assert: (restored collect: #talentIdentifier) asSet
		equals: #('flurry' 'bewildered') asSet.
	restored
		do: [ :item | 
			self assertEmpty: item modSlots.
			self
				assert: ((item magritteDescription children
						detect: [ :description | description label = 'Generation layout' ])
						read: item) hasModSocketLayout ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testExodusGlovesGeneratesAndReloads [
	| catalog type layout talent path store item |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'gear.gloves.exotic.ExodusGloves'.
	layout := type generationLayout.
	talent := (type magritteDescription children
			detect: [ :description | description label = 'Fixed talent' ]) read: type.
	self assert: talent identicalTo: (catalog talentAt: 'smokeScreen').
	self assert: (talent parameters at: #concealmentDurationSeconds) equals: 3.
	self assert: (talent parameters at: #cooldownSeconds) equals: 40.
	self assert: (layout slots collect: #role) equals: #(core minor minor).
	self assert: (layout slots collect: #minimum) equals: #(0.015 0.012 0.06).
	self assert: (layout slots collect: #maximum) equals: #(0.15 0.06 0.12).
	self assert: layout hasModSocketLayout.
	self assertEmpty: layout modSockets.
	path := (directory / 'exodusGloves.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	store
		grantItem: 'exodusGloves'
		type: type id
		values: {'core' -> 0.10.
				'minor1' -> 0.012.
				'minor2' -> 0.12} asDictionary
		from: catalog
		forOwner: 'exodusGloves-owner'.
	item := ((CIInventorySnapshotStore at: path)
			allRowsForOwner: 'exodusGloves-owner') first.
	self assert: item talentIdentifier equals: talent id.
	self assert: (item rolledAttributes collect: #value) equals: #(0.012 0.12).
	self assertEmpty: item modSlots
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testExoticGenerationSeparatesCoreOverridesMinorRollsAndFactoryMods [
	| catalog generator capacitor values item testSubject |
	catalog := CIGameItemTypes buildCatalog.
	generator := CIItemGenerator new.
	capacitor := catalog typeAt: 'weapon.launch.capacitor'.
	self
		assert: (capacitor classGenerationRule maximumFor: #standardMaximum)
		equals: 0.12.
	self
		assert: (capacitor classGenerationRule maximumFor: #prototypeMaximum) isNil.
	self
		assert: capacitor classGenerationRule evidence
		equals: 'Weapons Named + Exotics!F112'.
	self
		assert: capacitor minorAttributeRule evidence
		equals: 'Weapons Named + Exotics!G112'.
	self
		deny: (capacitor minorAttributeRule attributeIdentifiers
				includes: 'weapon.minor.damageToArmor').
	self
		assert: ((catalog typeAt: 'weapon.launch.chatterbox') minorAttributeRule
				attributeIdentifiers includes: 'weapon.minor.damageToArmor').
	values := {'weaponDamage' -> 0.10.
			'damageToArmor' -> 0.11.
			'minorAttributeIdentifier' -> 'weapon.minor.rateOfFire'.
			'minorAttributeValue' -> 0.05} asDictionary.
	item := generator
			generate: 'capacitor'
			type: capacitor id
			values: values
			from: catalog
			using: [ 0 ].
	self
		assert: (item comparisonStats collect: #statIdentifier)
		equals: #('weaponDamage' 'damageToArmor' 'weapon.minor.rateOfFire').
	self assert: (item comparisonStats collect: #value) equals: #(0.10 0.11 0.05).
	self assert: (item modSlots anySatisfy: #isLocked).
	values at: 'minorAttributeValue' put: 0.06.
	self
		should: [ generator
				generate: 'bad'
				type: capacitor id
				values: values
				from: catalog
				using: [ 0 ] ]
		raise: Error.
	values at: 'minorAttributeValue' put: 0.05.
	values at: 'minorAttributeIdentifier' put: 'weapon.minor.damageToArmor'.
	self
		should: [ generator
				generate: 'duplicate'
				type: capacitor id
				values: values
				from: catalog
				using: [ 0 ] ]
		raise: Error.
	values removeKey: 'minorAttributeIdentifier'.
	self
		should: [ generator
				generate: 'partial'
				type: capacitor id
				values: values
				from: catalog
				using: [ 0 ] ]
		raise: Error.
	testSubject := catalog typeAt: 'weapon.workbook.testSubject'.
	self
		assert: (testSubject classGenerationRule maximumFor: #standardMaximum)
		equals: 0.21
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testExoticMasksGenerateAndReload [
	| catalog path store cases |
	catalog := CIGameItemTypes buildCatalog.
	path := (directory / 'exotic-masks.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	cases := #(#('Vile' 'gear.mask.exotic.Vile' 'toxicDelivery' nil 'gear.minor.statusEffects' 0.05 0.10 'gear.minor.hazardProtection' 0.05 0.10) #('Catharsis' 'gear.mask.exotic.Catharsis' 'viciousCycle' 50000 'gear.exotic.catharsis.incomingRepair' 0.078 0.20 'gear.minor.armorRegeneration' 1689 4925) #('Coyote’s Mask' 'gear.mask.exotic.CoyotesMask' 'packInstincts' 0.10 'gear.minor.criticalHitChance' 0.012 0.06 'gear.minor.criticalHitDamage' 0.06 0.12) #('Catalyst' 'gear.mask.exotic.Catalyst' 'chemicalAgent' 0.10 'gear.minor.hazardProtection' 0.05 0.10 'gear.minor.statusEffects' 0.05 0.10) #('Tinkerer' 'gear.mask.exotic.Tinkerer' 'abridged' 0.10 'gear.minor.criticalHitChance' 0.012 0.06 'gear.minor.criticalHitDamage' 0.06 0.12)).
	self
		assert: ((catalog talentAt: 'packInstincts') parameters at: #midDistanceMetres)
		equals: #(15 25).
	self
		assert: ((catalog talentAt: 'packInstincts') parameters at: #midCriticalHitChance)
		equals: 0.10.
	self
		assert: ((catalog talentAt: 'chemicalAgent') parameters at: #maximumStacks)
		equals: 12.
	self
		assert: ((catalog talentAt: 'chemicalAgent') parameters at: #reactantBonusArmor)
		equals: 0.25.
	self
		assert: (catalog talentAt: 'abridged') parameters
		equals: {#sourceWeaponSlot -> #secondary.
				#recipientWeaponSlot -> #primary.
				#requiresMatchingWeaponType -> true.
				#excludedWeaponKinds -> #(exotic named).
				#excludesWeaponSwapTalents -> true} asDictionary.
	cases
		do: [ :spec | 
			| reference type layout talent values item |
			reference := catalog namedGearReferenceAt: spec first.
			self assert: reference kind equals: #exotic.
			self assert: reference itemDefinitionIdentifier equals: spec second.
			type := catalog typeAt: spec second.
			layout := type generationLayout.
			talent := (type magritteDescription children
					detect: [ :description | description label = 'Fixed talent' ]) read: type.
			self assert: talent identicalTo: (catalog talentAt: spec third).
			self assert: type gearFamilyIdentifier isNil.
			self assert: (layout slots collect: #role) equals: #(core minor minor).
			self
				assert: layout slots second eligibleAttributeIds asArray
				equals: {spec fifth}.
			self assert: layout slots second minimum equals: spec sixth.
			self assert: layout slots second maximum equals: (spec at: 7).
			self
				assert: layout slots third eligibleAttributeIds asArray
				equals: {spec at: 8}.
			self assert: layout slots third minimum equals: (spec at: 9).
			self assert: layout slots third maximum equals: (spec at: 10).
			self assert: (layout modSockets collect: #id) equals: #('gearMod1').
			values := {'minor1'
						-> (CIGearAttributeRoll attribute: spec fifth value: spec sixth).
					'minor2'
						-> (CIGearAttributeRoll attribute: (spec at: 8) value: (spec at: 10))}
					asDictionary.
			spec fourth ifNotNil: [ :armor | values at: 'core' put: armor ].
			item := store
					grantItem: type id
					type: type id
					values: values
					from: catalog
					forOwner: 'exotic-masks'.
			self assert: item talentIdentifier equals: spec third ].
	((CIInventorySnapshotStore at: path) allRowsForOwner: 'exotic-masks')
		do: [ :item | 
			| spec layout |
			spec := cases detect: [ :each | each second = item itemIdentifier ].
			layout := (item magritteDescription children
					detect: [ :description | description label = 'Generation layout' ])
					read: item.
			self assert: (layout modSockets collect: #id) equals: #('gearMod1').
			self
				assert: (item rolledAttributes collect: #value)
				equals: {spec sixth.
						spec at: 10}.
			self assert: item talentIdentifier equals: spec third ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testExpertiseProgressionRequiresProficiencyAndRespectsAccountCap [
	| catalog rule |
	catalog := CIGameItemTypes buildCatalog.
	rule := catalog attributeCatalogue ruleAt: 'expertise.progression'.
	self assert: rule maximumExpertiseLevel equals: 30.
	self assert: rule maximumProficiencyRank equals: 10.
	self
		assert: (rule
				canUpgradeFromGrade: 0
				expertiseLevel: 1
				proficiencyRank: 10).
	self
		deny: (rule
				canUpgradeFromGrade: 0
				expertiseLevel: 30
				proficiencyRank: 9).
	self
		deny: (rule
				canUpgradeFromGrade: 0
				expertiseLevel: 0
				proficiencyRank: 10).
	self
		deny: (rule
				canUpgradeFromGrade: 15
				expertiseLevel: 15
				proficiencyRank: 10).
	self
		assert: (rule
				canUpgradeFromGrade: 29
				expertiseLevel: 30
				proficiencyRank: 10).
	self
		deny: (rule
				canUpgradeFromGrade: 30
				expertiseLevel: 30
				proficiencyRank: 10).
	self
		should: [ rule
				canUpgradeFromGrade: 0
				expertiseLevel: 31
				proficiencyRank: 10 ]
		raise: Error.
	self
		should: [ rule
				canUpgradeFromGrade: 0
				expertiseLevel: 30
				proficiencyRank: 11 ]
		raise: Error.
	self
		should: [ rule
				canUpgradeFromGrade: -1
				expertiseLevel: 30
				proficiencyRank: 10 ]
		raise: Error
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testExplosiveDeliveryAfterReload [
	| catalog store runner standard specs decoy airburst |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	decoy := (catalog gadgetFamilyNamed: 'Decoy') variants first.
	airburst := (catalog gadgetFamilyNamed: 'Seeker') variantNamed: 'Airburst'.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'explosiveDelivery' ].
	specs := {{standard id.
				'explosiveDelivery'}.
			#('gear.chest.named.Combustor' 'perfectlyExplosiveDelivery')}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Chest'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			#(#(pve 1.5 5 5 0.25 1.0) #(pvp 2.5 8 3 0.20 0.80))
				do: [ :profile | 
					| encounter delay interval pulses pulse |
					encounter := service
							gearTalentEncounterFor: spec second
							forVerifiedUser: spec second
							mode: profile first.
					delay := profile second.
					interval := profile third.
					self
						deny: (encounter
								recordExplosiveDeliveryLanding: 'airburst'
								variant: airburst
								thrown: true
								at: 0).
					self
						deny: (encounter
								recordExplosiveDeliveryLanding: 'placed'
								variant: decoy
								thrown: false
								at: 0).
					self
						assert: (encounter
								recordExplosiveDeliveryLanding: 'decoy'
								variant: decoy
								thrown: true
								at: 0).
					self
						deny: (encounter
								recordExplosiveDeliveryLanding: 'decoy'
								variant: decoy
								thrown: true
								at: 1).
					self
						assertEmpty: (encounter explosiveDeliveryPulsesFor: 'decoy' through: delay - 0.01).
					pulses := encounter explosiveDeliveryPulsesFor: 'decoy' through: delay.
					self assert: pulses size equals: 1.
					pulse := pulses first.
					self
						assert: (pulse deploymentIdentifierDescription read: pulse)
						equals: 'decoy'.
					self assert: pulse scheduledAt equals: delay.
					self assert: pulse radiusMetres equals: profile fourth.
					self assert: pulse minimumDamageFraction equals: profile fifth.
					self assert: pulse maximumDamageFraction equals: profile sixth.
					self
						assertEmpty: (encounter explosiveDeliveryPulsesFor: 'decoy' through: delay).
					pulses := encounter
							explosiveDeliveryPulsesFor: 'decoy'
							through: delay + (2 * interval).
					self
						assert: (pulses collect: #scheduledAt)
						equals: {delay + interval.
								delay + (2 * interval)}.
					encounter recordGadgetDeploymentEnded: 'decoy' at: delay + (2 * interval).
					self
						assertEmpty: (encounter explosiveDeliveryPulsesFor: 'decoy' through: delay + (3 * interval)) ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testEyelessCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.assaultRifle.AUGA3CQC' 'eyeless' 4 1.30) #('weapon.marksmanRifle.named.TheDarkness' 'weapon.marksmanRifle.named.TheDarkness.talent' 3 1.35)).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: 'RangedWeapon'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: id
						targetBlinded: false
						at: 0)
				equals: 1.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: 'other'
						targetBlinded: true
						at: 1)
				equals: 1.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: id
						targetBlinded: true
						at: 2)
				closeTo: spec fourth.
			spec third - 1 timesRepeat: [ encounter recordEnemyKillFrom: id at: 3 ].
			encounter recordEnemyKillFrom: 'other' at: 4.
			self assert: (encounter consumeStatusOnEnemyHitFrom: id at: 4) isNil.
			encounter recordEnemyKillFrom: id at: 5.
			self assert: (encounter consumeStatusOnEnemyHitFrom: 'other' at: 6) isNil.
			self assert: (encounter consumeStatusOnEnemyHitFrom: id at: 6) equals: #blind.
			self assert: (encounter consumeStatusOnEnemyHitFrom: id at: 7) isNil.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: id
						targetBlinded: false
						at: 8)
				equals: 1 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testFeedbackLoopTargetsOtherGadgetAndAppliesSlotBonusesIndependently [
	| catalog rule normal upgraded |
	catalog := CIGameItemTypes buildCatalog.
	rule := (catalog gearFamilyReferenceAt: 'Hard Wired') gadgetTalentRule.
	self assert: rule evidence equals: 'Gearsets!E23:G23'.
	self assert: (rule cooldownSecondsWithShortCircuit: false) equals: 10.
	self assert: (rule cooldownSecondsWithShortCircuit: true) equals: 5.
	self
		assertEmpty: (rule
				effectsOnGadgetEvent: #use
				equippedPieces: 3
				secondsSinceLastActivation: nil
				positiveReinforcement: false
				shortCircuit: false).
	self
		assertEmpty: (rule
				effectsOnGadgetEvent: #hit
				equippedPieces: 4
				secondsSinceLastActivation: nil
				positiveReinforcement: false
				shortCircuit: false).
	normal := rule
			effectsOnGadgetEvent: #use
			equippedPieces: 4
			secondsSinceLastActivation: nil
			positiveReinforcement: false
			shortCircuit: false.
	self assert: (normal at: #otherGadgetCooldownReductionSeconds) equals: 30.
	self assert: (normal at: #totalGadgetDamageBonus) equals: 0.10.
	self assert: (normal at: #totalGadgetRepairBonus) equals: 0.10.
	self assert: (normal at: #buffDurationSeconds) equals: 20.
	self
		assertEmpty: (rule
				effectsOnGadgetEvent: #cancel
				equippedPieces: 4
				secondsSinceLastActivation: 5
				positiveReinforcement: true
				shortCircuit: false).
	self
		assert: (rule
				effectsOnGadgetEvent: #cancel
				equippedPieces: 4
				secondsSinceLastActivation: 5
				positiveReinforcement: false
				shortCircuit: true)
		equals: normal.
	upgraded := rule
			effectsOnGadgetEvent: #cancel
			equippedPieces: 4
			secondsSinceLastActivation: 10
			positiveReinforcement: true
			shortCircuit: false.
	self assert: (upgraded at: #totalGadgetDamageBonus) equals: 0.25.
	self assert: (upgraded at: #totalGadgetRepairBonus) equals: 0.25.
	self assert: (upgraded at: #otherGadgetCooldownReductionSeconds) equals: 30.
	self assert: (upgraded at: #buffDurationSeconds) equals: 20
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testFenrisAndCavalierThresholdsAndUpgrades [
	| catalog runner loadout activate fenris cavalier |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	fenris := CIWorkbookFamilyData brandIdentifierFor: 'Fenris Group AB'.
	cavalier := 'cavalier'.
	loadout := [ :family :slots | 
		slots
			collect: [ :slot | 
				| type row |
				type := catalog activeDefinitions
						detect: [ :definition | 
							(definition isKindOf: CIWorkbookFamilyGearType)
								and: [ definition gearFamilyIdentifier = family
										and: [ definition gearSlotIdentifier = slot ] ] ].
				row := CIInventoryReadStore new
						grantItem: type id
						type: type id
						values: (runner
								generationValuesFor: type generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'families'
						using: [ 0 ].
				row equippedSlotIdentifier: slot.
				row ] ].
	activate := [ :family :slots :mode | 
		(CILoadoutFamilyEvaluator new
			evaluateRows: (loadout value: family value: slots)
			catalogue: catalog
			mode: mode) detect: [ :activation | activation family id = family ] ].
	#(pve pvp)
		do: [ :mode | 
			(0 to: 3)
				do: [ :count | 
					| activation expected |
					activation := activate
							value: fenris
							value: (#('Mask' 'Gloves' 'KneePads') first: count)
							value: mode.
					expected := mode = #pve
							ifTrue: [ #(0.12 0.32 0.50) ]
							ifFalse: [ #(0.12 0.20 0.50) ].
					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: (expected first: count) ] ].
	self
		assert: (catalog
				typeAt: (catalog namedGearReferenceAt: 'Ferocious Calm') itemDefinitionIdentifier)
				gearFamily
		identicalTo: (catalog gearFamilyAt: fenris).
	(1 to: 3)
		do: [ :count | 
			| activation |
			activation := activate
					value: cavalier
					value: (#('Mask' 'Chest' 'Backpack') first: count)
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: (2 to: count) asArray.
			self
				assertEmpty: (activation cavalierChargedEffectsAtProtectionPoints: 70 hazardProtection: 0.30) ].
	#(#('Mask' 'Gloves' 'KneePads' 'Chest') #('Mask' 'Gloves' 'KneePads' 'Backpack') #('Mask' 'Gloves' 'Chest' 'Backpack'))
		withIndexDo: [ :slots :index | 
			| activation cap seconds effects |
			activation := activate
					value: cavalier
					value: slots
					value: #pve.
			cap := #(70 50 70) at: index.
			seconds := #(14 5 7) at: index.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: #(2 3 4).
			self
				assert: (activation modifiers collect: #magnitude) asArray
				equals: #(0.30 0.40).
			self
				assert: (activation cavalierProtectionPointsFrom: 0 afterCombatSecondsOutOfCover: 1)
				equals: (#(5 10 10) at: index).
			self
				assert: (activation cavalierProtectionPointsFrom: 20 afterCombatSecondsOutOfCover: 0)
				equals: 20.
			self
				assertEmpty: (activation
						cavalierChargedEffectsAtProtectionPoints: (activation
								cavalierProtectionPointsFrom: 0
								afterCombatSecondsOutOfCover: seconds - 1)
						hazardProtection: 0.30).
			self
				assert: (activation
						cavalierProtectionPointsFrom: 0
						afterCombatSecondsOutOfCover: seconds)
				equals: cap.
			self
				assert: (activation cavalierProtectionPointsFrom: cap afterCombatSecondsOutOfCover: 1)
				equals: cap.
			effects := activation
					cavalierChargedEffectsAtProtectionPoints: cap
					hazardProtection: 0.30.
			self assert: (effects at: #durationSeconds) equals: 10.
			self assert: (effects at: #movementSpeedDebuffImmunity).
			self assert: (effects at: #sharedWithAllies).
			self assert: (effects at: #sharedHazardProtection) equals: 0.30.
			self assert: (effects at: #sharedGadgetDamageReduction) equals: cap / 100.0 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testFinisherCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.pistol.M1911' 'finisher' 0.30 0.30) #('weapon.pistol.named.Orbit' 'weapon.pistol.named.Orbit.talent' 0.35 0.40)).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: (catalog typeAt: id) slotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id check |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			check := [ :seconds :chance :damage | 
				| bonuses |
				bonuses := encounter finisherBonusesAt: seconds.
				self assert: (bonuses at: #criticalHitChance) closeTo: chance.
				self assert: (bonuses at: #criticalHitDamage) closeTo: damage ].
			encounter recordEnemyKillFrom: 'other' at: 0.
			encounter
				recordWeaponSwapFrom: id
				to: 'other'
				at: 1.
			check
				value: 1
				value: 0
				value: 0.
			encounter recordEnemyKillFrom: id at: 2.
			encounter
				recordWeaponSwapFrom: 'other'
				to: id
				at: 3.
			check
				value: 3
				value: 0
				value: 0.
			encounter
				recordWeaponSwapFrom: id
				to: 'other'
				at: 12.
			check
				value: 12
				value: 0
				value: 0.
			encounter recordEnemyKillFrom: id at: 13.
			encounter
				recordWeaponSwapFrom: id
				to: id
				at: 14.
			check
				value: 14
				value: 0
				value: 0.
			encounter
				recordWeaponSwapFrom: id
				to: 'other'
				at: 22.99.
			check
				value: 22.99
				value: spec third
				value: spec fourth.
			check
				value: 37.98
				value: spec third
				value: spec fourth.
			check
				value: 37.99
				value: 0
				value: 0.
			encounter
				recordWeaponSwapFrom: id
				to: 'other'
				at: 38.
			check
				value: 38
				value: 0
				value: 0 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testFirstBloodCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.marksmanRifle.ClassicM44Carbine' 'firstBlood' 1) #('weapon.marksmanRifle.named.Pinprick' 'weapon.marksmanRifle.named.Pinprick.talent' 2)).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: (catalog typeAt: id) slotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			self
				deny: (encounter
						consumeFirstBloodShotFrom: id
						scoped: true
						magnification: 8
						at: 0).
			encounter recordFirstBloodOutOfCombatFrom: 'other' at: 1.
			self
				deny: (encounter
						consumeFirstBloodShotFrom: id
						scoped: true
						magnification: 8
						at: 1).
			encounter recordFirstBloodOutOfCombatFrom: id at: 2.
			self
				deny: (encounter
						consumeFirstBloodShotFrom: 'other'
						scoped: true
						magnification: 8
						at: 2).
			spec third
				timesRepeat: [ self
						assert: (encounter
								consumeFirstBloodShotFrom: id
								scoped: true
								magnification: 8
								at: 3) ].
			self
				deny: (encounter
						consumeFirstBloodShotFrom: id
						scoped: true
						magnification: 8
						at: 4).
			encounter
				recordFirstBloodReloadFrom: id
				capacity: 8
				roundsBefore: 1
				roundsAfter: 8
				at: 5.
			self
				deny: (encounter
						consumeFirstBloodShotFrom: id
						scoped: true
						magnification: 8
						at: 5).
			encounter
				recordFirstBloodReloadFrom: id
				capacity: 8
				roundsBefore: 0
				roundsAfter: 7
				at: 6.
			self
				deny: (encounter
						consumeFirstBloodShotFrom: id
						scoped: true
						magnification: 8
						at: 6).
			encounter
				recordFirstBloodReloadFrom: id
				capacity: 8
				roundsBefore: 0
				roundsAfter: 8
				at: 7.
			self
				deny: (encounter
						consumeFirstBloodShotFrom: id
						scoped: false
						magnification: 12
						at: 7).
			spec third - 1
				timesRepeat: [ self
						assert: (encounter
								consumeFirstBloodShotFrom: id
								scoped: true
								magnification: 12
								at: 7) ].
			self
				deny: (encounter
						consumeFirstBloodShotFrom: id
						scoped: true
						magnification: 12
						at: 7).
			encounter
				recordFirstBloodReloadFrom: id
				capacity: 8
				roundsBefore: 0
				roundsAfter: 8
				at: 8.
			self
				deny: (encounter
						consumeFirstBloodShotFrom: id
						scoped: true
						magnification: 7.99
						at: 8).
			spec third - 1
				timesRepeat: [ self
						assert: (encounter
								consumeFirstBloodShotFrom: id
								scoped: true
								magnification: 8
								at: 8) ].
			self
				deny: (encounter
						consumeFirstBloodShotFrom: id
						scoped: true
						magnification: 8
						at: 8) ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testFirstSightUsesDocumentedEmptyReloadTime [
	| catalog weapon reload item |
	catalog := CIGameItemTypes buildCatalog.
	weapon := catalog typeAt: 'weapon.workbook.firstSight'.
	reload := weapon fixedAttributes
			detect: [ :attribute | attribute statIdentifier = 'emptyReloadSeconds' ].
	self assert: reload magnitude equals: 2.8.
	self assert: reload unit equals: #seconds.
	self assert: reload role equals: #intrinsic.
	self assert: reload evidence equals: 'Weapons!G8'.
	self
		assert: (weapon namedReference fieldAt: #talentOrAttribute)
		equals: '+30% HSD, +50% reload speed debuff'.
	item := CIItemGenerator new
			generate: 'firstSight'
			type: weapon id
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			using: [ 0 ].
	self
		assert: (item comparisonStats collect: #statIdentifier)
		equals: #('weaponDamage' 'innateHeadshotDamage' 'emptyReloadSeconds').
	self assert: (item comparisonStats collect: #value) equals: #(0.10 0.85 2.8)
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testFixedNamedWeaponAttributesGenerateWithoutAReplacementRoll [
	| catalog generator cases weapon roll fixed item comparison |
	catalog := CIGameItemTypes buildCatalog.
	generator := CIItemGenerator new.
	cases := #(#('firstSight' 'innateHeadshotDamage' 0.85 'Weapons!O8') #('firstSight' 'emptyReloadSeconds' 2.8 'Weapons!G8') #('backupBoomstick' 'weaponDamage' 0.17 'Weapons Named + Exotics!E59') #('theMop' 'armorOnKill' 0.10 'Weapons Named + Exotics!E64') #('theWhiteDeath' 'headshotDamage' 1.37 'Weapons Named + Exotics!E76') #('ohCarol' 'headshotDamage' 1.37 'Weapons Named + Exotics!E77') #('tdiKardCustom' 'skillTier' 1 'Weapons Named + Exotics!E97')).
	cases
		do: [ :row | 
			weapon := catalog typeAt: 'weapon.workbook.' , row first.
			fixed := weapon fixedAttributes
					detect: [ :attribute | attribute statIdentifier = row second ].
			self assert: fixed evidence equals: row fourth.
			roll := row second = 'weaponDamage'
					ifTrue: [ Dictionary new ]
					ifFalse: [ {'weaponDamage' -> 0.1} asDictionary ].
			item := generator
					generate: 'named'
					type: weapon id
					values: roll
					from: catalog
					using: [ 0 ].
			comparison := item comparisonStats
					detect: [ :stat | stat statIdentifier = row second ].
			self assert: comparison value equals: row third.
			self
				assert: item talentIdentifier
				equals: (row first = 'theWhiteDeath' ifTrue: [ 'ranger' ]).
			roll at: row second put: 0.05.
			self
				should: [ generator
						generate: 'overwrite'
						type: weapon id
						values: roll
						from: catalog
						using: [ 0 ] ]
				raise: Error ].
	self assertEmpty: (weapon fixedAttributesWhileWeaponInUse: false).
	self
		assert: (weapon fixedAttributesWhileWeaponInUse: true) first magnitude
		equals: 1
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testFixedTalentGearGeneratesAndReloads [
	| catalog basic path store values cases |
	catalog := CIGameItemTypes buildCatalog.
	self
		assert: (catalog attributeCatalogue definitionAt: 'gear.core.skillTier') label
		equals: 'Utility'.
	basic := ((catalog attributeCatalogue definitionsIn: #gearMinor) collect: #id)
			asSet.
	path := (directory / 'fixed-talent-backpacks.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	values := {'minor1'
				-> (CIGearAttributeRoll attribute: 'gear.minor.criticalHitChance' value: 0.05).
			'minor2'
				-> (CIGearAttributeRoll attribute: 'gear.minor.criticalHitDamage' value: 0.10)}
			asDictionary.
	cases := #(#('gear.backpack.named.LiquidEngineer' 'perfectBloodsucker' bonusArmorPerStack 0.12 10) #('gear.backpack.named.Backbone' 'perfectlyUnstoppableForce' totalWeaponDamagePerStack 0.07 15) #('gear.backpack.named.AnarchistsCookbook' 'perfectlyWicked' totalWeaponDamage 0.18 27) #('gear.backpack.named.StrategicAlignment' 'perfectShockAndAwe' totalGadgetDamage 0.20 27) #('gear.backpack.named.Lavoisier' 'perfectGalvanize' bonusArmorFractionOfWearerArmor 0.50 10) #('gear.backpack.named.Matador' 'perfectAdrenalineRush' bonusArmorPerStack 0.23 5) #('gear.backpack.named.TheGift' 'perfectVigilance' totalWeaponDamage 0.25 nil) #('gear.backpack.named.Vigil' 'perfectVersatile' closeAmplification 0.45 10) #('gear.backpack.named.DevilsDue' 'perfectClutch' missingArmorRepairFraction 0.025 nil) #('gear.backpack.named.BatteryPack' 'perfectlyCalculated' cooldownReductionFraction 0.15 nil) #('gear.backpack.named.TheSetup' 'perfectlyOpportunistic' damageTakenAmplification 0.15 5) #('gear.backpack.named.Axel' 'perfectEnergize' gadgetTierIncrease 1 15) #('gear.backpack.named.Capn' 'perfectLeadership' bonusArmorFractionOfWearerArmor 0.20 10) #('gear.backpack.named.MommaBadger' 'perfectSafeguard' totalGadgetRepairIncrease 1.60 nil) #('gear.backpack.named.FestiveDelivery' 'fireworksShow' pvpDamageFraction 0.15 nil) #('gear.chest.named.Henri' 'perfectCompanion' totalWeaponDamage 0.20 nil) #('gear.chest.named.HunterKiller' 'perfectIntimidate' weaponDamageAmplificationPerStack 0.04 nil) #('gear.chest.named.EverydayCarrier' 'perfectlyEfficient' kitRetentionChance 0.75 nil) #('gear.chest.named.Chainkiller' 'perfectHeadhunter' highHeadshotWeaponDamageCapMultiplier 12.50 nil) #('gear.chest.named.Pointman' 'perfectVanguard' shieldInvulnerabilitySeconds 5 nil) #('gear.chest.named.VedmedytsyaVest' 'perfectBraced' weaponHandlingIncrease 0.50 nil) #('gear.chest.named.TheSacrifice' 'perfectGlassCannon' allDamageTakenAmplification 0.60 nil) #('gear.chest.named.DoorKickersKnock' 'perfectSpark' totalWeaponDamage 0.18 20) #('gear.chest.named.CaesarsGuard' 'perfectlySkilled' gadgetCooldownResetChance 0.30 nil) #('gear.chest.named.Closer' 'perfectSpotter' totalGadgetDamageAmplification 0.20 nil) #('gear.chest.named.Cherished' 'perfectTrauma' chestHitCooldownSeconds 20 nil) #('gear.chest.named.Carpenter' 'perfectlyMadBomber' grenadeRadiusIncrease 0.75 nil) #('gear.chest.named.Bober' 'perfectEntrench' armorRepairFraction 0.30 nil) #('gear.chest.named.PristineExample' 'perfectFocus' totalWeaponDamagePerSecond 0.06 nil) #('gear.chest.named.Sleight' 'perfectProtectedReload' selfBonusArmorFraction 0.40 nil) #('gear.chest.named.Combustor' 'perfectlyExplosiveDelivery' initialDelaySeconds 1.5 nil) #('gear.chest.named.Impetus' 'perfectKineticMomentum' maximumStacksPerGadget 18 nil) #('gear.chest.named.Robin' 'perfectGunslinger' totalWeaponDamage 0.28 5) #('gear.chest.named.Benefactor' 'perfectEmpathicResolve' allyDamageBonusRange #(0.03 0.20) 10)).
	self
		assert: (((catalog talentAt: 'perfectGunslinger') parametersForMode: #pvp)
				at: #totalWeaponDamage)
		equals: 0.20.
	self
		assert: (((catalog talentAt: 'perfectEmpathicResolve') parametersForMode: #pvp)
				at: #durationSeconds)
		equals: 7.
	cases
		do: [ :spec | 
			| type talent layout item core grantValues |
			type := catalog typeAt: spec first.
			talent := (type magritteDescription children
					detect: [ :description | description label = 'Fixed talent' ]) read: type.
			self assert: talent identicalTo: (catalog talentAt: spec second).
			self assert: (talent parameters at: spec third) equals: spec fourth.
			self
				assert: (talent parameters at: #durationSeconds ifAbsent: [ nil ])
				equals: spec fifth.
			layout := type generationLayout.
			self assert: (layout slots collect: #role) equals: #(core minor minor).
			core := layout slots first.
			grantValues := values copy.
			(#('gear.backpack.named.StrategicAlignment' 'gear.backpack.named.Lavoisier' 'gear.backpack.named.BatteryPack' 'gear.backpack.named.Axel' 'gear.backpack.named.MommaBadger' 'gear.chest.named.Henri' 'gear.chest.named.CaesarsGuard' 'gear.chest.named.Impetus' 'gear.chest.named.Benefactor')
				includes: type id)
				ifTrue: [ self assert: core fixedValue equals: 1 ]
				ifFalse: [ (#('gear.backpack.named.Matador' 'gear.backpack.named.TheGift' 'gear.backpack.named.Vigil' 'gear.backpack.named.DevilsDue' 'gear.backpack.named.Capn' 'gear.backpack.named.FestiveDelivery' 'gear.chest.named.Chainkiller' 'gear.chest.named.VedmedytsyaVest' 'gear.chest.named.TheSacrifice' 'gear.chest.named.DoorKickersKnock' 'gear.chest.named.Bober' 'gear.chest.named.PristineExample' 'gear.chest.named.Sleight' 'gear.chest.named.Robin')
						includes: type id)
						ifTrue: [ self assert: core minimum equals: 0.015.
							self assert: core maximum equals: 0.15.
							grantValues at: 'core' put: 0.10 ]
						ifFalse: [ self assert: core minimum equals: 16594.
							self assert: core maximum equals: 170000.
							grantValues at: 'core' put: 50000 ] ].
			layout slots allButFirst
				do: [ :slot | 
					self assert: slot eligibleAttributeIds asSet equals: basic.
					self assert: slot minimum isNil ].
			self assert: (layout modSockets collect: #id) equals: #('gearMod1').
			item := store
					grantItem: type id
					type: type id
					values: grantValues
					from: catalog
					forOwner: 'backpacks-owner'.
			self assert: item talentIdentifier equals: spec second ].
	((CIInventorySnapshotStore at: path) allRowsForOwner: 'backpacks-owner')
		do: [ :item | 
			| layout |
			layout := (item magritteDescription children
					detect: [ :description | description label = 'Generation layout' ])
					read: item.
			self assert: (layout modSockets collect: #id) equals: #('gearMod1').
			self assert: item modSlots size equals: 1.
			self assert: (item rolledAttributes collect: #value) equals: #(0.05 0.10).
			self
				assert: item talentIdentifier
				equals: (cases detect: [ :spec | spec first = item itemIdentifier ]) second ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testFocusAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'focus' ].
	specs := {{standard id.
				'focus'.
				0.05.
				0.07.
				0.50}.
			#('gear.chest.named.PristineExample' 'perfectFocus' 0.06 0.10 0.60)}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Chest'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			#(pve pvp)
				do: [ :mode | 
					| encounter rate cap |
					encounter := service
							gearTalentEncounterFor: spec second
							forVerifiedUser: spec second
							mode: mode.
					rate := mode = #pve ifTrue: [ spec third ] ifFalse: [ spec fourth ].
					cap := spec fifth.
					self
						deny: (encounter
								recordFocusAiming: false
								scopedAtMagnification: 8
								at: 0).
					self
						deny: (encounter
								recordFocusAiming: true
								scopedAtMagnification: 7.99
								at: 1).
					self assert: (encounter totalWeaponDamageBonusAt: 2) equals: 0.
					self
						assert: (encounter
								recordFocusAiming: true
								scopedAtMagnification: 8
								at: 2).
					self assert: (encounter totalWeaponDamageBonusAt: 2.99) equals: 0.
					self assert: (encounter totalWeaponDamageBonusAt: 3) closeTo: rate.
					self
						assert: (encounter
								recordFocusAiming: true
								scopedAtMagnification: 8
								at: 3.5).
					self assert: (encounter totalWeaponDamageBonusAt: 4) closeTo: 2 * rate.
					self assert: (encounter totalWeaponDamageBonusAt: 20) closeTo: cap.
					self
						deny: (encounter
								recordFocusAiming: false
								scopedAtMagnification: 8
								at: 20).
					self assert: (encounter totalWeaponDamageBonusAt: 20) equals: 0.
					self
						assert: (encounter
								recordFocusAiming: true
								scopedAtMagnification: 12
								at: 21).
					self assert: (encounter totalWeaponDamageBonusAt: 22) closeTo: rate.
					self
						deny: (encounter
								recordFocusAiming: true
								scopedAtMagnification: nil
								at: 22).
					self assert: (encounter totalWeaponDamageBonusAt: 22) equals: 0 ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testFullSpecializationSelectionsFitQualificationReplyBudget [
	| owner catalog shared picks profile reply |
	self startInventory.
	owner := 'specialization-profile-budget-owner'.
	catalog := CIGameItemTypes buildCatalog.
	shared := (catalog specializationNamed: 'Universal') perks.
	(catalog specializations reject: [ :each | each name = 'Universal' ])
		do: [ :definition | 
			picks := (definition perks , shared collect: #id)
					reject: [ :id | id = 'technician.enhanceddiagnostics' ].
			service
				selectSpecialization: definition name
				perks: picks
				forVerifiedUser: owner.
			profile := service specializationProfileForVerifiedUser: owner.
			self assert: (profile at: 'selectedPerks') size equals: picks size.
			reply := CIInventoryProfileGraph encodeReply: profile.
			self assert: reply notNil.
			self assert: reply size <= 4080 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testFullStopCombatEventsAfterReload [
	| catalog type store id item encounter hit bonuses armor |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'weapon.marksmanRifle.exotic.DreadEdict'.
	store := CIInventoryReadStore new.
	id := 'generated-dread-edict'.
	self startInventory.
	item := store
			grantItem: id
			type: type id
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			forOwner: id
			using: [ 0.5 ].
	self assert: item talentIdentifier equals: type id , '.talent'.
	service replaceReadRows: {item} forOwner: id.
	service
		equipWeapon: id
		inSlot: type slotIdentifier
		forVerifiedUser: id.
	service stop.
	service := nil.
	self startInventory.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: encounter evidence equals: 'Weapons Named + Exotics!E165'.
	hit := [ :headshot :time | 
		encounter
			recordFullStopHitFrom: id
			headshot: headshot
			at: time ].
	self
		deny: (encounter
				recordFullStopHitFrom: 'other'
				headshot: true
				at: 0).
	self assert: (encounter reloadFullStopFrom: id at: 0) isNil.
	self assert: (hit value: false value: 1).
	self assert: encounter fullStopStacks equals: 1.
	self assert: (hit value: true value: 2).
	self assert: encounter fullStopStacks equals: 3.
	bonuses := encounter fullStopDamageBonusesFrom: id.
	self assert: (bonuses at: #weaponDamage) equals: 3 / 50.
	self assert: (bonuses at: #headshotDamage) equals: 3 / 20.
	self
		assert: (encounter
				fullStopRefillFrom: id
				headshotKill: false
				remaining: 3
				at: 2)
		equals: 0.
	self
		assert: (encounter
				fullStopRefillFrom: 'other'
				headshotKill: true
				remaining: 3
				at: 2)
		equals: 0.
	self
		assert: (encounter
				fullStopRefillFrom: id
				headshotKill: true
				remaining: 3
				at: 2)
		equals: 7.
	self
		assert: (encounter
				fullStopRefillFrom: id
				headshotKill: true
				remaining: 10
				at: 2)
		equals: 0.
	self assert: encounter fullStopStacks equals: 3.
	self assert: (encounter reloadFullStopFrom: 'other' at: 2) isNil.
	armor := encounter reloadFullStopFrom: id at: 3.
	self assert: (armor maximumArmorFractionDescription read: armor) equals: 3 / 20.
	self assert: armor durationSeconds equals: 10.
	self assert: encounter fullStopStacks equals: 0.
	self
		assert: ((encounter fullStopDamageBonusesFrom: id) at: #headshotDamage)
		equals: 0.
	11 timesRepeat: [ hit value: true value: 4 ].
	self assert: (encounter fullStopStacksDescription read: encounter) equals: 20.
	bonuses := encounter fullStopDamageBonusesFrom: id.
	self assert: (bonuses at: #weaponDamage) equals: 2 / 5.
	self assert: (bonuses at: #headshotDamage) equals: 1.
	armor := encounter reloadFullStopFrom: id at: 5.
	self assert: armor maximumArmorFraction equals: 1.
	self assert: armor durationSeconds equals: 10.
	self assert: (encounter reloadFullStopFrom: id at: 6) isNil.
	hit value: true value: 7.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: encounter fullStopStacks equals: 0
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testFuturePerfectCombatEventsForBothVariants [
	| catalog store specs gadget gear |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.marksmanRifle.ClassicM44Carbine' 'futurePerfect' 3 15) #('weapon.assaultRifle.named.MechanicalAnimal' 'weapon.assaultRifle.named.MechanicalAnimal.talent' 4 19) #('weapon.marksmanRifle.named.Scalpel' 'weapon.marksmanRifle.named.Scalpel.talent' 3 19)).
	gadget := (catalog typeAt: 'gadget.workbook.pulse.scanner')
			inventoryItem: 'scanner'
			values: Dictionary new.
	gadget equippedSlotIdentifier: 'GadgetLeft'.
	gear := self
			gearRowsForFamily: 'morrowWorks'
			slots: #('Mask' 'Chest' 'Backpack' 'Gloves' 'KneePads')
			catalogue: self catalogWithPrototypeGearFixtures.
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: 'RangedWeapon'.
			service
				replaceReadRows: {item.
						gadget}
				forOwner: id.
			service
				replaceReadRows: {item.
						gadget} , gear
				forOwner: 'tier-five-' , id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id |
			id := spec first.
			encounter := service
					gadgetEncounterFor: 'scanner'
					weapon: id
					forVerifiedUser: id.
			self deny: (encounter recordWeaponKillFrom: 'other' at: 0).
			spec third
				timesRepeat: [ self assert: (encounter recordWeaponKillFrom: id at: 1) ].
			self deny: (encounter recordWeaponKillFrom: id at: 1).
			self
				assert: (encounter effectiveTierAt: spec fourth + 0.99)
				equals: spec third.
			self assert: (encounter effectiveTierAt: spec fourth + 1) equals: 0.
			encounter := service
					gadgetEncounterFor: 'scanner'
					weapon: id
					forVerifiedUser: 'tier-five-' , id.
			self assert: (encounter effectiveTierAt: 0) equals: 5.
			self assert: (encounter recordWeaponKillFrom: id at: 0).
			self assert: (encounter effectiveTierAt: 0) equals: 6.
			self assert: (encounter recordWeaponKillFrom: id at: 1).
			self assert: (encounter effectiveTierAt: 15.99) equals: #overcharge.
			self deny: (encounter effectiveTierAt: 16) = #overcharge.
			self assert: (encounter recordWeaponKillFrom: id at: 90).
			self deny: (encounter recordWeaponKillFrom: id at: 90.99).
			self assert: (encounter recordWeaponKillFrom: id at: 91).
			self assert: (encounter effectiveTierAt: 91) equals: #overcharge ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testFuturePerfectionUsesItsOwnStackCapAndDuration [
	| catalog scanner encounter |
	catalog := CIGameItemTypes buildCatalog.
	scanner := (catalog gadgetFamilyNamed: 'Pulse') variantNamed: 'Scanner'.
	encounter := CIGadgetEncounter
			variant: scanner
			baseTier: 0
			weapon: 'weapon'
			talent: (catalog talentAt: 'futurePerfection').
	4
		timesRepeat: [ self assert: (encounter recordWeaponKillFrom: 'weapon' at: 0) ].
	self deny: (encounter recordWeaponKillFrom: 'weapon' at: 1).
	self assert: (encounter effectiveTierAt: 18) equals: 4.
	self assert: (encounter effectiveTierAt: 19) equals: 0.
	self should: [ encounter effectiveTierAt: 18 ] raise: Error
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testGadgetEncounterOverchargeExpiresAndHonorsCooldown [
	| catalog owner type gadget weapon gear encounter |
	self startInventory.
	catalog := self catalogWithPrototypeGearFixtures.
	owner := 'overcharge-test-owner'.
	type := catalog typeAt: 'gadget.workbook.pulse.scanner'.
	gadget := type inventoryItem: 'scanner' values: Dictionary new.
	gadget equippedSlotIdentifier: 'GadgetLeft'.
	weapon := (catalog typeAt: 'weapon.launch.akM')
			inventoryItem: 'weapon'
			values: (Dictionary new
					at: 'weaponDamage' put: 0.1;
					yourself)
			talentIdentifier: 'futurePerfect'.
	weapon equippedSlotIdentifier: 'RangedWeapon'.
	gear := self
			gearRowsForFamily: 'morrowWorks'
			slots: #('Mask' 'Chest' 'Backpack' 'Gloves' 'KneePads')
			catalogue: catalog.
	service
		replaceReadRows: {gadget.
				weapon} , gear
		forOwner: owner.
	encounter := service
			gadgetEncounterFor: 'scanner'
			weapon: 'weapon'
			forVerifiedUser: owner.
	self assert: (encounter effectiveTierAt: 0) equals: 5.
	self deny: (encounter recordWeaponKillFrom: 'another' at: 0).
	self assert: (encounter recordWeaponKillFrom: 'weapon' at: 0).
	self assert: (encounter effectiveTierAt: 0) equals: 6.
	self assert: (encounter recordWeaponKillFrom: 'weapon' at: 1).
	self assert: (encounter effectiveTierAt: 1) equals: #overcharge.
	self assert: ((encounter statsAt: 1) at: 'Duration') equals: 24.
	self assert: (encounter overchargeEffectsAt: 1) notEmpty.
	self
		assert: (encounter activeOverchargeRuleAt: 1) kind
		equals: #weaknessExploit.
	self deny: (encounter recordWeaponKillFrom: 'weapon' at: 14).
	self assert: (encounter effectiveTierAt: 16) equals: 5.
	self assertEmpty: (encounter overchargeEffectsAt: 16).
	self assert: (encounter activeOverchargeRuleAt: 16) isNil.
	self assert: (encounter recordWeaponKillFrom: 'weapon' at: 90).
	self deny: (encounter recordWeaponKillFrom: 'weapon' at: 90).
	self assert: (encounter recordWeaponKillFrom: 'weapon' at: 91).
	self assert: (encounter effectiveTierAt: 91) equals: #overcharge
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testGadgetUpgradeAddsCountAndPreservesUnspecifiedTierValues [
	| catalog type loadout upgrades stats base |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'gadget.workbook.turret.artillery'.
	loadout := catalog
			specializationLoadoutNamed: 'Demolitionist'
			selected: #('demolitionist.artilleryturret' 'demolitionist.cyclonemagazine' 'demolitionist.shdcpuv2').
	upgrades := loadout resolvedGadgetUpgradesForType: type id.
	base := type statsAtUtilityTier: 0.
	stats := type workbookVariantDefinition
			knownStatsAtTier: 0
			withSpecializationUpgrades: upgrades.
	self assert: (stats at: 'Ammo') equals: (base at: 'Ammo') + 1.
	self assert: (stats at: 'Damage') closeTo: (base at: 'Damage') * 1.10.
	self assert: (stats at: 'PvP Damage') equals: (base at: 'PvP Damage').
	stats := type workbookVariantDefinition
			knownStatsAtTier: 6
			withSpecializationUpgrades: upgrades.
	self assert: (stats at: 'Ammo') equals: 10.
	self assert: (stats at: 'Damage') closeTo: 729985 * 1.90 * 1.10.
	self assert: (stats at: 'PvP Damage') equals: (base at: 'PvP Damage').
	self
		assert: ((((catalog gadgetFamilyNamed: 'Chem Launcher') variantNamed: 'Reinforcer')
				trackNamed: 'Repair Over Time') magnitudeAtTier: 1) isNil
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testGalvanizeAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'galvanize' ].
	specs := {{standard id.
				'galvanize'.
				#(20 40 10 0).
				#(8 25 3 3)}.
			#('gear.backpack.named.Lavoisier' 'perfectGalvanize' #(30 50 10 0) #(14 30 3 3))}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Backpack'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			#(pve pvp)
				do: [ :mode | 
					| encounter profile radius distances proc effect cooldown |
					encounter := service
							gearTalentEncounterFor: spec second
							forVerifiedUser: spec second
							mode: mode.
					profile := mode = #pve ifTrue: [ spec third ] ifFalse: [ spec fourth ].
					radius := profile first.
					cooldown := profile fourth.
					distances := {'inside' -> 0.
							'boundary' -> radius.
							'outside' -> (radius + 0.01).
							'unknown' -> nil} asDictionary.
					proc := [ :status :enemy :time | 
						encounter
							recordGalvanizeStatus: status
							appliedToEnemy: enemy
							wearerArmor: 100
							allyDistancesMetres: distances
							at: time ].
					self
						assertEmpty: (proc
								value: #bleed
								value: 'enemy'
								value: 0).
					self
						assertEmpty: (proc
								value: #shock
								value: nil
								value: 0).
					effect := proc
							value: #blind
							value: 'enemy'
							value: 0.
					self assert: (effect at: #bonusArmor) closeTo: profile second.
					self assert: (effect at: #durationSeconds) equals: profile third.
					self assert: (effect at: #includesWearer).
					self
						assert: (effect at: #allyIdentifiers) asSet
						equals: (Set with: 'inside' with: 'boundary').
					cooldown > 0
						ifTrue: [ self
								assertEmpty: (proc
										value: #ensnare
										value: 'another-enemy'
										value: cooldown - 0.01) ].
					#(ensnare confuse shock)
						withIndexDo: [ :status :index | 
							effect := proc
									value: status
									value: 'another-enemy'
									value: cooldown * index.
							self assert: (effect at: #bonusArmor) closeTo: profile second ] ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testGearFamilyThresholdsAndModeValues [
	| catalog evaluator rows pve pvp rook |
	catalog := self catalogWithPrototypeGearFixtures.
	evaluator := CILoadoutFamilyEvaluator new.
	self
		assert: (catalog gearFamilies
				count: [ :family | (family id beginsWith: 'brand.workbook.') not ])
		equals: 33.
	rows := self
			gearRowsForFamily: 'rookStandard'
			slots: #('Mask' 'Gloves')
			catalogue: catalog.
	rook := [ :mode | 
		(evaluator
			evaluateRows: rows
			catalogue: catalog
			mode: mode) detect: [ :activation | activation family id = 'rookStandard' ] ].
	pve := rook value: #pve.
	pvp := rook value: #pvp.
	self assert: (pve activeTiers collect: #pieceCount) equals: #(1 2).
	self
		assert: (pve modifiers detect: [ :effect | effect stat = #hazardProtection ]) magnitude
		equals: 0.20.
	self
		assert: (pvp modifiers detect: [ :effect | effect stat = #hazardProtection ]) magnitude
		equals: 0.15.
	self assert: pvp activeTiers last evidence equals: 'Brandsets!F6,L6'
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testGearTalentTimersAndThresholds [
	| catalog make obliterate armor overwatch composure arms |
	catalog := CIGameItemTypes buildCatalog.
	make := [ :id | CIGearTalentEncounter talent: (catalog talentAt: id) ].
	obliterate := make value: 'perfectObliterate'.
	obliterate recordEnemyShotCritical: false at: 0.
	self assert: (obliterate totalWeaponDamageBonusAt: 0) equals: 0.
	25 timesRepeat: [ obliterate recordEnemyShotCritical: true at: 1 ].
	self assert: (obliterate totalWeaponDamageBonusAt: 10) closeTo: 0.24.
	self assert: (obliterate totalWeaponDamageBonusAt: 11) equals: 0.
	armor := make value: 'unbreakable'.
	self assert: (armor armorRepairFractionOnDepletionAt: 0) equals: 0.95.
	self assert: (armor armorRepairFractionOnDepletionAt: 59) equals: 0.
	self assert: (armor armorRepairFractionOnDepletionAt: 60) equals: 0.95.
	self
		assert: ((make value: 'perfectUnbreakable') armorRepairFractionOnDepletionAt: 0)
		equals: 1.
	overwatch := make value: 'perfectOverwatch'.
	overwatch coverState: #inCover at: 0.
	self assert: ((overwatch squadDamageBonusesAt: 7) at: #weaponDamage) equals: 0.
	overwatch coverState: #coverMove at: 8.
	self
		assert: ((overwatch squadDamageBonusesAt: 18) at: #skillDamage)
		equals: 0.14.
	overwatch coverState: #inCover at: 19.
	self
		assert: ((overwatch squadDamageBonusesAt: 19) at: #weaponDamage)
		equals: 0.14.
	overwatch coverState: #exposed at: 20.
	self assert: ((overwatch squadDamageBonusesAt: 20) at: #weaponDamage) equals: 0.
	composure := make value: 'perfectComposure'.
	composure coverState: #inCover at: 0.
	self assert: (composure totalWeaponDamageBonusAt: 0) equals: 0.20.
	composure coverState: #coverMove at: 1.
	self assert: (composure totalWeaponDamageBonusAt: 1) equals: 0.
	arms := make value: 'perfectCombinedArms'.
	arms recordEnemyShotCritical: false at: 0.
	self assert: (arms totalSkillDamageBonusAt: 2) equals: 0.30.
	self assert: (arms totalSkillDamageBonusAt: 3) equals: 0
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testGeneratedWeaponClassRollSurvivesInventoryRestart [
	| weapon owner retained |
	self startInventory.
	owner := 'weapon-class-roll-owner'.
	weapon := service
			grantItem: 'pp19'
			type: 'weapon.launch.pp19'
			values: {'weaponDamage' -> 0.10.
					'criticalHitChance' -> 0.19} asDictionary
			forVerifiedUser: owner.
	service stop.
	service := nil.
	self startInventory.
	retained := (service
			rowsForVerifiedUser: owner
			offset: 0
			limit: 32) first.
	self assert: retained talentIdentifier equals: weapon talentIdentifier.
	self
		assert: retained comparisonStats last statIdentifier
		equals: 'criticalHitChance'.
	self assert: retained comparisonStats last value equals: 0.19
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testGolanAndEmberThresholdsAndUpgrades [
	| catalog runner types make activate golan ember slots mask gloves knees chest backpack |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	types := catalog activeDefinitions
			select: [ :type | type isKindOf: CIWorkbookFamilyGearType ].
	make := [ :family :slot | 
		| type row |
		type := types
				detect: [ :candidate | 
					candidate gearFamilyIdentifier = family
						and: [ candidate gearSlotIdentifier = slot ] ].
		row := CIInventoryReadStore new
				grantItem: type id
				type: type id
				values: (runner
						generationValuesFor: type generationLayout
						layoutBoundary: #maximum)
				from: catalog
				forOwner: 'sets'
				using: [ 0 ].
		row equippedSlotIdentifier: slot.
		row ].
	activate := [ :family :rows :mode | 
		(CILoadoutFamilyEvaluator new
			evaluateRows: rows
			catalogue: catalog
			mode: mode) detect: [ :activation | activation family id = family ] ].
	golan := 'brand.workbook.golangearltd'.
	ember := 'emberEngine'.
	slots := #('Mask' 'Gloves' 'KneePads').
	#('Anarchist''s Cookbook' 'Hunter-Killer')
		do: [ :name | 
			| item |
			item := catalog
					typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier.
			self assert: item gearFamily identicalTo: (catalog gearFamilyAt: golan) ].
	#(0 1 2 3)
		do: [ :count | 
			| rows |
			rows := (slots first: count)
					collect: [ :slot | make value: golan value: slot ].
			#(pve pvp)
				do: [ :mode | 
					| activation |
					activation := activate
							value: golan
							value: rows
							value: mode.
					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: ((mode = #pve ifTrue: [ #(0.20 0.015 1.50) ] ifFalse: [ #(0.30 0.005 1.50) ])
								first: count) ] ].
	mask := make value: ember value: 'Mask'.
	gloves := make value: ember value: 'Gloves'.
	knees := make value: ember value: 'KneePads'.
	chest := make value: ember value: 'Chest'.
	backpack := make value: ember value: 'Backpack'.
	{{mask}.
		{mask.
			gloves}.
		{mask.
			chest.
			backpack}}
		withIndexDo: [ :rows :count | 
			| activation |
			activation := activate
					value: ember
					value: rows
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: (2 to: count) asArray.
			self assertEmpty: (activation combustionEffectsForStatus: #burn roll: 0) ].
	{{mask.
			gloves.
			knees.
			chest}.
		{mask.
			gloves.
			knees.
			backpack}.
		{mask.
			gloves.
			chest.
			backpack}}
		withIndexDo: [ :rows :index | 
			| activation effects chance |
			activation := activate
					value: ember
					value: rows
					value: #pve.
			self
				assert: (activation modifiers collect: #magnitude) asArray
				equals: #(0.08 0.30).
			chance := #(0.60 0.40 0.60) at: index.
			effects := activation combustionEffectsForStatus: #burn roll: chance - 0.01.
			self assert: (effects at: #appliesBurn).
			self
				deny: ((activation combustionEffectsForStatus: #burn roll: chance) at: #appliesBurn).
			self assert: (effects at: #burnDamageDebuff) equals: 0.25.
			self
				assert: (effects at: #burnDamageDebuffDurationMultiplier)
				equals: (#(1 1.50 1.50) at: index).
			self
				assert: ((activation combustionEffectsForStatus: #bleed roll: 0) at: #burnDamageDebuff)
				equals: 0 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testGrupoAndConcentratedCompanyThresholdsAndUpgrades [
	| catalog runner loadout activate grupo concentratedCompany |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	grupo := CIWorkbookFamilyData brandIdentifierFor: 'Grupo Sombra S.A.'.
	concentratedCompany := 'concentratedCompany'.
	loadout := [ :family :slots | 
		slots
			collect: [ :slot | 
				| type row |
				type := catalog activeDefinitions
						detect: [ :definition | 
							(definition isKindOf: CIWorkbookFamilyGearType)
								and: [ definition gearFamilyIdentifier = family
										and: [ definition gearSlotIdentifier = slot ] ] ].
				row := CIInventoryReadStore new
						grantItem: type id
						type: type id
						values: (runner
								generationValuesFor: type generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'families'
						using: [ 0 ].
				row equippedSlotIdentifier: slot.
				row ] ].
	activate := [ :family :slots :mode | 
		(CILoadoutFamilyEvaluator new
			evaluateRows: (loadout value: family value: slots)
			catalogue: catalog
			mode: mode) detect: [ :activation | activation family id = family ] ].
	#(pve pvp)
		do: [ :mode | 
			(0 to: 3)
				do: [ :count | 
					| activation |
					activation := activate
							value: grupo
							value: (#('Mask' 'Gloves' 'KneePads') first: count)
							value: mode.
					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: ((mode = #pve ifTrue: [ #(0.13 0.20 0.39) ] ifFalse: [ #(0.10 0.15 0.14) ])
								first: count) ] ].
	#('Festive Delivery' 'Door-Kicker’s Knock')
		do: [ :name | 
			| variant |
			variant := catalog
					typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier.
			self assert: variant gearFamily identicalTo: (catalog gearFamilyAt: grupo) ].
	(1 to: 3)
		do: [ :count | 
			| activation |
			activation := activate
					value: concentratedCompany
					value: (#('Mask' 'Chest' 'Backpack') first: count)
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: (2 to: count) asArray.
			self assertEmpty: (activation camaraderieNewMarkOnHitWithActiveMarkCount: 0) ].
	#(#('Mask' 'Gloves' 'KneePads' 'Chest') #('Mask' 'Gloves' 'KneePads' 'Backpack') #('Mask' 'Gloves' 'Chest' 'Backpack'))
		withIndexDo: [ :slots :index | 
			| activation cap bonuses |
			activation := activate
					value: concentratedCompany
					value: slots
					value: #pve.
			cap := #(8 4 8) at: index.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: #(2 3 4).
			self
				assert: (activation modifiers collect: #magnitude) asArray
				equals: #(0.10 0.30).
			self
				assert: ((activation camaraderieNewMarkOnHitWithActiveMarkCount: cap - 1)
						at: #durationSeconds)
				equals: 10.
			self
				assertEmpty: (activation camaraderieNewMarkOnHitWithActiveMarkCount: cap).
			self
				assert: (activation
						camaraderieStacksFrom: 0
						onEnemyDeathMarked: true
						contributorCount: 3)
				equals: 3.
			self
				assert: (activation
						camaraderieStacksFrom: 34
						onEnemyDeathMarked: true
						contributorCount: 3)
				equals: 35.
			self
				assert: (activation
						camaraderieStacksFrom: 2
						onEnemyDeathMarked: false
						contributorCount: 3)
				equals: 2.
			bonuses := activation camaraderieBonusesAtStacks: 10.
			self
				assert: ((bonuses at: #additiveWeaponDamage) - (#(0.30 0.60 0.60) at: index)) abs
						< 0.00001.
			self assert: ((bonuses at: #criticalHitDamage) - 0.30) abs < 0.00001.
			self assert: (bonuses at: #stackDecayIntervalSeconds) equals: 10 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testGunnerEncounterUsesSelectedPerksAndDocumentedTiming [
	| owner encounter grant |
	self startInventory.
	owner := 'gunner-encounter-owner'.
	service
		selectSpecialization: 'Gunner'
		perks: #('gunner.barrage' 'gunner.coupler' 'gunner.supplyline')
		forVerifiedUser: owner.
	encounter := service
			specializationEncounterForVerifiedUser: owner
			mode: #pve
			startedAt: 10.
	self assert: (encounter rateOfFireBonusAt: 10) equals: 0.
	encounter recordEnemyKillAt: 11.
	self assert: (encounter rateOfFireBonusAt: 15) equals: 0.05.
	self assert: (encounter rateOfFireBonusAt: 16) equals: 0.
	self assert: (encounter reloadSpeedBonusForNextReloadAt: 20) equals: 0.
	self assert: (encounter reloadSpeedBonusForNextReloadAt: 21) equals: 0.
	self assert: (encounter reloadSpeedBonusForNextReloadAt: 22) equals: 0.50.
	self assert: (encounter supplyLineGrantsThrough: 69) isNil.
	grant := encounter supplyLineGrantsThrough: 70.
	self assert: grant ticks equals: 1.
	self assert: grant personalFraction equals: 0.10.
	self assert: grant partyFraction equals: 0.05.
	self assert: (encounter supplyLineGrantsThrough: 70) isNil.
	self assert: (encounter supplyLineGrantsThrough: 190) ticks equals: 2
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testGunslingerAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'gunslinger' ].
	specs := {{standard id.
				'gunslinger'.
				0.23.
				0.15}.
			#('gear.chest.named.Robin' 'perfectGunslinger' 0.28 0.20)}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Chest'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			#(#(pve 5) #(pvp 4))
				do: [ :profile | 
					| encounter duration bonus |
					encounter := service
							gearTalentEncounterFor: spec second
							forVerifiedUser: spec second
							mode: profile first.
					duration := profile second.
					bonus := profile first = #pve
							ifTrue: [ spec third ]
							ifFalse: [ spec fourth ].
					self assert: (encounter totalWeaponDamageBonusAt: 0) equals: 0.
					self
						deny: (encounter
								recordWeaponSwapFrom: nil
								to: 'rifle'
								at: 0).
					self
						deny: (encounter
								recordWeaponSwapFrom: 'rifle'
								to: 'rifle'
								at: 0).
					self assert: (encounter totalWeaponDamageBonusAt: 0) equals: 0.
					self
						assert: (encounter
								recordWeaponSwapFrom: 'rifle'
								to: 'pistol'
								at: 0).
					self assert: (encounter totalWeaponDamageBonusAt: 0) closeTo: bonus.
					self
						assert: (encounter totalWeaponDamageBonusAt: duration - 0.5)
						closeTo: bonus.
					self assert: (encounter totalWeaponDamageBonusAt: duration) equals: 0.
					self
						assert: (encounter
								recordWeaponSwapFrom: 'pistol'
								to: 'rifle'
								at: duration).
					self
						deny: (encounter
								recordWeaponSwapFrom: 'rifle'
								to: 'pistol'
								at: duration + 1).
					self assert: (encounter totalWeaponDamageBonusAt: duration + 1) equals: 0.
					self
						deny: (encounter
								recordWeaponSwapFrom: 'pistol'
								to: 'rifle'
								at: duration * 2 + 0.5).
					self
						assert: (encounter totalWeaponDamageBonusAt: duration * 2 + 1)
						equals: 0.
					self
						assert: (encounter
								recordWeaponSwapFrom: 'rifle'
								to: 'pistol'
								at: duration * 2 + 1).
					self
						assert: (encounter totalWeaponDamageBonusAt: duration * 2 + 1)
						closeTo: bonus ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testHabsburgAndFoundryThresholdsAndUpgrades [
	| catalog runner loadout activate habsburg foundry |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	habsburg := 'brand.workbook.habsburgguard'.
	foundry := 'foundryBulwark'.
	loadout := [ :family :slots | 
		slots
			collect: [ :slot | 
				| type row |
				type := catalog activeDefinitions
						detect: [ :definition | 
							(definition isKindOf: CIWorkbookFamilyGearType)
								and: [ definition gearFamilyIdentifier = family
										and: [ definition gearSlotIdentifier = slot ] ] ].
				row := CIInventoryReadStore new
						grantItem: type id
						type: type id
						values: (runner
								generationValuesFor: type generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'families'
						using: [ 0 ].
				row equippedSlotIdentifier: slot.
				row ] ].
	activate := [ :family :slots :mode | 
		(CILoadoutFamilyEvaluator new
			evaluateRows: (loadout value: family value: slots)
			catalogue: catalog
			mode: mode) detect: [ :activation | activation family id = family ] ].
	#('The Courier' 'Cherished')
		do: [ :name | 
			| type |
			type := catalog
					typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier.
			self assert: type gearFamily identicalTo: (catalog gearFamilyAt: habsburg) ].
	#(0 1 2 3)
		do: [ :count | 
			#(pve pvp)
				do: [ :mode | 
					| activation |
					activation := activate
							value: habsburg
							value: (#('Mask' 'Gloves' 'KneePads') first: count)
							value: mode.
					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: ((mode = #pve ifTrue: [ #(0.13 0.24 0.25) ] ifFalse: [ #(0.06 0.10 0.12) ])
								first: count) ] ].
	#(1 2 3)
		do: [ :count | 
			| activation |
			activation := activate
					value: foundry
					value: (#('Mask' 'Chest' 'Backpack') first: count)
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: (2 to: count) asArray.
			self assertEmpty: (activation damageRepairEffectsForDamageTo: #wearer) ].
	#(#('Mask' 'Gloves' 'KneePads' 'Chest') #('Mask' 'Gloves' 'KneePads' 'Backpack') #('Mask' 'Gloves' 'Chest' 'Backpack'))
		withIndexDo: [ :slots :index | 
			| activation |
			activation := activate
					value: foundry
					value: slots
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: #(2 3 4).
			self
				assert: (activation modifiers collect: #magnitude) asArray
				equals: #(0.10 0.01 0.50).
			#(wearer shield)
				do: [ :source | 
					| repairs |
					repairs := activation damageRepairEffectsForDamageTo: source.
					self assert: repairs keys asSet equals: #(wearer shield) asSet.
					repairs
						valuesDo: [ :effect | 
							self assert: effect fraction equals: (#(0.25 0.35 0.35) at: index).
							self assert: effect durationSeconds equals: (#(5 10 5) at: index) ] ].
			self assertEmpty: (activation damageRepairEffectsForDamageTo: #ally) ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testHanaUAndOrtizExuroThresholdsAndUpgrades [
	| catalog runner loadout activate hana ortizExuro |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	hana := 'brand.workbook.hanaucorporation'.
	ortizExuro := 'ortizExuro'.
	loadout := [ :family :slots | 
		slots
			collect: [ :slot | 
				| type row |
				type := catalog activeDefinitions
						detect: [ :definition | 
							(definition isKindOf: CIWorkbookFamilyGearType)
								and: [ definition gearFamilyIdentifier = family
										and: [ definition gearSlotIdentifier = slot ] ] ].
				row := CIInventoryReadStore new
						grantItem: type id
						type: type id
						values: (runner
								generationValuesFor: type generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'families'
						using: [ 0 ].
				row equippedSlotIdentifier: slot.
				row ] ].
	activate := [ :family :slots :mode | 
		(CILoadoutFamilyEvaluator new
			evaluateRows: (loadout value: family value: slots)
			catalogue: catalog
			mode: mode) detect: [ :activation | activation family id = family ] ].
	#('Force Multiplier')
		do: [ :name | 
			| type |
			type := catalog
					typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier.
			self assert: type gearFamily identicalTo: (catalog gearFamilyAt: hana) ].
	#(0 1 2 3)
		do: [ :count | 
			#(pve pvp)
				do: [ :mode | 
					| activation |
					activation := activate
							value: hana
							value: (#('Mask' 'Gloves' 'KneePads') first: count)
							value: mode.
					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: ((mode = #pve
								ifTrue: [ mode = #pvp ifTrue: [ #(0.10 0.13 0.18) ] ifFalse: [ #(0.10 0.13 0.18) ] ]
								ifFalse: [ mode = #pvp ifTrue: [ #(0.10 0.13 0.18) ] ifFalse: [ #(0.10 0.13 0.18) ] ])
								first: count) ] ].
	#(1 2 3)
		do: [ :count | 
			| activation |
			activation := activate
					value: ortizExuro
					value: (#('Mask' 'Chest' 'Backpack') first: count)
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: (2 to: count) asArray.
			self assertEmpty: activation ortizPrototypeTurretEffects ].
	#(#('Mask' 'Gloves' 'KneePads' 'Chest') #('Mask' 'Gloves' 'KneePads' 'Backpack') #('Mask' 'Gloves' 'Chest' 'Backpack'))
		withIndexDo: [ :slots :index | 
			| activation targets effects |
			activation := activate
					value: ortizExuro
					value: slots
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: #(2 3 4).
			self
				assert: (activation modifiers collect: #magnitude) asArray
				equals: #(0.20 0.15 0.40).
			effects := activation ortizPrototypeTurretEffects.
			self
				assert: effects
				equals: {#rotationDegrees -> 360.
						#wearerImmuneToOwnTurretFire -> true.
						#explodesWhenDisabled -> true.
						#rangeMultiplier -> (#(1 1.25 1.25) at: index)} asDictionary.
			targets := {'near' -> 9.
					'edge' -> 10.
					'far' -> 10.01} asDictionary.
			self
				assert: (activation
						ortizChainIgnitionTargetsAtDistances: targets
						ignitedByPrototype: true) asSet
				equals: (index = 2 ifTrue: [ #() ] ifFalse: [ #('near' 'edge') ]) asSet.
			self
				assertEmpty: (activation
						ortizChainIgnitionTargetsAtDistances: targets
						ignitedByPrototype: false).
			self
				assert: (activation ortizWeaponDamageMultiplierAgainstPrototypeBurn: true)
				equals: (#(1 1.40 1.40) at: index).
			self
				assert: (activation ortizWeaponDamageMultiplierAgainstPrototypeBurn: false)
				equals: 1 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testHarrierPridePreservesThreeCoreAttributesAfterReload [
	| catalog type talent path store item cores |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'gear.backpack.exotic.HarrierPride'.
	self
		assert: (type generationLayout slots collect: #role)
		equals: #(core core core).
	talent := (type magritteDescription children
			detect: [ :description | description label = 'Fixed talent' ]) read: type.
	self assert: talent identicalTo: (catalog talentAt: 'harrierPride').
	self assert: (talent parameters at: #combinedStackThreshold) equals: 80.
	self
		assert: (talent parameters at: #thresholdWeaponDamagePerBlueStack)
		equals: 0.005.
	path := (directory / 'harrier.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	store
		grantItem: 'harrier'
		type: type id
		values: {'core' -> 0.10.
				'armorCore' -> 50000} asDictionary
		from: catalog
		forOwner: 'harrier-owner'.
	item := ((CIInventorySnapshotStore at: path) allRowsForOwner: 'harrier-owner')
			first.
	cores := (item magritteDescription children
			detect: [ :description | description label = 'Core attributes' ]) read: item.
	self assert: (cores collect: #value) equals: #(0.10 50000 1).
	self
		assertEmpty: ((item magritteDescription children
				detect: [ :description | description label = 'Rolled minor attributes' ])
				read: item).
	self assert: item talentIdentifier equals: talent id.
	self assert: item modSlots size equals: 1
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testHeadScratcherCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.assaultRifle.AUGA3CQC' 'headScratcher' 4 1.30) #('weapon.assaultRifle.ACR' 'perfectHeadScratcher' 4 1.35)).
	catalog talentPool: #('perfectHeadScratcher') for: specs second first.
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: 'RangedWeapon'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: id
						targetConfused: false
						at: 0)
				equals: 1.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: 'other'
						targetConfused: true
						at: 1)
				equals: 1.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: id
						targetConfused: true
						at: 2)
				closeTo: spec fourth.
			spec third - 1 timesRepeat: [ encounter recordEnemyKillFrom: id at: 3 ].
			encounter recordEnemyKillFrom: 'other' at: 4.
			self assert: (encounter consumeStatusOnEnemyHitFrom: id at: 4) isNil.
			encounter recordEnemyKillFrom: id at: 5.
			self assert: (encounter consumeStatusOnEnemyHitFrom: 'other' at: 6) isNil.
			self
				assert: (encounter consumeStatusOnEnemyHitFrom: id at: 6)
				equals: #confuse.
			self assert: (encounter consumeStatusOnEnemyHitFrom: id at: 7) isNil.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: id
						targetConfused: false
						at: 8)
				equals: 1 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testHeadhunterAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'headhunter' ].
	specs := {{standard id.
				'headhunter'.
				1.25.
				0.30}.
			#('gear.chest.named.Chainkiller' 'perfectHeadhunter' 1.50 0.50)}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Chest'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			#(#(pve 30 800 1250) #(pvp 8 300 450))
				do: [ :profile | 
					| encounter rate window hit |
					encounter := service
							gearTalentEncounterFor: spec second
							forVerifiedUser: spec second
							mode: profile first.
					rate := profile first = #pve
							ifTrue: [ spec third ]
							ifFalse: [ spec fourth ].
					window := profile second.
					hit := [ :headshotDamage :time | 
						encounter
							headhunterBonusOnWeaponHitWithWeaponDamage: 100
							headshotDamageFraction: headshotDamage
							at: time ].
					encounter
						recordHeadhunterEnemyKillWithHeadshot: false
						damage: 100
						at: 0.
					self assert: (hit value: 1.50 value: 0) equals: 0.
					encounter
						recordHeadhunterEnemyKillWithHeadshot: true
						damage: 100
						at: 1.
					self assert: (hit value: 1.50 value: window + 0.99) closeTo: 100 * rate.
					self assert: (hit value: 1.50 value: window + 0.99) equals: 0.
					encounter
						recordHeadhunterEnemyKillWithHeadshot: true
						damage: 10000
						at: window + 1.
					self assert: (hit value: 1.50 value: window + 1) closeTo: profile third.
					encounter
						recordHeadhunterEnemyKillWithHeadshot: true
						damage: 10000
						at: window + 2.
					self assert: (hit value: 1.5001 value: window + 2) closeTo: profile fourth.
					encounter
						recordHeadhunterEnemyKillWithHeadshot: true
						damage: 10000
						at: window + 3.
					self assert: (hit value: 1.50 value: window * 2 + 3) equals: 0.
					encounter
						recordHeadhunterEnemyKillWithHeadshot: true
						damage: 100
						at: window * 2 + 3.
					self assert: (hit value: 1.50 value: window * 2 + 3) closeTo: 100 * rate ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testHiddenRockCombatEvents [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.smg.named.TheSleigher' 'weapon.smg.named.TheSleigher.talent')).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: 'RangedWeapon'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			self
				assert: (encounter
						recordEnemyHitFrom: id
						critical: true
						headshot: false
						at: 0) isNil.
			self
				assert: (encounter
						recordEnemyHitFrom: 'other'
						critical: false
						headshot: true
						at: 1) isNil.
			self
				assert: (encounter
						recordEnemyHitFrom: id
						critical: false
						headshot: true
						at: 2)
				equals: #confuse.
			self
				assert: (encounter
						recordEnemyHitFrom: id
						critical: false
						headshot: true
						at: 21.99) isNil.
			self
				assert: (encounter
						recordEnemyHitFrom: id
						critical: true
						headshot: true
						at: 22)
				equals: #confuse.
			self
				assert: (encounter
						recordEnemyHitFrom: id
						critical: true
						headshot: true
						at: 23) isNil ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testHuddleUsesSetThresholdAndIndependentCooldownModifiers [
	| catalog reference rule |
	catalog := CIGameItemTypes buildCatalog.
	reference := catalog gearFamilyReferenceAt: 'Measured Assembly'.
	rule := reference gadgetTalentRule.
	self assert: (rule evidence includesSubstring: 'Gearsets!E31:G31').
	self
		assert: (rule gadgetTierBonusForAlliesInRange: 2 equippedPieces: 3)
		equals: 0.
	self
		assert: (rule gadgetTierBonusForAlliesInRange: 2 equippedPieces: 4)
		equals: 2.
	self assert: (rule overchargeCooldownSecondsWithHivemind: false) equals: 40.
	self assert: (rule overchargeCooldownSecondsWithHivemind: true) equals: 25.
	self
		assert: (rule
				overchargeSecondsAtGadgetTier: 6
				equippedPieces: 3
				secondsQualifying: 4
				secondsSinceLastActivation: nil
				hivemind: false)
		equals: 0.
	self
		assert: (rule
				overchargeSecondsAtGadgetTier: 6
				equippedPieces: 4
				secondsQualifying: 3.99
				secondsSinceLastActivation: nil
				hivemind: false)
		equals: 0.
	self
		assert: (rule
				overchargeSecondsAtGadgetTier: 5
				equippedPieces: 4
				secondsQualifying: 4
				secondsSinceLastActivation: nil
				hivemind: false)
		equals: 0.
	self
		assert: (rule
				overchargeSecondsAtGadgetTier: 6
				equippedPieces: 4
				secondsQualifying: 4
				secondsSinceLastActivation: 25
				hivemind: false)
		equals: 0.
	self
		assert: (rule
				overchargeSecondsAtGadgetTier: 6
				equippedPieces: 4
				secondsQualifying: 4
				secondsSinceLastActivation: 25
				hivemind: true)
		equals: 15.
	self
		assert: (rule
				overchargeSecondsAtGadgetTier: #overcharge
				equippedPieces: 4
				secondsQualifying: 4
				secondsSinceLastActivation: nil
				hivemind: false) isNil.
	self
		assert: (rule interceptionCooldownSecondsWithSmartCooperation: false)
		equals: 10.
	self
		assert: (rule interceptionCooldownSecondsWithSmartCooperation: true)
		equals: 1.
	self assert: rule reportedInterceptionSpeedBonusPerAlly equals: 0.20.
	self
		assert: (rule
				interceptsTargetEnteringRange: #mortar
				equippedPieces: 4
				cooldownReady: true).
	self
		assert: (rule
				interceptsTargetEnteringRange: #enemyGadget
				equippedPieces: 4
				cooldownReady: true).
	self
		deny: (rule
				interceptsTargetEnteringRange: #allyGadget
				equippedPieces: 4
				cooldownReady: true).
	self
		deny: (rule
				interceptsTargetEnteringRange: #mortar
				equippedPieces: 4
				cooldownReady: false)
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testIgnitedCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.assaultRifle.AUGA3CQC' 'ignited' 4 1.25) #('weapon.assaultRifle.named.Pyromaniac' 'weapon.assaultRifle.named.Pyromaniac.talent' 3 1.30)).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: 'RangedWeapon'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: id
						targetBurning: false
						at: 0)
				equals: 1.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: 'other'
						targetBurning: true
						at: 1)
				equals: 1.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: id
						targetBurning: true
						at: 2)
				closeTo: spec fourth.
			spec third - 1 timesRepeat: [ encounter recordEnemyKillFrom: id at: 3 ].
			encounter recordEnemyKillFrom: 'other' at: 4.
			self assert: (encounter consumeStatusOnEnemyHitFrom: id at: 4) isNil.
			encounter recordEnemyKillFrom: id at: 5.
			self assert: (encounter consumeStatusOnEnemyHitFrom: 'other' at: 6) isNil.
			self assert: (encounter consumeStatusOnEnemyHitFrom: id at: 6) equals: #burn.
			self assert: (encounter consumeStatusOnEnemyHitFrom: id at: 7) isNil.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: id
						targetBurning: false
						at: 8)
				equals: 1 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testImminenceAndCoreStrengthThresholdsAndUpgrades [
	| catalog runner loadout activate imminence coreStrength |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	imminence := CIWorkbookFamilyData brandIdentifierFor: 'Imminence Armaments'.
	coreStrength := 'coreStrength'.
	loadout := [ :family :slots | 
		slots
			collect: [ :slot | 
				| type row |
				type := catalog activeDefinitions
						detect: [ :definition | 
							(definition isKindOf: CIWorkbookFamilyGearType)
								and: [ definition gearFamilyIdentifier = family
										and: [ definition gearSlotIdentifier = slot ] ] ].
				row := CIInventoryReadStore new
						grantItem: type id
						type: type id
						values: (runner
								generationValuesFor: type generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'families'
						using: [ 0 ].
				row equippedSlotIdentifier: slot.
				row ] ].
	activate := [ :family :slots :mode | 
		(CILoadoutFamilyEvaluator new
			evaluateRows: (loadout value: family value: slots)
			catalogue: catalog
			mode: mode) detect: [ :activation | activation family id = family ] ].
	#(pve pvp)
		do: [ :mode | 
			(0 to: 3)
				do: [ :count | 
					| activation expected |
					activation := activate
							value: imminence
							value: (#('Mask' 'Gloves' 'KneePads') first: count)
							value: mode.
					expected := mode = #pve
							ifTrue: [ #(0.06 0.48 0.30) ]
							ifFalse: [ #(0.06 0.22 0.30) ].
					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: (expected first: count) ] ].
	#('Cap''n' 'Cloak')
		do: [ :name | 
			| variant |
			variant := catalog
					typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier.
			self
				assert: variant gearFamily
				identicalTo: (catalog gearFamilyAt: imminence) ].
	(1 to: 3)
		do: [ :count | 
			| activation |
			activation := activate
					value: coreStrength
					value: (#('Mask' 'Chest' 'Backpack') first: count)
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: (2 to: count) asArray.
			self
				assertEmpty: (activation
						coreExerciseOtherBonusesFor: #weaponDamage
						referenceCoreBonuses: Dictionary new) ].
	#(#('Mask' 'Gloves' 'KneePads' 'Chest') #('Mask' 'Gloves' 'KneePads' 'Backpack') #('Mask' 'Gloves' 'Chest' 'Backpack'))
		withIndexDo: [ :slots :index | 
			| activation bonuses rows |
			activation := activate
					value: coreStrength
					value: slots
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: #(2 3 4).
			self
				assert: (activation modifiers collect: #magnitude) asArray
				equals: #(0.10 0.05 0.05 0.05).
			bonuses := activation
					coreExerciseOtherBonusesFor: #weaponDamage
					referenceCoreBonuses: {#weaponDamage -> 0.15.
							#armor -> 170000.
							#utility -> 1} asDictionary.
			self deny: (bonuses includesKey: #weaponDamage).
			self assert: (bonuses at: #armor) equals: (#(127500 68000 127500) at: index).
			self
				assert: ((bonuses at: #skillEfficiency) - (#(0.1125 0.06 0.1125) at: index)) abs
						< 0.00001.
			rows := loadout value: coreStrength value: slots.
			(slots includes: 'Backpack')
				ifTrue: [ | pack |
					pack := rows detect: [ :row | row equippedSlotIdentifier = 'Backpack' ].
					self
						assert: ({pack primaryAttribute} , pack rolledAttributes collect: #attributeIdentifier)
								asArray
						equals: #('weaponDamage' 'armor' 'skillTier') asArray
								, {pack rolledAttributes last attributeIdentifier} ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testImmobilizeCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.assaultRifle.AUGA3CQC' 'immobilize' 4 1.20) #('weapon.smg.named.Froth' 'weapon.smg.named.Froth.talent' 3 1.25) #('weapon.shotgun.named.Lockdown' 'weapon.shotgun.named.Lockdown.talent' 3 1.25)).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: 'RangedWeapon'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: id
						targetEnsnared: false
						at: 0)
				equals: 1.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: 'other'
						targetEnsnared: true
						at: 1)
				equals: 1.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: id
						targetEnsnared: true
						at: 2)
				closeTo: spec fourth.
			spec third - 1 timesRepeat: [ encounter recordEnemyKillFrom: id at: 3 ].
			encounter recordEnemyKillFrom: 'other' at: 4.
			self assert: (encounter consumeStatusOnEnemyHitFrom: id at: 4) isNil.
			encounter recordEnemyKillFrom: id at: 5.
			self assert: (encounter consumeStatusOnEnemyHitFrom: 'other' at: 6) isNil.
			self
				assert: (encounter consumeStatusOnEnemyHitFrom: id at: 6)
				equals: #ensnare.
			self assert: (encounter consumeStatusOnEnemyHitFrom: id at: 7) isNil.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: id
						targetEnsnared: false
						at: 8)
				equals: 1 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testImportedBaseWeaponAttributeCapsAfterReload [
	| catalog store path owner types specs restored |
	self timeLimit: 60 seconds.
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	owner := 'imported-class-attributes'.
	path := (directory / 'imported-class-attributes.ston') fullName.
	types := catalog activeDefinitions
			select: [ :type | 
				(type isKindOf: CIWorkbookNamedWeaponType)
					and: [ type namedReference isNil
							and: [ type statisticsReference notNil
									and: [ (type id includesSubstring: '.named.') not ] ] ] ].
	self assert: types size equals: 153.
	specs := (#(#(assaultRifle 'healthDamage' 0.21 0.315 0.55) #(lmg 'damageToTargetsOutOfCover' 0.12 0.17 0.65) #(smg 'criticalHitChance' 0.21 0.315 0.50) #(shotgun 'damageToArmor' 0.12 0.17 0.45) #(rifle 'criticalHitDamage' 0.34 0.51 0.80) #(marksmanRifle 'headshotDamage' 1.11 nil 0) #(pistol nil nil nil 1.0))
			collect: [ :spec | spec first -> spec ]) asDictionary.
	types
		do: [ :type | 
			| spec rule fields |
			spec := specs at: type statisticsReference weaponClass.
			rule := type classGenerationRule.
			self assert: rule statIdentifier equals: spec second.
			self assert: (rule maximumFor: #standardMaximum) equals: spec third.
			self assert: (rule maximumFor: #prototypeMaximum) equals: spec fourth.
			self assert: rule innateHeadshotDamage equals: spec fifth.
			fields := {'weaponDamage' -> 0.15} asDictionary.
			spec second ifNotNil: [ fields at: spec second put: spec third ].
			store
				grantItem: type id
				type: type id
				values: fields
				from: catalog
				forOwner: owner
				using: [ 0 ].
			spec second
				ifNotNil: [ fields at: spec second put: spec third + 0.001.
					self
						should: [ store
								grantItem: type id , '-over-cap'
								type: type id
								values: fields
								from: catalog
								forOwner: owner
								using: [ 0 ] ]
						raise: Error ] ].
	(CIInventorySnapshotStore at: path)
		replaceRows: (store allRowsForOwner: owner)
		forOwner: owner.
	restored := (CIInventorySnapshotStore at: path) allRowsForOwner: owner.
	self assert: restored size equals: types size.
	restored
		do: [ :item | 
			| spec stats |
			spec := specs
					at: (catalog typeAt: item definitionIdentifier) statisticsReference weaponClass.
			stats := (item comparisonStats
					collect: [ :stat | stat statIdentifier -> stat value ]) asDictionary.
			self assert: (stats at: 'weaponDamage') equals: 0.15.
			spec second
				ifNil: [ self assert: stats size equals: 1 ]
				ifNotNil: [ self assert: (stats at: spec second) equals: spec third ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testImportedFixedWeaponTalentsAndAttachmentsSurviveReload [
	| catalog store snapshot path owner weaponIds search loaded evaluator eagle mag fixedSlots expected |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	owner := 'imported-fixed-weapons'.
	weaponIds := OrderedCollection new.
	expected := Dictionary new.
	CIWorkbookWeaponData importedFixedTalentLabels
		do: [ :spec | 
			| reference type row slots |
			reference := catalog
					weaponReferenceAt: 'Weapons Named + Exotics!' , spec first.
			type := catalog typeAt: reference itemDefinitionIdentifier.
			row := store
					grantItem: type id
					type: type id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: owner
					using: [ self error: 'Fixed talent must not consume a random sample' ].
			self assert: row rolledWeaponTalent displayName equals: spec second.
			self assert: row talentIdentifier equals: type id , '.talent'.
			slots := (catalog modCatalogue socketsFor: type id)
					select: [ :socket | socket fixedModIdentifier notNil ].
			self assert: (row modSlots select: #isLocked) size equals: slots size.
			slots
				do: [ :socket | 
					| installed |
					installed := row modSlots
							detect: [ :slot | slot slotIdentifier = socket id ].
					self assert: installed isLocked.
					self
						assert: installed equippedModIdentifier
						equals: socket fixedModIdentifier.
					self
						assertEmpty: (catalog modCatalogue compatibleModsFor: type id socket: socket id) ].
			expected
				at: type id
				put: {spec second.
						(slots collect: #fixedModIdentifier) sorted}.
			weaponIds add: type id ].
	path := (directory / 'imported-fixed-weapons.ston') fullName.
	snapshot := CIInventorySnapshotStore at: path.
	snapshot replaceRows: (store allRowsForOwner: owner) forOwner: owner.
	loaded := (CIInventorySnapshotStore at: path) allRowsForOwner: owner.
	self assert: loaded size equals: weaponIds size.
	loaded
		do: [ :row | 
			self
				assert: {row rolledWeaponTalent displayName.
						((row modSlots select: #isLocked) collect: #equippedModIdentifier) sorted}
				equals: (expected at: row definitionIdentifier) ].
	search := [ :id | loaded detect: [ :row | row definitionIdentifier = id ] ].
	eagle := search value: 'weapon.assaultRifle.exotic.EagleBearer'.
	evaluator := CIEquipmentModEvaluator new
			evaluateEquipment: {eagle}
			owned: #()
			catalogue: catalog modCatalogue.
	mag := evaluator
			magazineCapacityFor: eagle
			base: (catalog typeAt: eagle definitionIdentifier) baseMagazineCapacity.
	self assert: mag equals: 60.
	fixedSlots := (search value: 'weapon.lmg.named.QuietRoar') modSlots.
	self assert: (fixedSlots collect: #slotIdentifier) asArray equals: #('muzzle').
	self assertEmpty: (search value: 'weapon.assaultRifle.named.BurnOut') modSlots.
	self assertEmpty: (search value: 'weapon.smg.exotic.UnderbossPTS') modSlots
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testImportedWeaponTalentsReuseCombatEventsAfterRestart [
	| owner catalog store make rows ranger harmony surge carnage legacyType legacyTalent legacyPolicy legacy |
	owner := 'imported-combat'.
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	make := [ :reference | 
		| type row |
		type := catalog typeAt: reference itemDefinitionIdentifier.
		row := store
				grantItem: reference id
				type: type id
				values: {'weaponDamage' -> 0.10} asDictionary
				from: catalog
				forOwner: owner
				using: [ self error: 'Expected fixed talent' ].
		row equippedSlotIdentifier: 'RangedWeapon'.
		row ].
	rows := #('C3' 'C33' 'C70' 'C72' 'C78')
			collect: [ :id | make value: (catalog weaponReferenceAt: 'Weapons Named + Exotics!' , id) ].
	legacyType := catalog typeAt: rows first definitionIdentifier.
	legacyTalent := CIItemTalent
			id: rows first talentIdentifier
			name: 'Perfect Ranger'
			eligibility: #weapon
			parameters: Dictionary new.
	legacyPolicy := CIWeaponGenerationPolicy
			damage: (CIWeaponDamageRollRule minimum: 0.0 maximum: 0.15)
			talents: {legacyTalent}
			sockets: #().
	legacy := legacyType
			inventoryItem: 'legacy-archivist'
			values: {'weaponDamage' -> 0.10} asDictionary
			talentIdentifier: legacyTalent id.
	legacy
		pinNamedWeaponGeneration: (legacyPolicy generateWithDamageRoll: 0.10 using: [ 0 ])
		policy: legacyPolicy.
	legacy equippedSlotIdentifier: 'RangedWeapon'.
	self startInventory.
	service replaceReadRows: rows , {legacy} forOwner: owner.
	service stop.
	service := nil.
	self startInventory.
	{rows first itemIdentifier.
		rows fifth itemIdentifier.
		legacy itemIdentifier}
		do: [ :id | 
			ranger := service weaponTalentEncounterFor: id forVerifiedUser: owner.
			self assert: (ranger weaponDamageMultiplierAtDistance: 2.99) equals: 1.
			self assert: (ranger weaponDamageMultiplierAtDistance: 6) closeTo: 1.04 ].
	carnage := service
			weaponTalentEncounterFor: rows second itemIdentifier
			forVerifiedUser: owner.
	self assert: (carnage weaponDamageBonusAgainstBleeding: true) equals: 0.35.
	self assert: (carnage weaponDamageBonusAgainstBleeding: false) equals: 0.
	carnage recordEnemyKillFrom: rows second itemIdentifier at: 0.
	carnage recordEnemyKillFrom: 'other' at: 1.
	carnage recordEnemyKillFrom: rows second itemIdentifier at: 2.
	self
		assert: (carnage consumeStatusOnEnemyHitFrom: rows second itemIdentifier at: 2) isNil.
	carnage recordEnemyKillFrom: rows second itemIdentifier at: 3.
	self assert: (carnage consumeStatusOnEnemyHitFrom: 'other' at: 4) isNil.
	self
		assert: (carnage consumeStatusOnEnemyHitFrom: rows second itemIdentifier at: 4)
		equals: #bleed.
	self
		assert: (carnage consumeStatusOnEnemyHitFrom: rows second itemIdentifier at: 5) isNil.
	surge := service
			weaponTalentEncounterFor: rows third itemIdentifier
			forVerifiedUser: owner.
	surge
		recordEnemyHitFrom: 'other'
		critical: false
		headshot: true
		at: 0.
	self assert: ((surge damageBonusesAt: 1) at: #skillDamage) equals: 0.
	surge
		recordEnemyHitFrom: rows third itemIdentifier
		critical: false
		headshot: true
		at: 2.
	self assert: ((surge damageBonusesAt: 16.99) at: #skillDamage) equals: 0.25.
	self assert: ((surge damageBonusesAt: 17) at: #skillDamage) equals: 0.
	harmony := service
			weaponTalentEncounterFor: rows fourth itemIdentifier
			forVerifiedUser: owner.
	harmony
		recordEnemyHitFrom: rows fourth itemIdentifier
		critical: false
		at: 0.
	self assert: ((harmony damageBonusesAt: 0) at: #skillDamage) equals: 0.20.
	harmony recordGadgetUseOrDamageAt: 1.
	self assert: ((harmony damageBonusesAt: 1) at: #weaponDamage) equals: 0.40.
	self assert: ((harmony damageBonusesAt: 1) at: #skillDamage) equals: 0.40.
	self assert: ((harmony damageBonusesAt: 5) at: #weaponDamage) equals: 0.20.
	self assert: ((harmony damageBonusesAt: 6) at: #weaponDamage) equals: 0
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testInSyncEffectsOverlapAndExpireIndependently [
	| owner catalog weapon encounter |
	self startInventory.
	owner := 'weapon-talent-owner'.
	catalog := CIGameItemTypes buildCatalog.
	weapon := (catalog typeAt: 'weapon.launch.akM')
			inventoryItem: 'weapon'
			values: (Dictionary new
					at: 'weaponDamage' put: 0.1;
					yourself)
			talentIdentifier: 'perfectInSync'.
	service replaceReadRows: {weapon} forOwner: owner.
	self
		should: [ service weaponTalentEncounterFor: 'weapon' forVerifiedUser: owner ]
		raise: Error.
	weapon := weapon copy.
	weapon equippedSlotIdentifier: 'RangedWeapon'.
	service replaceReadRows: {weapon} forOwner: owner.
	encounter := service weaponTalentEncounterFor: 'weapon' forVerifiedUser: owner.
	encounter
		recordEnemyHitFrom: 'weapon'
		critical: false
		at: 1.
	self assert: ((encounter damageBonusesAt: 1) at: #skillDamage) equals: 0.20.
	encounter recordGadgetUseOrDamageAt: 3.
	self assert: ((encounter damageBonusesAt: 3) at: #skillDamage) equals: 0.40.
	self assert: ((encounter damageBonusesAt: 3) at: #weaponDamage) equals: 0.40.
	self assert: ((encounter damageBonusesAt: 6) at: #skillDamage) equals: 0.
	self assert: ((encounter damageBonusesAt: 6) at: #weaponDamage) equals: 0.20.
	self assert: ((encounter damageBonusesAt: 8) at: #weaponDamage) equals: 0
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testInstalledModEffectsUseWorkbookMagazineAndOwnedRoll [
	| catalog store owner value chatterbox capacitor vest gearMod report magazine gear graph row |
	catalog := self catalogWithPrototypeGearFixtures.
	store := CIInventoryReadStore new.
	owner := 'mod-evaluation-owner'.
	value := Dictionary new
			at: 'weaponDamage' put: 0.1;
			yourself.
	chatterbox := store
			grantItem: 'chatterbox'
			type: 'weapon.launch.chatterbox'
			values: value
			from: catalog
			forOwner: owner.
	capacitor := store
			grantItem: 'capacitor'
			type: 'weapon.launch.capacitor'
			values: value
			from: catalog
			forOwner: owner.
	store
		grantItem: 'vest'
		type: 'gear.launch.vossAndVale.chest'
		values: value
		from: catalog
		forOwner: owner.
	gearMod := store
			grantGearMod: 'gear-mod'
			definition: 'gearMod.criticalHitChance'
			tier: 2
			value: 0.04
			from: catalog
			forOwner: owner.
	vest := store
			installMod: gearMod itemIdentifier
			on: 'vest'
			socket: 'gearMod'
			from: catalog
			forOwner: owner.
	report := CIEquipmentModEvaluator new
			evaluateEquipment: {chatterbox.
					capacitor.
					vest}
			owned: (store allRowsForOwner: owner)
			catalogue: catalog modCatalogue.
	self assertEmpty: report unresolved.
	self
		assert: (report
				magazineCapacityFor: chatterbox
				base: (catalog typeAt: chatterbox definitionIdentifier) baseMagazineCapacity)
		equals: 60.
	self
		assert: (report
				magazineCapacityFor: capacitor
				base: (catalog typeAt: capacitor definitionIdentifier) baseMagazineCapacity)
		equals: 41.
	magazine := (report contributionsFor: #magazineCapacity on: 'chatterbox') first.
	self assert: magazine value equals: 10.
	self assert: magazine evidence equals: 'Weapons Named + Exotics!F130'.
	gear := (report contributionsFor: #criticalHitChance on: 'vest') first.
	self assert: gear value equals: 0.04.
	self assert: gear operation equals: #percent.
	row := chatterbox copy.
	row equippedSlotIdentifier: 'RangedWeapon'.
	graph := CIInventoryProfileGraph
			forVerifiedUser: owner
			rows: {row.
					vest.
					gearMod}
			savedSets: Dictionary new
			catalog: catalog.
	self assert: ((STON toString: graph) includesSubstring: '60 rounds').
	row := vest withMod: 'missing-mod' inSocket: 'gearMod'.
	report := CIEquipmentModEvaluator new
			evaluateEquipment: {row}
			owned: #()
			catalogue: catalog modCatalogue.
	self assertEmpty: report contributions.
	self assert: report unresolved equals: #(#('vest' 'gearMod' 'missing-mod'))
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testIntimidateAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'intimidate' ].
	specs := {{standard id.
				'intimidate'.
				9.
				9}.
			#('gear.chest.named.HunterKiller' 'perfectIntimidate' 10 12)}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Chest'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			#(pve pvp)
				do: [ :mode | 
					| encounter cap step multiplier |
					encounter := service
							gearTalentEncounterFor: spec second
							forVerifiedUser: spec second
							mode: mode.
					cap := mode = #pve ifTrue: [ spec third ] ifFalse: [ spec fourth ].
					step := mode = #pve ifTrue: [ 1.04 ] ifFalse: [ 1.02 ].
					multiplier := [ :distance :time | 
						encounter
							intimidateWeaponDamageMultiplierAgainstEnemyAtDistanceMetres: distance
							at: time ].
					self assert: (multiplier value: 5 value: 0) equals: 1.
					encounter recordIntimidateBonusArmorPresent: true at: 1.
					self assert: (multiplier value: 10 value: 1.99) equals: 1.
					self
						assert: (multiplier value: 10 value: 2)
						closeTo: (step raisedToInteger: 3).
					self assert: (multiplier value: 10.01 value: 2) equals: 1.
					self assert: (multiplier value: nil value: 2) equals: 1.
					encounter recordIntimidateBonusArmorPresent: true at: 2.5.
					self
						assert: (multiplier value: 0 value: 3)
						closeTo: (step raisedToInteger: 6).
					self
						assert: (multiplier value: 10 value: 4)
						closeTo: (step raisedToInteger: 9).
					self
						assert: (multiplier value: 10 value: 5)
						closeTo: (step raisedToInteger: cap).
					self
						assert: (multiplier value: 10 value: 10)
						closeTo: (step raisedToInteger: cap).
					encounter recordIntimidateBonusArmorPresent: false at: 10.
					self assert: (multiplier value: 10 value: 10) equals: 1.
					encounter recordIntimidateBonusArmorPresent: true at: 10.
					self assert: (multiplier value: 10 value: 10.99) equals: 1.
					self
						assert: (multiplier value: 10 value: 11)
						closeTo: (step raisedToInteger: 3) ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testInvestorUsesAnyCoreAndThreeRestrictedMinorSlots [
	| catalog type layout talent eligible path store values cases restored |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'gear.mask.exotic.Investor'.
	layout := (type magritteDescription children
			detect: [ :description | description label = 'Generation layout' ])
			read: type.
	talent := (type magritteDescription children
			detect: [ :description | description label = 'Fixed talent' ]) read: type.
	self assert: talent identicalTo: (catalog talentAt: 'slotted').
	self assert: (talent parameters at: #blueArmorRegeneration) equals: 0.01.
	self
		assert: ((talent parametersForMode: #pvp) at: #blueArmorRegeneration)
		equals: 0.005.
	self assert: (layout slots collect: #role) equals: #(core minor minor minor).
	self
		assert: layout slots first eligibleAttributeIds asSet
		equals: #('gear.core.weaponDamage' 'gear.core.armor' 'gear.core.skillTier') asSet.
	eligible := #('gear.minor.armorRegeneration' 'gear.minor.criticalHitChance' 'gear.minor.criticalHitDamage' 'gear.minor.explosiveResistance' 'gear.minor.hazardProtection' 'gear.minor.skillDamage' 'gear.minor.skillHaste' 'gear.minor.statusEffects' 'gear.minor.weaponHandling')
			asSet.
	layout slots allButFirst
		do: [ :slot | 
			self assert: slot eligibleAttributeIds asSet equals: eligible.
			self assert: slot fixedValue isNil.
			self assert: slot minimum isNil ].
	self assert: layout hasModSocketLayout.
	self assertEmpty: layout modSockets.
	self assertEmpty: (catalog modCatalogue socketsFor: type id).
	path := (directory / 'investor.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	values := {'minor1'
				-> (CIGearAttributeRoll attribute: 'gear.minor.criticalHitChance' value: 0.05).
			'minor2'
				-> (CIGearAttributeRoll attribute: 'gear.minor.hazardProtection' value: 0.08).
			'minor3'
				-> (CIGearAttributeRoll attribute: 'gear.minor.statusEffects' value: 0.08)}
			asDictionary.
	cases := #(#('gear.core.weaponDamage' 0.10) #('gear.core.armor' 50000) #('gear.core.skillTier' 1)).
	cases
		do: [ :spec | 
			values
				at: 'core'
				put: (CIGearAttributeRoll attribute: spec first value: spec second).
			store
				grantItem: spec first
				type: type id
				values: values
				from: catalog
				forOwner: 'investor-owner' ].
	self
		should: [ layout
				completeValues: (values copy
						at: 'minor3'
							put: (CIGearAttributeRoll attribute: 'gear.minor.headshotDamage' value: 0.08);
						yourself) ]
		raise: Error.
	restored := (CIInventorySnapshotStore at: path)
			allRowsForOwner: 'investor-owner'.
	self assert: restored size equals: 3.
	restored
		do: [ :item | 
			| pinned |
			pinned := (item magritteDescription children
					detect: [ :description | description label = 'Generation layout' ])
					read: item.
			self assert: pinned slots size equals: 4.
			self assertEmpty: item modSlots.
			self assert: item talentIdentifier equals: 'slotted'.
			self assert: item rolledAttributes size equals: 3 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testJazzHandsCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.assaultRifle.AUGA3CQC' 'jazzHands' nil) #('weapon.shotgun.named.Cuélebre' 'weapon.shotgun.named.Cuélebre.talent' 0.50)).
	self deny: ((catalog talentPoolFor: specs first first) includes: 'jazzHands').
	catalog talentPool: #('jazzHands') for: specs first first.
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: (catalog typeAt: id) slotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id modifiers |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			self
				assert: (encounter
						recordReloadFrom: 'other'
						magazineCapacity: 30
						roundsBeforeReload: 0
						at: 0) isNil.
			modifiers := encounter
					recordReloadFrom: id
					magazineCapacity: 30
					roundsBeforeReload: 0
					at: 1.
			self assert: (modifiers at: #reloadSpeed) equals: spec third.
			self
				assert: (encounter
						recordReloadFrom: id
						magazineCapacity: 30
						roundsBeforeReload: 1
						at: 10)
				equals: modifiers.
			self
				assert: (encounter
						recordReloadFrom: id
						magazineCapacity: 30
						roundsBeforeReload: 30
						at: 11) isNil ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testJupiterCombatSpreadUsesRangeAndDocumentedRefresh [
	| owner catalog rows encounter statuses targets result |
	self startInventory.
	owner := 'jupiter-combat'.
	catalog := self catalogWithPrototypeGearFixtures.
	service instVarNamed: 'itemTypeCatalog' put: catalog.
	rows := self
			gearRowsForFamily: 'jupiterTechnologies'
			slots: #('Mask' 'Chest' 'Backpack' 'Gloves' 'KneePads')
			catalogue: catalog.
	rows second equippedSlotIdentifier: nil.
	service replaceReadRows: rows forOwner: owner.
	encounter := service classifiedEncounterForVerifiedUser: owner mode: #pve.
	statuses := {CICombatStatusApplication
				status: 'burn'
				target: 'defeated'
				durationSeconds: 8.
			CICombatStatusApplication
				status: 'shock'
				target: 'another'
				durationSeconds: 6}.
	targets := {'defeated' -> 0.
			'ten' -> 10.
			'fifteen' -> 15.
			'outside' -> 16} asDictionary.
	result := encounter
			spreadOnKillOf: 'defeated'
			statuses: statuses
			targetsAtDistances: targets.
	self assert: (result collect: #targetIdentifier) equals: #('ten').
	self assert: result first statusIdentifier equals: 'burn'.
	self assert: result first durationSeconds equals: 4.
	self
		assert: (encounter jupiterDamageMultiplierForStatusAffected: true)
		equals: 1.30.
	self
		assert: (encounter jupiterDamageMultiplierForStatusAffected: false)
		equals: 1.
	rows second equippedSlotIdentifier: 'Chest'.
	rows third equippedSlotIdentifier: nil.
	service replaceReadRows: rows forOwner: owner.
	service
		updateClassifiedEncounter: encounter
		forVerifiedUser: owner
		mode: #pve.
	result := encounter
			spreadOnKillOf: 'defeated'
			statuses: statuses
			targetsAtDistances: targets.
	self
		assert: (result collect: #targetIdentifier) asSet
		equals: #('ten' 'fifteen') asSet.
	self
		assert: (result allSatisfy: [ :application | application durationSeconds = 6 ]).
	self
		assert: (encounter jupiterDamageMultiplierForStatusAffected: true)
		equals: 1.
	rows second equippedSlotIdentifier: nil.
	service replaceReadRows: rows forOwner: owner.
	service
		updateClassifiedEncounter: encounter
		forVerifiedUser: owner
		mode: #pve.
	self
		assertEmpty: (encounter
				spreadOnKillOf: 'defeated'
				statuses: statuses
				targetsAtDistances: targets)
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testKineticMomentumAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'kineticMomentum' ].
	specs := {{standard id.
				'kineticMomentum'.
				15}.
			#('gear.chest.named.Impetus' 'perfectKineticMomentum' 18)}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Chest'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			#(#(pve 0.015 0.02) #(pvp 0.008 0.025))
				do: [ :profile | 
					| encounter cap bonuses |
					encounter := service
							gearTalentEncounterFor: spec second
							forVerifiedUser: spec second
							mode: profile first.
					cap := spec third.
					self
						deny: (encounter
								recordKineticMomentumStackFrom: 'turret'
								state: #active
								inCombat: false
								at: 0).
					self
						deny: (encounter
								recordKineticMomentumStackFrom: nil
								state: #ready
								inCombat: true
								at: 0).
					self assert: (encounter kineticMomentumBonuses at: #totalGadgetDamage) = 0.
					1
						to: cap
						do: [ :time | 
							self
								assert: (encounter
										recordKineticMomentumStackFrom: 'turret'
										state: #active
										inCombat: true
										at: time).
							self
								assert: (encounter
										recordKineticMomentumStackFrom: 'hive'
										state: #ready
										inCombat: true
										at: time) ].
					self
						deny: (encounter
								recordKineticMomentumStackFrom: 'turret'
								state: #active
								inCombat: true
								at: cap).
					self assert: (encounter kineticMomentumStacksFor: 'turret') equals: cap.
					self assert: (encounter kineticMomentumStacksFor: 'hive') equals: cap.
					bonuses := encounter kineticMomentumBonuses.
					self
						assert: (bonuses at: #totalGadgetDamage)
						closeTo: 2 * cap * profile second.
					self
						assert: (bonuses at: #totalGadgetRepair)
						closeTo: 2 * cap * profile third.
					self
						deny: (encounter
								recordKineticMomentumStackFrom: 'turret'
								state: #cooldown
								inCombat: true
								at: cap + 1).
					self assert: (encounter kineticMomentumStacksFor: 'turret') equals: 0.
					self assert: (encounter kineticMomentumStacksFor: 'hive') equals: cap.
					self
						assert: (encounter kineticMomentumBonuses at: #totalGadgetRepair)
						closeTo: cap * profile third.
					self
						deny: (encounter
								recordKineticMomentumStackFrom: 'turret'
								state: #ready
								inCombat: false
								at: cap + 2).
					self
						assert: (encounter
								recordKineticMomentumStackFrom: 'turret'
								state: #ready
								inCombat: true
								at: cap + 3).
					self assert: (encounter kineticMomentumStacksFor: 'turret') equals: 1 ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testLadyDeathCombatEventsAfterReload [
	| catalog type store id item encounter |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'weapon.smg.exotic.LadyDeath'.
	store := CIInventoryReadStore new.
	id := 'generated-lady-death'.
	self startInventory.
	item := store
			grantItem: id
			type: type id
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			forOwner: id
			using: [ 0.5 ].
	self assert: item talentIdentifier equals: type id , '.talent'.
	self assert: type baseMagazineCapacity equals: 32.
	service replaceReadRows: {item} forOwner: id.
	service
		equipWeapon: id
		inSlot: type slotIdentifier
		forVerifiedUser: id.
	service stop.
	service := nil.
	self startInventory.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: encounter evidence equals: 'Weapons Named + Exotics!E132'.
	self
		deny: (encounter
				recordBreatheFreeMovementFrom: 'other'
				mode: #sprinting
				at: 0).
	self assert: (encounter breatheFreeStacksAt: 1) equals: 0.
	self
		assert: (encounter
				recordBreatheFreeMovementFrom: id
				mode: #moving
				at: 1).
	self
		assert: (encounter breatheFreeStacksPerSecondDescription read: encounter)
		equals: 4.
	self assert: (encounter breatheFreeShotFrom: id at: 9 / 8) equals: 1.
	self assert: (encounter breatheFreeStacksAt: 5 / 4) equals: 1.
	self assert: (encounter breatheFreeStacksAt: 2) equals: 4.
	self
		assert: (encounter
				recordBreatheFreeMovementFrom: id
				mode: #sprinting
				at: 2).
	self assert: (encounter breatheFreeStacksAt: 3) equals: 12.
	self assert: (encounter breatheFreeStacksAt: 43 / 8) equals: 31.
	self assert: (encounter breatheFreeStacksAt: 11 / 2) equals: 32.
	self
		assert: (encounter
				recordBreatheFreeMovementFrom: id
				mode: #stationary
				at: 6).
	self assert: (encounter breatheFreeShotFrom: 'other' at: 7) equals: 1.
	self assert: (encounter breatheFreeStacksAt: 7) equals: 32.
	32
		timesRepeat: [ self assert: (encounter breatheFreeShotFrom: id at: 7) equals: 7 / 4 ].
	self assert: (encounter breatheFreeShotFrom: id at: 8) equals: 1.
	encounter recordBreatheFreeKillFrom: 'other' at: 8.
	self assert: (encounter breatheFreeMovementSpeedBonusAt: 8) equals: 0.
	encounter recordBreatheFreeKillFrom: id at: 9.
	self assert: (encounter breatheFreeMovementSpeedBonusAt: 9) equals: 1 / 5.
	encounter recordBreatheFreeKillFrom: id at: 15.
	self
		assert: (encounter breatheFreeSpeedBonusUntilDescription read: encounter)
		equals: 25.
	self assert: (encounter breatheFreeMovementSpeedBonusAt: 24.99) equals: 1 / 5.
	self assert: (encounter breatheFreeMovementSpeedBonusAt: 25) equals: 0.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: (encounter breatheFreeStacksAt: 0) equals: 0.
	self assert: (encounter breatheFreeMovementSpeedBonusAt: 0) equals: 0
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testLaunchInventoryAndTalentsSurviveRestart [
	| owner catalog before after |
	owner := 'launch-inventory-owner'.
	catalog := CIGameItemTypes buildCatalog.
	self
		assert: (catalog activeDefinitions
				count: [ :definition | definition isKindOf: CIGearType ])
		equals: 410.
	self startInventory.
	self
		assert: (service provisionLaunchInventoryForVerifiedUser: owner)
		equals: 33.
	before := (self rowsFor: owner)
			collect: [ :item | 
				{item itemIdentifier.
					item definitionIdentifier.
					item talentIdentifier} ].
	self assert: (before count: [ :entry | entry third notNil ]) equals: 31.
	before
		do: [ :entry | 
			| pool |
			pool := catalog talentPoolFor: entry second.
			pool
				ifEmpty: [ self assert: entry third isNil ]
				ifNotEmpty: [ self assert: (pool includes: entry third) ] ].
	service stop.
	service := nil.
	self startInventory.
	after := (self rowsFor: owner)
			collect: [ :item | 
				{item itemIdentifier.
					item definitionIdentifier.
					item talentIdentifier} ].
	self assert: after equals: before.
	self assert: (service provisionLaunchInventoryForVerifiedUser: owner) equals: 0.
	self assertEmpty: (self rowsFor: 'another-owner')
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testLeadershipAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'leadership' ].
	specs := {{standard id.
				'leadership'.
				15.
				30}.
			#('gear.backpack.named.Capn' 'perfectLeadership' 20 60)}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Backpack'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter move effect |
			self assert: ((catalog talentAt: spec second) parametersForMode: #pvp) isNil.
			encounter := service
					pveGearTalentEncounterFor: spec second
					forVerifiedUser: spec second.
			move := [ :completed :distance :time | 
				encounter
					recordLeadershipCoverMoveCompleted: completed
					nearestEnemyDistanceMetres: distance
					wearerArmor: 100
					at: time ].
			self
				assertEmpty: (move
						value: false
						value: 0
						value: 0).
			effect := move
					value: true
					value: 10.01
					value: 1.
			self assert: (effect at: #bonusArmor) closeTo: spec third.
			self assert: (effect at: #durationSeconds) equals: 10.
			self assert: (effect at: #includesWearer).
			self assert: (effect at: #includesAllAllies).
			self
				assertEmpty: (move
						value: true
						value: 5
						value: 10.99).
			effect := move
					value: true
					value: 10
					value: 11.
			self assert: (effect at: #bonusArmor) closeTo: spec fourth.
			self
				assertEmpty: (move
						value: true
						value: 0
						value: 11).
			effect := move
					value: true
					value: nil
					value: 21.
			self assert: (effect at: #bonusArmor) closeTo: spec third ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testLegatusThresholdsAndNamedLinks [
	| catalog family runner store evaluator rows |
	catalog := CIGameItemTypes buildCatalog.
	family := catalog
			gearFamilyAt: (CIWorkbookFamilyData brandIdentifierFor: 'Legatus S.p.A').
	runner := CIGearCatalogRunner new.
	store := CIInventoryReadStore new.
	evaluator := CILoadoutFamilyEvaluator new.
	rows := #('Mask' 'Gloves' 'KneePads')
			collect: [ :slot | 
				| definition row |
				definition := catalog activeDefinitions
						detect: [ :each | 
							(each isKindOf: CIWorkbookFamilyGearType)
								and: [ each gearFamily == family and: [ each gearSlotIdentifier = slot ] ] ].
				row := store
						grantItem: definition id
						type: definition id
						values: (runner
								generationValuesFor: definition generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'legatus'.
				row equippedSlotIdentifier: slot.
				row ].
	#(pve pvp)
		do: [ :mode | 
			(0 to: 3)
				do: [ :count | 
					| activation magnitudes |
					activation := (evaluator
							evaluateRows: (rows first: count)
							catalogue: catalog
							mode: mode) detect: [ :each | each family == family ].
					magnitudes := mode = #pve
							ifTrue: [ #(0.15 0.24 1.05) ]
							ifFalse: [ #(0.10 0.12 0.75) ].
					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #stat) asArray
						equals: (#(magazineSize smgDamage optimalRange) first: count).
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: (magnitudes first: count) ] ].
	#('Visionario' 'Vigil')
		do: [ :name | 
			| variant description |
			variant := catalog
					typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier.
			description := variant magritteDescription children
					detect: [ :each | each label = 'Gear family' ].
			self assert: (description read: variant) identicalTo: family ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testLengmoAndFutureInitiativeThresholdsAndUpgrades [
	| catalog runner loadout activate lengmo future |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	lengmo := 'brand.workbook.lengmo'.
	future := 'futureInitiative'.
	loadout := [ :family :slots | 
		slots
			collect: [ :slot | 
				| type row |
				type := catalog activeDefinitions
						detect: [ :definition | 
							(definition isKindOf: CIWorkbookFamilyGearType)
								and: [ definition gearFamilyIdentifier = family
										and: [ definition gearSlotIdentifier = slot ] ] ].
				row := CIInventoryReadStore new
						grantItem: type id
						type: type id
						values: (runner
								generationValuesFor: type generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'families'
						using: [ 0 ].
				row equippedSlotIdentifier: slot.
				row ] ].
	activate := [ :family :slots :mode | 
		(CILoadoutFamilyEvaluator new
			evaluateRows: (loadout value: family value: slots)
			catalogue: catalog
			mode: mode) detect: [ :activation | activation family id = family ] ].
	#('Backbone' 'Carpenter')
		do: [ :name | 
			| type |
			type := catalog
					typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier.
			self assert: type gearFamily identicalTo: (catalog gearFamilyAt: lengmo) ].
	#(0 1 2 3)
		do: [ :count | 
			#(pve pvp)
				do: [ :mode | 
					| activation |
					activation := activate
							value: lengmo
							value: (#('Mask' 'Gloves' 'KneePads') first: count)
							value: mode.
					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: ((mode = #pve ifTrue: [ #(0.15 0.24 0.30) ] ifFalse: [ #(0.15 0.12 0.30) ])
								first: count) ] ].
	#(1 2 3)
		do: [ :count | 
			| activation |
			activation := activate
					value: future
					value: (#('Mask' 'Chest' 'Backpack') first: count)
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: (2 to: count) asArray.
			self assertEmpty: (activation groundControlDamageBonusesAtFullArmor: true).
			self
				assert: (activation groundControlRepairAfterAllyRepair: 100 recipientDistanceMetres: 5)
				equals: 0 ].
	#(#('Mask' 'Gloves' 'KneePads' 'Chest') #('Mask' 'Gloves' 'KneePads' 'Backpack') #('Mask' 'Gloves' 'Chest' 'Backpack'))
		withIndexDo: [ :slots :index | 
			| activation bonus |
			activation := activate
					value: future
					value: slots
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: #(2 3 4).
			self
				assert: (activation modifiers collect: #magnitude) asArray
				equals: #(0.30 0.30 0.15).
			bonus := #(0.25 0.15 0.25) at: index.
			self
				assert: (activation groundControlDamageBonusesAtFullArmor: true)
				equals: {#totalWeaponDamage -> bonus.
						#totalGadgetDamage -> bonus} asDictionary.
			self assertEmpty: (activation groundControlDamageBonusesAtFullArmor: false).
			self
				assert: (activation groundControlRepairAfterAllyRepair: 100 recipientDistanceMetres: 0)
				equals: (#(60 120 120) at: index).
			self
				assert: (activation groundControlRepairAfterAllyRepair: 100 recipientDistanceMetres: 5)
				equals: (#(60 120 120) at: index).
			self
				assert: (activation
						groundControlRepairAfterAllyRepair: 100
						recipientDistanceMetres: 5.01)
				equals: 0 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testLinkedLaserPointerFitsConfirmedWeaponsAfterReload [
	| catalog confirmedIds owner path store unlock restored report pulse |
	catalog := CIGameItemTypes buildCatalog.
	confirmedIds := CIWorkbookModData confirmedLongUnderbarrelRailReferences
			collect: [ :evidence | (catalog weaponReferenceAt: evidence first) itemDefinitionIdentifier ].
	self assert: confirmedIds asSet size equals: 70.
	confirmedIds
		, #('weapon.assaultRifle.named.Kingbreaker' 'weapon.smg.named.DarkWinter')
		doWithIndex: [ :typeId :index | 
			owner := 'linked-laser-owner-' , index asString.
			path := (directory / (owner , '.ston')) fullName.
			store := CIInventorySnapshotStore at: path.
			store
				grantItem: 'weapon'
				type: typeId
				values: {'weaponDamage' -> 0.10} asDictionary
				from: catalog
				forOwner: owner
				using: [ 0 ].
			store
				specialization: (CISpecializationSelection
						specialization: 'Technician'
						perks: #('universal.thisismyrifle' 'technician.linkedlaserpointer'))
				forOwner: owner.
			unlock := store
					unlockWeaponMod: 'attachment.workbook87'
					from: catalog
					forOwner: owner.
			store
				installMod: unlock itemIdentifier
				on: 'weapon'
				socket: 'underbarrel'
				from: catalog
				forOwner: owner.
			store := CIInventorySnapshotStore at: path.
			restored := store allRowsForOwner: owner.
			report := CIEquipmentModEvaluator new
					evaluateEquipment: (restored
							select: [ :row | row itemIdentifier = 'weapon' ])
					owned: restored
					catalogue: catalog modCatalogue.
			self assertEmpty: report unresolved.
			pulse := report pulseApplicationOnAimFrom: 'weapon' target: 'enemy'.
			self assert: pulse statusIdentifier equals: #pulse.
			self assert: pulse targetIdentifier equals: 'enemy' ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testLinkedLaserPointerPulsesAimedTargetAfterReload [
	| catalog mods owner path store typeId pool unlock restored weapon report pulse encounter |
	catalog := CIGameItemTypes buildCatalog.
	mods := catalog modCatalogue.
	owner := 'linked-laser-owner'.
	path := (directory / 'linked-laser.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	typeId := 'weapon.assaultRifle.ACR'.
	pool := catalog talentPoolFor: typeId.
	mods
		registerSocket: (CIItemSocket id: 'underbarrel' interface: #shortUnderbarrelRail)
		forItem: 'weapon.rifle.M16A2'.
	#('aiming-weapon' 'other-weapon')
		do: [ :id | 
			store
				grantItem: id
				type: typeId
				values: {'weaponDamage' -> 0.10} asDictionary
				from: catalog
				forOwner: owner
				using: [ ((pool indexOf: 'flatline') - 0.5) / pool size ] ].
	store
		grantItem: 'short-rail'
		type: 'weapon.rifle.M16A2'
		values: {'weaponDamage' -> 0.10} asDictionary
		from: catalog
		forOwner: owner
		using: [ 0 ].
	store
		grantItem: 'no-underbarrel'
		type: 'weapon.launch.pp19'
		values: {'weaponDamage' -> 0.10} asDictionary
		from: catalog
		forOwner: owner
		using: [ 0 ].
	self
		should: [ store
				unlockWeaponMod: 'attachment.workbook87'
				from: catalog
				forOwner: owner ]
		raise: Error.
	store
		specialization: (CISpecializationSelection
				specialization: 'Technician'
				perks: #('universal.thisismyrifle' 'technician.linkedlaserpointer'))
		forOwner: owner.
	unlock := store
			unlockWeaponMod: 'attachment.workbook87'
			from: catalog
			forOwner: owner.
	self
		should: [ store
				installMod: unlock itemIdentifier
				on: 'short-rail'
				socket: 'underbarrel'
				from: catalog
				forOwner: owner ]
		raise: Error.
	weapon := store
			installMod: unlock itemIdentifier
			on: 'aiming-weapon'
			socket: 'underbarrel'
			from: catalog
			forOwner: owner.
	weapon equippedSlotIdentifier: 'RangedWeapon'.
	store
		replaceRows: ((store allRowsForOwner: owner)
				reject: [ :row | row itemIdentifier = weapon itemIdentifier ]) , {weapon}
		forOwner: owner.
	store := CIInventorySnapshotStore at: path.
	self
		should: [ store
				installMod: unlock itemIdentifier
				on: 'no-underbarrel'
				socket: 'underbarrel'
				from: catalog
				forOwner: owner ]
		raise: Error.
	restored := store allRowsForOwner: owner.
	weapon := restored detect: [ :row | row itemIdentifier = 'aiming-weapon' ].
	self assert: weapon equippedSlotIdentifier equals: 'RangedWeapon'.
	self assert: weapon talentIdentifier equals: 'flatline'.
	report := CIEquipmentModEvaluator new
			evaluateEquipment: (restored
					select: [ :row | row isKindOf: CIInventoryWeaponToolSummary ])
			owned: restored
			catalogue: mods.
	self assertEmpty: report unresolved.
	self
		assert: (report pulseApplicationOnAimFrom: 'other-weapon' target: 'enemy') isNil.
	self
		assert: (report pulseApplicationOnAimFrom: weapon itemIdentifier target: nil) isNil.
	pulse := report
			pulseApplicationOnAimFrom: weapon itemIdentifier
			target: 'enemy'.
	self assert: pulse statusIdentifier equals: #pulse.
	self assert: pulse targetIdentifier equals: 'enemy'.
	self assert: pulse durationSeconds isNil.
	encounter := CIWeaponTalentEncounter
			weapon: weapon itemIdentifier
			talent: (catalog talentAt: weapon talentIdentifier).
	self
		assert: (encounter
				weaponDamageMultiplierOnHitFrom: weapon itemIdentifier
				targetPulsed: false
				at: 0)
		equals: 1.
	self
		assert: (encounter
				weaponDamageMultiplierOnHitFrom: weapon itemIdentifier
				targetPulsed: (pulse statusIdentifier = #pulse
						and: [ pulse targetIdentifier = 'enemy' ])
				at: 0)
		closeTo: 1.15
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testLiquidCoolingIncreasesArtificerDuration [
	| catalog typeIdentifier variant loadout upgrades liquid base effective |
	catalog := CIGameItemTypes buildCatalog.
	typeIdentifier := 'gadget.workbook.hive.artificer'.
	variant := (catalog typeAt: typeIdentifier) workbookVariantDefinition.
	loadout := catalog
			specializationLoadoutNamed: 'Technician'
			selected: #('technician.artificer' 'technician.upgradedsensorpackage' 'technician.liquidcooling').
	upgrades := loadout resolvedGadgetUpgradesForType: typeIdentifier.
	liquid := upgrades
			detect: [ :upgrade | upgrade resolvedTrack label = 'Duration' ].
	self assert: liquid resolvedMagnitude equals: 0.10.
	self deny: liquid reviewEvidence isEmpty.
	base := variant knownStatsAtTier: 0 withSpecializationUpgrades: #().
	effective := variant knownStatsAtTier: 0 withSpecializationUpgrades: upgrades.
	self assert: (base at: 'Duration') equals: 180.
	self assert: (effective at: 'Duration') closeTo: 198.
	self assert: (effective at: 'Refill Speed') equals: (base at: 'Refill Speed').
	self assert: (effective at: 'Buff Duration') equals: (base at: 'Buff Duration')
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testLootAwardPersistsSelectionAndGeneratedTalent [
	| catalog loot pool entries owner store path award samples calls reloaded noValues values |
	catalog := CIGameItemTypes buildCatalog.
	loot := catalog lootCatalogue.
	entries := #('weapon.launch.akM' 'weapon.launch.scorpio')
			collect: [ :id | 
				CILootPoolEntry
					item: (catalog typeAt: id)
					weight: 1
					requiring: nil
					evidence: 'Test fixture' ].
	pool := CILootPool
			id: 'testLoot'
			source: (loot poolAt: 'exoticCaches') source
			entries: entries
			complete: true.
	loot register: pool.
	owner := 'loot-test-owner'.
	path := (directory / 'loot.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	noValues := [ :type | Dictionary new ].
	self
		should: [ store
				grantLoot: 'failed'
				pool: 'testLoot'
				valuesFrom: noValues
				satisfying: [ :entry | true ]
				from: catalog
				forOwner: owner
				using: [ 0.0 ] ]
		raise: Error.
	self assertEmpty: (store allRowsForOwner: owner).
	self assert: path asFileReference exists not.
	values := [ :type | 
		Dictionary new
			at: 'weaponDamage' put: 0.1;
			yourself ].
	calls := 0.
	samples := [ calls := calls + 1.
		#(0.2 0.0) at: calls ].
	award := store
			grantLoot: 'loot-award'
			pool: 'testLoot'
			valuesFrom: values
			satisfying: [ :entry | true ]
			from: catalog
			forOwner: owner
			using: samples.
	self assert: calls equals: 2.
	self assert: award definitionIdentifier equals: 'weapon.launch.akM'.
	self assert: award talentIdentifier equals: 'optimist'.
	reloaded := ((CIInventorySnapshotStore at: path) allRowsForOwner: owner) first.
	self assert: reloaded itemIdentifier equals: award itemIdentifier.
	self assert: reloaded lootPoolIdentifier equals: 'testLoot'.
	self assert: reloaded talentIdentifier equals: award talentIdentifier.
	self assert: reloaded comparisonStats first value equals: 0.1
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testLuckyShotCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.rifle.ACRSS' 'luckyShot' 36) #('weapon.rifle.named.BakersDozen' 'weapon.rifle.named.BakersDozen.talent' 39)).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: 'RangedWeapon'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			self assert: (encounter luckyShotMagazineCapacityFrom: nil) isNil.
			self assert: (encounter luckyShotMagazineCapacityFrom: 30) equals: spec third.
			self
				assert: (encounter luckyShotMagazineCapacityFrom: 31)
				equals: 31 * spec third / 30.
			self
				assert: (encounter
						luckyShotRoundsReturnedFrom: id
						missed: false
						inCover: true
						at: 0)
				equals: 0.
			self
				assert: (encounter
						luckyShotRoundsReturnedFrom: id
						missed: true
						inCover: false
						at: 1)
				equals: 0.
			self
				assert: (encounter
						luckyShotRoundsReturnedFrom: 'other'
						missed: true
						inCover: true
						at: 2)
				equals: 0.
			self
				assert: (encounter
						luckyShotRoundsReturnedFrom: id
						missed: true
						inCover: true
						at: 3)
				equals: 1.
			self
				assert: (encounter
						luckyShotRoundsReturnedFrom: id
						missed: true
						inCover: true
						at: 4)
				equals: 1 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testMadBomberAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'madBomber' ].
	specs := {{standard id.
				'madBomber'.
				1.50}.
			#('gear.chest.named.Carpenter' 'perfectlyMadBomber' 1.75)}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Chest'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			#(pve pvp)
				do: [ :mode | 
					| encounter effects |
					encounter := service
							gearTalentEncounterFor: spec second
							forVerifiedUser: spec second
							mode: mode.
					self assert: encounter madBomberGrenadeRadiusMultiplier closeTo: spec third.
					self
						assertEmpty: (encounter madBomberGrenadeAimEffectsForInput: #holdFire aiming: false).
					effects := encounter
							madBomberGrenadeAimEffectsForInput: #tapFire
							aiming: true.
					self assert: (effects at: #bonusArmorFraction) closeTo: 0.15.
					self deny: (effects at: #cooking).
					effects := encounter
							madBomberGrenadeAimEffectsForInput: #holdFire
							aiming: true.
					self assert: (effects at: #bonusArmorFraction) closeTo: 0.15.
					self assert: (effects at: #cooking).
					self
						assertEmpty: (encounter madBomberGrenadeAimEffectsForInput: #holdFire aiming: false).
					self
						assert: (encounter madBomberGrenadeRefundOnResolutionWithEnemyKill: false at: 0)
						equals: 0.
					self
						assert: (encounter madBomberGrenadeRefundOnResolutionWithEnemyKill: true at: 1)
						equals: 1 ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testMantisCombatEventsAfterReload [
	| catalog type store id item encounter shot kill |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'weapon.marksmanRifle.exotic.Mantis'.
	store := CIInventoryReadStore new.
	id := 'generated-mantis'.
	self startInventory.
	item := store
			grantItem: id
			type: type id
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			forOwner: id
			using: [ 0.5 ].
	self assert: item talentIdentifier equals: type id , '.talent'.
	service replaceReadRows: {item} forOwner: id.
	service
		equipWeapon: id
		inSlot: type slotIdentifier
		forVerifiedUser: id.
	service stop.
	service := nil.
	self startInventory.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: encounter evidence equals: 'Weapons Named + Exotics!E171'.
	self
		assert: (encounter
				mantisScopeIndicatorFrom: id
				scoped: true
				enemyTargetsOwner: false)
		equals: #orange.
	self
		assert: (encounter
				mantisScopeIndicatorFrom: id
				scoped: true
				enemyTargetsOwner: true)
		equals: #red.
	self
		assert: (encounter
				mantisScopeIndicatorFrom: id
				scoped: false
				enemyTargetsOwner: false) isNil.
	self
		assert: (encounter
				mantisScopeIndicatorFrom: 'other'
				scoped: true
				enemyTargetsOwner: false) isNil.
	shot := [ :targeting :headshot :weakpoint | 
		encounter
			mantisDamageFrom: id
			enemyTargetsOwner: targeting
			headshot: headshot
			weakpoint: weakpoint
			shotDamage: 100
			headhunterBonus: 20 ].
	self
		assert: (shot
				value: false
				value: true
				value: false)
		equals: 170.
	self
		assert: (shot
				value: false
				value: false
				value: true)
		equals: 170.
	self
		assert: (shot
				value: false
				value: true
				value: true)
		equals: 170.
	self
		assert: (shot
				value: false
				value: false
				value: false)
		equals: 120.
	self
		assert: (shot
				value: true
				value: true
				value: true)
		equals: 120.
	self
		assert: (encounter
				mantisDamageFrom: 'other'
				enemyTargetsOwner: false
				headshot: true
				weakpoint: false
				shotDamage: 100
				headhunterBonus: 20)
		equals: 120.
	kill := [ :headshot :active :remaining :time | 
		encounter
			mantisDecoyCooldownOnKillFrom: id
			headshot: headshot
			decoyActive: active
			remaining: remaining
			at: time ].
	self assert: (encounter mantisDecoyCooldownOnStart: 25 at: 0) equals: 25.
	self
		assert: (kill
				value: false
				value: false
				value: 20
				value: 1)
		equals: 20.
	self
		assert: (encounter
				mantisDecoyCooldownOnKillFrom: 'other'
				headshot: true
				decoyActive: true
				remaining: 0
				at: 1)
		equals: 0.
	self deny: encounter mantisDecoyResetPending.
	self
		assert: (kill
				value: true
				value: false
				value: 19
				value: 2)
		equals: 0.
	self deny: encounter mantisDecoyResetPending.
	self
		assert: (kill
				value: true
				value: true
				value: 0
				value: 3)
		equals: 0.
	self
		assert: (kill
				value: true
				value: true
				value: 0
				value: 4)
		equals: 0.
	self assert: (encounter mantisDecoyResetPendingDescription read: encounter).
	self assert: (encounter mantisDecoyCooldownOnStart: 0 at: 5) equals: 0.
	self assert: encounter mantisDecoyResetPending.
	self assert: (encounter mantisDecoyCooldownOnStart: 25 at: 6) equals: 0.
	self deny: encounter mantisDecoyResetPending.
	self assert: (encounter mantisDecoyCooldownOnStart: 25 at: 7) equals: 25.
	self
		assert: (kill
				value: true
				value: false
				value: 0
				value: 8)
		equals: 0.
	self deny: encounter mantisDecoyResetPending
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testMementoPreservesThreeCoreAttributesAfterReload [
	| catalog type talent path store item cores |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'gear.backpack.exotic.Memento'.
	self
		assert: (type generationLayout slots collect: #role)
		equals: #(core core core).
	talent := (type magritteDescription children
			detect: [ :description | description label = 'Fixed talent' ]) read: type.
	self assert: talent identicalTo: (catalog talentAt: 'killConfirmed').
	self assert: (talent parameters at: #shortBuffDurationSeconds) equals: 10.
	self assert: (talent parameters at: #longBuffMaximumStacks) equals: 30.
	path := (directory / 'memento.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	store
		grantItem: 'memento'
		type: type id
		values: {'core' -> 0.10.
				'armorCore' -> 50000} asDictionary
		from: catalog
		forOwner: 'memento-owner'.
	item := ((CIInventorySnapshotStore at: path) allRowsForOwner: 'memento-owner')
			first.
	cores := (item magritteDescription children
			detect: [ :description | description label = 'Core attributes' ]) read: item.
	self assert: (cores collect: #value) equals: #(0.10 50000 1).
	self
		assertEmpty: ((item magritteDescription children
				detect: [ :description | description label = 'Rolled minor attributes' ])
				read: item).
	self assert: item talentIdentifier equals: talent id.
	self assert: item modSlots size equals: 1
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testMosquitoSongAfterReload [
	| catalog type store agents encounters shared hit activation |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'weapon.pistol.exotic.Mosquito'.
	store := CIInventoryReadStore new.
	agents := #('first' 'second').
	self startInventory.
	agents
		do: [ :agent | 
			| item |
			item := store
					grantItem: agent
					type: type id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: agent
					using: [ 0.5 ].
			self assert: item talentIdentifier equals: type id , '.talent'.
			service replaceReadRows: {item} forOwner: agent.
			service
				equipWeapon: agent
				inSlot: type slotIdentifier
				forVerifiedUser: agent ].
	service stop.
	service := nil.
	self startInventory.
	encounters := (agents
			collect: [ :agent | agent -> (service exoticWeaponEncounterFor: agent forVerifiedUser: agent) ])
			asDictionary.
	self
		assert: (encounters at: 'first') evidence
		equals: 'Weapons Named + Exotics!E183'.
	shared := CIMosquitoSongEncounter new.
	hit := [ :agent :target :time | 
		(encounters at: agent)
			mosquitoSongHitFrom: agent
			agent: agent
			enemy: target
			shared: shared
			at: time ].
	self
		assert: ((encounters at: 'first')
				mosquitoSongHitFrom: 'wrong'
				agent: 'first'
				enemy: 'a'
				shared: shared
				at: 0) isNil.
	self
		assert: (hit
				value: 'first'
				value: nil
				value: 0) isNil.
	self assert: (shared stackCountOn: 'a' at: 0) equals: 0.
	self
		assert: (hit
				value: 'first'
				value: 'a'
				value: 0) isNil.
	self
		assert: (hit
				value: 'second'
				value: 'a'
				value: 4) isNil.
	self assert: (shared stackCountOn: 'a' at: 4.99) equals: 2.
	self assert: (shared stackCountOn: 'a' at: 5) equals: 1.
	self
		assert: (hit
				value: 'first'
				value: 'b'
				value: 5) isNil.
	3
		timesRepeat: [ self
				assert: (hit
						value: 'first'
						value: 'a'
						value: 5) isNil ].
	self assert: (shared stackCountOn: 'a' at: 5) equals: 4.
	self assert: (shared stackCountOn: 'b' at: 5) equals: 1.
	activation := hit
			value: 'second'
			value: 'a'
			value: 6.
	self assert: activation targetIdentifier equals: 'a'.
	self
		assert: (activation forcedAgentIdentifierDescription read: activation)
		equals: 'second'.
	self assert: activation expiresAt equals: 11.
	self assert: (activation forcedAgentAt: 10.99) equals: 'second'.
	self
		assert: (activation damageMultiplierForLayer: #armor at: 10.99)
		equals: 5 / 4.
	self
		assert: (activation damageMultiplierForLayer: #armorPlating at: 10.99)
		equals: 5 / 4.
	self assert: (activation damageMultiplierForLayer: #health at: 10.99) equals: 1.
	self assert: (activation forcedAgentAt: 11) isNil.
	self assert: (activation damageMultiplierForLayer: #armor at: 11) equals: 1.
	self assert: (shared stackCountOn: 'a' at: 6) equals: 0.
	self assert: (shared stackCountOn: 'b' at: 6) equals: 0.
	self
		assert: (hit
				value: 'first'
				value: 'b'
				value: 7) isNil.
	shared := CIMosquitoSongEncounter new.
	self assert: (shared stackCountOn: 'b' at: 0) equals: 0
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testMurakamiAndOrtizReficereThresholdsAndUpgrades [
	| catalog runner loadout activate murakami ortizReficere |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	murakami := 'brand.workbook.murakamiindustries'.
	ortizReficere := 'ortizReficere'.
	loadout := [ :family :slots | 
		slots
			collect: [ :slot | 
				| type row |
				type := catalog activeDefinitions
						detect: [ :definition | 
							(definition isKindOf: CIWorkbookFamilyGearType)
								and: [ definition gearFamilyIdentifier = family
										and: [ definition gearSlotIdentifier = slot ] ] ].
				row := CIInventoryReadStore new
						grantItem: type id
						type: type id
						values: (runner
								generationValuesFor: type generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'families'
						using: [ 0 ].
				row equippedSlotIdentifier: slot.
				row ] ].
	activate := [ :family :slots :mode | 
		(CILoadoutFamilyEvaluator new
			evaluateRows: (loadout value: family value: slots)
			catalogue: catalog
			mode: mode) detect: [ :activation | activation family id = family ] ].
	#('Emperor’s Guard')
		do: [ :name | 
			| type |
			type := catalog
					typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier.
			self assert: type gearFamily identicalTo: (catalog gearFamilyAt: murakami) ].
	#(0 1 2 3)
		do: [ :count | 
			#(pve pvp)
				do: [ :mode | 
					| activation |
					activation := activate
							value: murakami
							value: (#('Mask' 'Gloves' 'KneePads') first: count)
							value: mode.
					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: ((mode = #pve
								ifTrue: [ mode = #pvp ifTrue: [ #(0.15 0.35 0.18) ] ifFalse: [ #(0.15 0.35 0.18) ] ]
								ifFalse: [ mode = #pvp ifTrue: [ #(0.15 0.35 0.18) ] ifFalse: [ #(0.15 0.35 0.18) ] ])
								first: count) ] ].
	#(1 2 3)
		do: [ :count | 
			| activation |
			activation := activate
					value: ortizReficere
					value: (#('Mask' 'Chest' 'Backpack') first: count)
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: (2 to: count) asArray.
			self assertEmpty: activation reficereHealingGadgetModifiers.
			self
				assertEmpty: (activation reficereProtectionOnGadgetHealOfAllySecondsSinceLastGrant: nil) ].
	#(#('Mask' 'Gloves' 'KneePads' 'Chest') #('Mask' 'Gloves' 'KneePads' 'Backpack') #('Mask' 'Gloves' 'Chest' 'Backpack'))
		withIndexDo: [ :slots :index | 
			| activation retained protection |
			activation := activate
					value: ortizReficere
					value: slots
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: #(2 3 4).
			self
				assert: (activation modifiers collect: #magnitude) asArray
				equals: #(0.08 0.60).
			retained := #(0.25 0.75 0.75) at: index.
			self
				assert: activation reficereHealingGadgetModifiers
				equals: {#durationMultiplier -> retained.
						#rangeMultiplier -> retained.
						#healingEfficiencyIncrease -> (#(1.50 1 1.50) at: index)} asDictionary.
			protection := {#hazardProtectionBonus -> 0.30.
					#durationSeconds -> 10.
					#cooldownPerAllySeconds -> 10} asDictionary.
			self
				assert: (activation reficereProtectionOnGadgetHealOfAllySecondsSinceLastGrant: nil)
				equals: protection.
			self
				assertEmpty: (activation reficereProtectionOnGadgetHealOfAllySecondsSinceLastGrant: 9.99).
			self
				assert: (activation reficereProtectionOnGadgetHealOfAllySecondsSinceLastGrant: 10)
				equals: protection ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testNakedCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.marksmanRifle.ClassicM44Carbine' 'naked' 5) #('weapon.marksmanRifle.named.Commando' 'weapon.marksmanRifle.named.Commando.talent' 8)).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: (catalog typeAt: id) slotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id expiry |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			encounter
				recordEnemyHitFrom: id
				targetHasArmor: true
				at: 0.
			encounter
				recordEnemyHitFrom: 'other'
				targetHasArmor: false
				at: 1.
			encounter
				recordEnemyHitFrom: id
				targetHasArmor: nil
				at: 1.
			self assert: (encounter headshotDamageBonusAt: 1) equals: 0.
			encounter
				recordEnemyHitFrom: id
				targetHasArmor: false
				at: 2.
			self assert: (encounter headshotDamageBonusAt: 2) equals: 0.50.
			expiry := 2 + spec third.
			self assert: (encounter headshotDamageBonusAt: expiry - 0.01) equals: 0.50.
			self assert: (encounter headshotDamageBonusAt: expiry) equals: 0.
			encounter
				recordEnemyHitFrom: id
				targetHasArmor: false
				at: expiry + 1.
			self assert: (encounter headshotDamageBonusAt: expiry + 1) equals: 0.50 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testNamedFixedAndExoticMinorAttributesSurviveInventoryRestart [
	| owner rows named exotic |
	self startInventory.
	owner := 'variant-attribute-restart'.
	service
		grantItem: 'mop'
		type: 'weapon.workbook.theMop'
		values: {'weaponDamage' -> 0.1} asDictionary
		forVerifiedUser: owner.
	service
		grantItem: 'cap'
		type: 'weapon.launch.capacitor'
		values: {'weaponDamage' -> 0.12.
				'damageToArmor' -> 0.10.
				'minorAttributeIdentifier' -> 'weapon.minor.reloadSpeed'.
				'minorAttributeValue' -> 0.11} asDictionary
		forVerifiedUser: owner.
	service stop.
	service := nil.
	self startInventory.
	rows := service
			rowsForVerifiedUser: owner
			offset: 0
			limit: 32.
	named := rows detect: [ :row | row itemIdentifier = 'mop' ].
	exotic := rows detect: [ :row | row itemIdentifier = 'cap' ].
	self assert: named comparisonStats last value equals: 0.10.
	self
		assert: exotic comparisonStats last statIdentifier
		equals: 'weapon.minor.reloadSpeed'.
	self assert: exotic comparisonStats last value equals: 0.11
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testNamedFixedMinorGlovesKeepTypedRollsWithoutModSockets [
	| catalog cases path store basic |
	catalog := CIGameItemTypes buildCatalog.
	basic := (catalog attributeCatalogue definitionsIn: #gearMinor) collect: #id.
	cases := #(#('gear.gloves.named.EaglesGrasp' 'gear.minor.weaponHandling' 0.15 0.10) #('gear.gloves.named.FirmHandshake' 'gear.minor.statusEffects' 0.16 0.10) #('gear.gloves.named.Deathgrips' 'gear.named.deathgrips.armorOnKill' 0.10 50000) #('gear.gloves.named.ContractorsGloves' 'gear.named.contractorsGloves.damageToArmor' 0.08 0.10) #('gear.gloves.named.MotherlyLove' 'gear.named.motherlyLove.gadgetHealth' 0.25 1) #('gear.kneepads.named.FoxsPrayer' 'gear.named.foxsPrayer.damageToTargetsOutOfCover' 0.08 0.10) #('gear.kneepads.named.EmperorsGuard' 'gear.named.emperorsGuard.armorRegenerationPercent' 0.01 1) #('gear.kneepads.named.Grease' 'gear.minor.statusEffects' 0.16 1) #('gear.kneepads.named.Cloak' 'gear.named.cloak.reducedThreat' 0.50 0.15)).
	path := (directory / 'fixed-minor-gloves.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	cases
		do: [ :spec | 
			| type layout slots values item |
			type := catalog typeAt: spec first.
			layout := (type magritteDescription children
					detect: [ :description | description label = 'Generation layout' ])
					read: type.
			slots := (layout magritteDescription children
					detect: [ :description | description label = 'Attribute slots' ])
					read: layout.
			self assert: (slots collect: #role) equals: #(core minor minor).
			(spec first = 'gear.kneepads.named.Cloak'
				or: [ #('gear.kneepads.named.EmperorsGuard' 'gear.kneepads.named.Grease')
						includes: spec first ])
				ifTrue: [ self assert: slots first fixedValue equals: spec fourth ].
			self assert: slots second fixedValue equals: spec third.
			self assert: slots second eligibleAttributeIds equals: {spec second}.
			self
				assert: slots third eligibleAttributeIds asSet
				equals: (spec first = 'gear.kneepads.named.Grease'
						ifTrue: [ basic asSet ]
						ifFalse: [ (basic reject: [ :id | id = spec second ]) asSet ]).
			self assert: slots third minimum isNil.
			self assert: layout hasModSocketLayout.
			self assertEmpty: layout modSockets.
			self assertEmpty: (catalog modCatalogue socketsFor: type id).
			values := {'core' -> spec fourth.
					'minor2'
						-> (CIGearAttributeRoll attribute: 'gear.minor.criticalHitChance' value: 0.05)}
					asDictionary.
			spec first = 'gear.kneepads.named.Grease'
				ifFalse: [ self
						should: [ layout
								completeValues: (values copy
										at: 'minor2'
											put: (CIGearAttributeRoll attribute: spec second value: spec third);
										yourself) ]
						raise: Error ].
			item := store
					grantItem: type id
					type: type id
					values: values
					from: catalog
					forOwner: 'gloves-owner'.
			self
				assert: (item rolledAttributes collect: #value)
				equals: {spec third.
						0.05}.
			self assert: item rolledAttributes first valueFormat equals: 'signedPercent'.
			self assertEmpty: item modSlots ].
	cases
		do: [ :spec | 
			| restored pinned |
			restored := ((CIInventorySnapshotStore at: path)
					allRowsForOwner: 'gloves-owner')
					detect: [ :item | item itemIdentifier = spec first ].
			pinned := (restored magritteDescription children
					detect: [ :description | description label = 'Generation layout' ])
					read: restored.
			self assert: pinned hasModSocketLayout.
			self assertEmpty: pinned modSockets.
			self assert: pinned slots second fixedValue equals: spec third.
			self
				assert: (restored rolledAttributes collect: #value)
				equals: {spec third.
						0.05} ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testNamedFixedMinorMasksKeepTypedRollsAndModSocket [
	| catalog cases path store basic |
	catalog := CIGameItemTypes buildCatalog.
	basic := (catalog attributeCatalogue definitionsIn: #gearMinor) collect: #id.
	cases := #(#('gear.mask.named.Nightwatcher' 'gear.named.nightwatcher.scannerPulseHaste' 1 50000) #('gear.mask.named.Visionario' 'gear.named.visionario.optimalRange' 0.50 0.10) #('gear.mask.named.TheHollowMan' 'gear.named.theHollowMan.damageToHealth' 0.14 50000)).
	path := (directory / 'fixed-minor-masks.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	cases
		do: [ :spec | 
			| type layout slots values item |
			type := catalog typeAt: spec first.
			layout := (type magritteDescription children
					detect: [ :description | description label = 'Generation layout' ])
					read: type.
			slots := (layout magritteDescription children
					detect: [ :description | description label = 'Attribute slots' ])
					read: layout.
			self assert: (slots collect: #role) equals: #(core minor minor).
			self assert: slots second fixedValue equals: spec third.
			self assert: slots second eligibleAttributeIds equals: {spec second}.
			self assert: slots third eligibleAttributeIds asSet equals: basic asSet.
			self assert: slots third minimum isNil.
			self assert: layout hasModSocketLayout.
			self assert: layout modSockets first class equals: CIItemSocket.
			self assert: (layout modSockets collect: #id) equals: #('gearMod1').
			self assert: (catalog modCatalogue socketsFor: type id) size equals: 1.
			values := {'core' -> spec fourth.
					'minor2'
						-> (CIGearAttributeRoll attribute: 'gear.minor.criticalHitChance' value: 0.05)}
					asDictionary.
			self
				should: [ layout
						completeValues: (values copy
								at: 'minor2'
									put: (CIGearAttributeRoll attribute: spec second value: spec third);
								yourself) ]
				raise: Error.
			item := store
					grantItem: type id
					type: type id
					values: values
					from: catalog
					forOwner: 'masks-owner'.
			self
				assert: (item rolledAttributes collect: #value)
				equals: {spec third.
						0.05}.
			self assert: item rolledAttributes first valueFormat equals: 'signedPercent'.
			self assert: item modSlots size equals: 1 ].
	cases
		do: [ :spec | 
			| restored pinned |
			restored := ((CIInventorySnapshotStore at: path)
					allRowsForOwner: 'masks-owner')
					detect: [ :item | item itemIdentifier = spec first ].
			pinned := (restored magritteDescription children
					detect: [ :description | description label = 'Generation layout' ])
					read: restored.
			self assert: pinned hasModSocketLayout.
			self assert: (pinned modSockets collect: #id) equals: #('gearMod1').
			self assert: pinned slots second fixedValue equals: spec third.
			self
				assert: (restored rolledAttributes collect: #value)
				equals: {spec third.
						0.05} ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testNamedGearArmorAndRepairAfterReload [
	| catalog runner store lookup ids encounter cloud |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	store := CIInventoryReadStore new.
	ids := #('gear.chest.exotic.TardigradeArmorSystem' 'gear.gloves.exotic.ExodusGloves' 'gear.mask.exotic.Catharsis' 'gear.chest.exotic.RidgewaysPride').
	self startInventory.
	ids
		do: [ :id | 
			| type item |
			type := catalog typeAt: id.
			item := store
					grantItem: id
					type: id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id.
			self assert: item talentIdentifier equals: type fixedTalent id.
			item equippedSlotIdentifier: item gearSlotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	lookup := [ :index :mode | 
		service
			gearTalentEncounterFor: (ids at: index)
			forVerifiedUser: (ids at: index)
			mode: mode ].
	#(#(pve 80 10 45) #(pvp 30 5 30))
		do: [ :profile | 
			| grant cooldown |
			encounter := lookup value: 1 value: profile first.
			cooldown := profile fourth.
			self
				assertEmpty: (encounter
						recordAblativeArmorBreakFor: nil
						wearerArmor: 100
						at: 0).
			grant := encounter
					recordAblativeArmorBreakFor: 'owner'
					wearerArmor: 100
					at: 0.
			self assert: (grant at: #recipient) equals: 'owner'.
			self assert: (grant at: #bonusArmor) closeTo: profile second.
			self assert: (grant at: #durationSeconds) equals: profile third.
			grant := encounter
					recordAblativeArmorBreakFor: 'ally'
					wearerArmor: 100
					at: 1.
			self assert: (grant at: #recipient) equals: 'ally'.
			encounter recordAblativeEnemyKillWithSpecializationWeapon: false at: 2.
			self
				assertEmpty: (encounter
						recordAblativeArmorBreakFor: 'owner'
						wearerArmor: 100
						at: cooldown - 0.01).
			self
				assert: ((encounter
						recordAblativeArmorBreakFor: 'owner'
						wearerArmor: 100
						at: cooldown) at: #bonusArmor)
				closeTo: profile second.
			self
				assertEmpty: (encounter
						recordAblativeArmorBreakFor: 'ally'
						wearerArmor: 100
						at: cooldown).
			encounter recordAblativeEnemyKillWithSpecializationWeapon: true at: cooldown.
			self
				deny: (encounter
						recordAblativeArmorBreakFor: 'owner'
						wearerArmor: 100
						at: cooldown) isEmpty.
			self
				deny: (encounter
						recordAblativeArmorBreakFor: 'ally'
						wearerArmor: 100
						at: cooldown) isEmpty ].

	#(#(pve 3 40) #(pvp 5 35))
		do: [ :profile | 
			| effects cooldown |
			encounter := lookup value: 2 value: profile first.
			cooldown := profile third.
			effects := encounter recordSmokeScreenWearerArmorBreakAt: 0.
			self assert: (effects at: #effect) equals: #smokeBomb.
			self assert: (effects at: #placement) equals: #wearerFeet.
			self assert: (effects at: #durationSeconds) equals: profile second.
			profile first = #pve
				ifTrue: [ self assert: (effects at: #concealsFrom) equals: #enemies ]
				ifFalse: [ self assert: (effects at: #pulseResistance) equals: 1.
					self assert: (effects at: #hideNameplate).
					self deny: (effects includesKey: #concealsFrom) ].
			self
				assertEmpty: (encounter recordSmokeScreenWearerArmorBreakAt: cooldown - 0.01).
			self deny: (encounter recordSmokeScreenWearerArmorBreakAt: cooldown) isEmpty ].

	encounter := lookup value: 3 value: #pve.
	self assertEmpty: (encounter recordViciousCycleDamageTaken: 0 at: 0).
	self assert: encounter viciousCycleWeaponDamageBonus equals: 0.
	1
		to: 30
		do: [ :count | self assertEmpty: (encounter recordViciousCycleDamageTaken: 1 at: count) ].
	self assert: encounter viciousCycleWeaponDamageBonus closeTo: 0.45.
	cloud := encounter recordViciousCycleDamageTaken: 1 at: 31.
	self assert: (cloud at: #purgesStatusEffects).
	self assert: (cloud at: #healingCloudMaxArmorFraction) equals: 0.05.
	self assert: (cloud at: #healingCloudDurationSeconds) equals: 10.
	self assert: (cloud at: #healingCloudRecipients) equals: #alliesInCloud.
	self assert: encounter viciousCycleWeaponDamageBonus equals: 0.
	self assertEmpty: (encounter recordViciousCycleDamageTaken: 1 at: 32).
	self assert: encounter viciousCycleWeaponDamageBonus closeTo: 0.015.

	#(#(pve 15 #(0.03 0.06 0.12 0.24 0.48)) #(pvp 12 #(0.02 0.04 0.08 0.16 0.32)))
		do: [ :profile | 
			| radius status |
			encounter := lookup value: 4 value: profile first.
			radius := profile second.
			self
				assert: (encounter
						bleedingEdgeStatusOnEnemyWeaponHit: 'enemy'
						distanceMetres: radius + 0.01) isNil.
			status := encounter
					bleedingEdgeStatusOnEnemyWeaponHit: 'enemy'
					distanceMetres: radius.
			self assert: status statusIdentifier equals: #bleed.
			self assert: status targetIdentifier equals: 'enemy'.
			self assert: status durationSeconds isNil.
			self
				assert: (encounter
						bleedingEdgeRepairArmorFractionPerSecondForBleedingEnemyDistances: {radius + 0.01})
				equals: 0.
			profile third
				withIndexDo: [ :expected :count | 
					self
						assert: (encounter
								bleedingEdgeRepairArmorFractionPerSecondForBleedingEnemyDistances: (Array new: count withAll: radius))
						closeTo: expected ].
			self
				assert: (encounter
						bleedingEdgeRepairArmorFractionPerSecondForBleedingEnemyDistances: (Array new: 6 withAll: radius))
						isNil ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testNamedGearFinalTalentsAfterReload [
	| catalog runner store lookup ids encounter talent |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	store := CIInventoryReadStore new.
	ids := #('gear.mask.exotic.Catalyst' 'gear.backpack.exotic.HarrierPride' 'gear.mask.exotic.Tinkerer').
	self startInventory.
	ids
		do: [ :id | 
			| type item |
			type := catalog typeAt: id.
			item := store
					grantItem: id
					type: id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id.
			self assert: item talentIdentifier equals: type fixedTalent id.
			item equippedSlotIdentifier: item gearSlotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	lookup := [ :index :mode | 
		service
			gearTalentEncounterFor: (ids at: index)
			forVerifiedUser: (ids at: index)
			mode: mode ].

	encounter := lookup value: 1 value: #pve.
	self
		assert: (encounter
				recordChemicalAgentSecondAt: 0
				enemiesAtDistancesWithStatuses: #(#(25 #(shock)) #(25.01 #(burn)) #(10 #(foam)))
				wearerStatuses: #(bleed))
		equals: 3.
	self
		assert: (encounter
				recordChemicalAgentSecondAt: 0
				enemiesAtDistancesWithStatuses: #()
				wearerStatuses: #(bleed))
		equals: 3.
	self
		assert: (encounter recordChemicalAgentKillWithStatuses: #(burn) at: 0) isEmpty.
	1
		to: 6
		do: [ :second | 
			encounter
				recordChemicalAgentSecondAt: second
				enemiesAtDistancesWithStatuses: #(#(25 #(shock)))
				wearerStatuses: #(bleed) ].
	self
		assert: ((encounter chemicalAgentBonusesAt: 6) at: #weaponDamage)
		closeTo: 0.24.
	self
		assert: ((encounter chemicalAgentBonusesAt: 6) at: #statusEffects)
		closeTo: 0.24.
	self
		assert: (encounter recordChemicalAgentKillWithStatuses: #(foam) at: 6) isEmpty.
	self
		assert: ((encounter recordChemicalAgentKillWithStatuses: #(burn) at: 6) at: #bonusArmor)
		closeTo: 0.25.
	self
		assert: ((encounter chemicalAgentBonusesAt: 10.99) at: #reloadSpeed)
		closeTo: 0.20.
	self
		assert: ((encounter chemicalAgentBonusesAt: 11) at: #reloadSpeed)
		equals: 0.
	self
		assert: (encounter
				recordChemicalAgentSecondAt: 11
				enemiesAtDistancesWithStatuses: #()
				wearerStatuses: #())
		equals: 12.
	self
		assert: (encounter
				recordChemicalAgentSecondAt: 15
				enemiesAtDistancesWithStatuses: #()
				wearerStatuses: #())
		equals: 12.
	self
		assert: (encounter
				recordChemicalAgentSecondAt: 16
				enemiesAtDistancesWithStatuses: #()
				wearerStatuses: #())
		equals: 11.
	self
		assert: (encounter
				recordChemicalAgentSecondAt: 17
				enemiesAtDistancesWithStatuses: #()
				wearerStatuses: #())
		equals: 10.
	self
		assert: (encounter
				recordChemicalAgentSecondAt: 17
				enemiesAtDistancesWithStatuses: #()
				wearerStatuses: #())
		equals: 10.
	self
		assert: (encounter
				recordChemicalAgentSecondAt: 18
				enemiesAtDistancesWithStatuses: #(#(25 #()))
				wearerStatuses: #())
		equals: 10.
	19
		to: 23
		do: [ :second | 
			self
				assert: (encounter
						recordChemicalAgentSecondAt: second
						enemiesAtDistancesWithStatuses: #(#(25.01 #(burn)))
						wearerStatuses: #())
				equals: 10 ].
	24
		to: 34
		do: [ :second | 
			self
				assert: (encounter
						recordChemicalAgentSecondAt: second
						enemiesAtDistancesWithStatuses: #()
						wearerStatuses: #())
				equals: (33 - second max: 0) ].
	self
		assert: ((encounter chemicalAgentBonusesAt: 34) at: #weaponDamage)
		equals: 0.
	self
		assert: ((encounter chemicalAgentBonusesAt: 34) at: #statusEffects)
		equals: 0.
	self assert: (encounter chemicalAgentMaintainsAimWithStatuses: #(burn)).
	self deny: (encounter chemicalAgentMaintainsAimWithStatuses: #(shock)).
	encounter := lookup value: 1 value: #pvp.
	0
		to: 3
		do: [ :second | 
			encounter
				recordChemicalAgentSecondAt: second
				enemiesAtDistancesWithStatuses: #(#(25 #(shock)))
				wearerStatuses: #(bleed) ].
	self
		assert: ((encounter chemicalAgentBonusesAt: 3) at: #weaponDamage)
		closeTo: 0.144.
	self
		assert: ((encounter chemicalAgentBonusesAt: 3) at: #statusEffects)
		closeTo: 0.096.
	self
		assert: ((encounter recordChemicalAgentKillWithStatuses: #(shock) at: 3) at: #bonusArmor)
		closeTo: 0.20.
	self
		assert: ((encounter chemicalAgentBonusesAt: 6.99) at: #reloadSpeed)
		closeTo: 0.20.
	self assert: ((encounter chemicalAgentBonusesAt: 7) at: #reloadSpeed) equals: 0.

	encounter := lookup value: 2 value: #pve.
	2
		timesRepeat: [ encounter recordHarrierPrideEvent: #enemyHit.
			encounter recordHarrierPrideEvent: #hitTaken ].
	self assert: (encounter harrierPrideBonuses at: #weaponDamage) equals: 0.
	self assert: (encounter harrierPrideBonuses at: #damageResistance) equals: 0.
	encounter recordHarrierPrideEvent: #enemyHit.
	encounter recordHarrierPrideEvent: #hitTaken.
	77 timesRepeat: [ encounter recordHarrierPrideEvent: #enemyKill ].
	self deny: encounter recordHarrierPrideStacksCleared.
	self
		assert: (encounter harrierPrideBonuses at: #thresholdDamageResistance)
		equals: 0.
	encounter recordHarrierPrideEvent: #enemyKill.
	self assert: (encounter harrierPrideBonuses at: #weaponDamage) closeTo: 0.395.
	self
		assert: (encounter harrierPrideBonuses at: #damageResistance)
		closeTo: 0.005.
	self
		assert: (encounter harrierPrideBonuses at: #thresholdDamageResistance)
		closeTo: 0.395.
	self
		assert: (encounter harrierPrideBonuses at: #thresholdWeaponDamage)
		closeTo: 0.005.
	self assert: encounter recordHarrierPrideStacksCleared.
	self deny: encounter recordHarrierPrideStacksCleared.
	self assert: (encounter harrierPrideBonuses at: #weaponDamage) equals: 0.
	self assert: (encounter harrierPrideBonuses at: #damageResistance) equals: 0.
	self
		assert: (encounter harrierPrideBonuses at: #thresholdWeaponDamage)
		closeTo: 0.005.
	self
		assert: (encounter harrierPrideBonuses at: #thresholdDamageResistance)
		closeTo: 0.395.
	237 timesRepeat: [ encounter recordHarrierPrideEvent: #hitTaken ].
	self
		assert: (encounter harrierPrideBonuses at: #damageResistance)
		closeTo: 0.395.
	self
		assert: (encounter harrierPrideBonuses at: #thresholdDamageResistance)
		closeTo: 0.395.
	encounter recordHarrierPrideEvent: #enemyKill.
	self
		assert: (encounter harrierPrideBonuses at: #thresholdWeaponDamage)
		closeTo: 0.395.
	self
		assert: (encounter harrierPrideBonuses at: #thresholdDamageResistance)
		closeTo: 0.005.
	self assert: encounter recordHarrierPrideStacksCleared.
	self
		assert: (encounter harrierPrideBonuses at: #thresholdWeaponDamage)
		closeTo: 0.395.
	encounter := lookup value: 2 value: #pve.
	self assert: (encounter harrierPrideBonuses at: #weaponDamage) equals: 0.
	self
		assert: (encounter harrierPrideBonuses at: #thresholdWeaponDamage)
		equals: 0.

	encounter := lookup value: 3 value: #pve.
	talent := catalog talentAt: 'ranger'.
	self
		assert: (encounter
				abridgedTalentFromSecondary: talent
				weaponType: #rifle
				kind: #standard
				toPrimaryWeaponType: #rifle
				kind: #standard
				requiresWeaponSwap: false)
		identicalTo: talent.
	self
		assert: (encounter
				abridgedTalentFromSecondary: talent
				weaponType: #rifle
				kind: #standard
				toPrimaryWeaponType: #shotgun
				kind: #standard
				requiresWeaponSwap: false) isNil.
	self
		assert: (encounter
				abridgedTalentFromSecondary: talent
				weaponType: #rifle
				kind: #named
				toPrimaryWeaponType: #rifle
				kind: #standard
				requiresWeaponSwap: false) isNil.
	self
		assert: (encounter
				abridgedTalentFromSecondary: talent
				weaponType: #rifle
				kind: #standard
				toPrimaryWeaponType: #rifle
				kind: #exotic
				requiresWeaponSwap: false) isNil.
	self
		assert: (encounter
				abridgedTalentFromSecondary: talent
				weaponType: #rifle
				kind: #standard
				toPrimaryWeaponType: #rifle
				kind: #standard
				requiresWeaponSwap: true) isNil
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testNamedGearGrenadesAndStatusesAfterReload [
	| catalog runner store lookup ids encounter effects |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	store := CIInventoryReadStore new.
	ids := #('gear.chest.exotic.Collector' 'gear.backpack.named.FestiveDelivery' 'gear.gloves.exotic.BloodyKnuckles' 'gear.mask.exotic.Vile').
	self startInventory.
	ids
		do: [ :id | 
			| type item |
			type := catalog typeAt: id.
			item := store
					grantItem: id
					type: id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id.
			self assert: item talentIdentifier equals: type fixedTalent id.
			item equippedSlotIdentifier: item gearSlotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	lookup := [ :index :mode | 
		service
			gearTalentEncounterFor: (ids at: index)
			forVerifiedUser: (ids at: index)
			mode: mode ].

	encounter := lookup value: 1 value: #pve.
	effects := encounter hoarderGrenadeBonusesForExtraEnemyCount: 2.
	self assert: (effects at: #capacityBonus) equals: 3.
	self assert: (effects at: #radiusMultiplier) closeTo: 1.50.
	self assert: (effects at: #damageMultiplier) closeTo: 1.85.
	self
		assert: (encounter hoarderGrenadesRegeneratedForInventoryCount: 2 at: 0)
		equals: 0.
	self
		assert: (encounter hoarderGrenadesRegeneratedForInventoryCount: 0 at: 1)
		equals: 0.
	self
		assert: (encounter hoarderGrenadesRegeneratedForInventoryCount: 0 at: 30.99)
		equals: 0.
	self
		assert: (encounter hoarderGrenadesRegeneratedForInventoryCount: 0 at: 31)
		equals: 1.
	self
		assert: (encounter hoarderGrenadesRegeneratedForInventoryCount: 1 at: 31)
		equals: 0.
	self
		assert: (encounter hoarderGrenadesRegeneratedForInventoryCount: 1 at: 61)
		equals: 1.
	self
		assert: (encounter hoarderGrenadesRegeneratedForInventoryCount: 2 at: 62)
		equals: 0.
	self
		assert: (encounter hoarderGrenadesRegeneratedForInventoryCount: 1 at: 92)
		equals: 0.

	#(#(pve 20) #(pvp 10))
		do: [ :profile | 
			| radius targets |
			encounter := lookup value: 2 value: profile first.
			radius := profile second.
			self
				assert: (encounter fireworksShowGrenadeFor: #concussionGrenade)
				equals: #festiveGrenade.
			self
				assert: (encounter fireworksShowGrenadeFor: #otherGrenade)
				equals: #otherGrenade.
			targets := {'original' -> 0.
					'outside' -> (radius + 0.01).
					'first' -> radius.
					'first' -> 0.
					'second' -> 1.
					'third' -> 1}.
			self
				assertEmpty: (encounter
						fireworksShowExplosionsOnGrenade: #otherGrenade
						hitEnemy: 'original'
						orderedOtherEnemiesAtDistances: targets).
			effects := encounter
					fireworksShowExplosionsOnGrenade: #festiveGrenade
					hitEnemy: 'original'
					orderedOtherEnemiesAtDistances: targets.
			self assert: (effects at: #otherEnemyIdentifiers) equals: #('first' 'second').
			profile first = #pvp
				ifTrue: [ self assert: (effects at: #explosionDamageFraction) equals: 0.15 ]
				ifFalse: [ self deny: (effects includesKey: #explosionDamageFraction) ] ].

	#(#(pve 0.25 1.0 20 60 meleeDamageToEnemy) #(pvp 0.20 0.60 10 40 meleeHitOnEnemy))
		do: [ :profile | 
			| expiry available |
			encounter := lookup value: 3 value: profile first.
			expiry := profile fourth + 1.
			available := expiry + profile fifth.
			self deny: (encounter recordOverTheTopEvent: #other at: 0).
			self assert: (encounter recordOverTheTopEvent: #grenadeDamageToEnemy at: 1).
			self
				assert: (encounter totalWeaponDamageBonusAt: expiry - 0.01)
				closeTo: profile second.
			self
				assert: (encounter overTheTopMeleeDamageBonusAt: expiry - 0.01)
				closeTo: profile third.
			self assert: (encounter totalWeaponDamageBonusAt: expiry) equals: 0.
			self
				deny: (encounter recordOverTheTopEvent: #grenadeDamageToEnemy at: available - 0.01).
			self
				assert: (encounter recordOverTheTopEvent: #grenadeDamageToEnemy at: available).
			expiry := available + profile fourth.
			self deny: (encounter recordOverTheTopEvent: profile sixth at: expiry).
			self assert: (encounter recordOverTheTopEvent: #meleeHitOnEnemy at: expiry).
			self
				assert: (encounter totalWeaponDamageBonusAt: expiry)
				closeTo: profile second ].

	encounter := lookup value: 4 value: #pve.
	self
		assertEmpty: (encounter
				toxicDeliveryDebuffOnStatusAppliedTo: nil
				concussionGrenadeDamage: 100).
	#(0 100 201)
		do: [ :damage | 
			effects := encounter
					toxicDeliveryDebuffOnStatusAppliedTo: 'enemy'
					concussionGrenadeDamage: damage.
			self
				assert: effects
				equals: {#targetIdentifier -> 'enemy'.
						#durationSeconds -> 10.
						#baseTotalDamage -> (damage / 2).
						#scalesWithStatusEffects -> true} asDictionary ].
	self
		should: [ encounter
				toxicDeliveryDebuffOnStatusAppliedTo: 'enemy'
				concussionGrenadeDamage: -1 ]
		raise: Error
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testNamedGearLayoutsEnforceFixedRollsExclusionsAndSocketCounts [
	| catalog type layout path store owner punch chill missing roll snapshot description socket |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'gear.mask.named.PunchDrunk'.
	description := type magritteDescription children
			detect: [ :field | field label = 'Generation layout' ].
	layout := description read: type.
	description := layout magritteDescription children
			detect: [ :field | field label = 'Gear mod sockets' ].
	socket := (description read: layout) first.
	self assert: layout modSockets size equals: 1.
	self assert: socket interface equals: #gearMod.
	self
		assert: (catalog modCatalogue socketAt: socket id forItem: type id)
		identicalTo: socket.
	self assert: layout slots third minimum isNil.
	self assert: (layout slots collect: #id) equals: #('core' 'minor1' 'minor2').
	self assert: layout slots second fixedValue equals: 0.20.
	self
		deny: (layout slots third eligibleAttributeIds includes: 'gear.minor.headshotDamage').
	self assert: (type sourceInformation at: #acquisition) equals: 'LZ'.
	path := (directory / 'named-gear.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	owner := 'named-layout-owner'.
	missing := Dictionary new
			at: 'core' put: 0.10;
			yourself.
	self
		should: [ store
				grantItem: 'missing'
				type: type id
				values: missing
				from: catalog
				forOwner: owner ]
		raise: Error.
	roll := CIGearAttributeRoll attribute: 'gear.minor.headshotDamage' value: 0.05.
	self
		should: [ store
				grantItem: 'excluded'
				type: type id
				values: (missing copy
						at: 'minor2' put: roll;
						yourself)
				from: catalog
				forOwner: owner ]
		raise: Error.
	roll := CIGearAttributeRoll
			attribute: 'gear.minor.criticalHitChance'
			value: 0.07.
	self
		should: [ store
				grantItem: 'over-cap'
				type: type id
				values: (missing copy
						at: 'minor2' put: roll;
						yourself)
				from: catalog
				forOwner: owner ]
		raise: Error.
	self assertEmpty: (store allRowsForOwner: owner).
	roll := CIGearAttributeRoll
			attribute: 'gear.minor.criticalHitChance'
			value: 0.06.
	punch := store
			grantItem: 'punch'
			type: type id
			values: (missing copy
					at: 'minor2' put: roll;
					yourself)
			from: catalog
			forOwner: owner.
	self assert: punch rolledAttributes first value equals: 0.20.
	self assert: punch rolledAttributes second value equals: 0.06.
	self assert: (punch modSlots collect: #slotIdentifier) equals: #('gearMod1').
	chill := store
			grantItem: 'chill'
			type: 'gear.mask.named.ChillOut'
			values: (Dictionary new
					at: 'core' put: 170000;
					at: 'minor1' put: roll;
					yourself)
			from: catalog
			forOwner: owner.
	self assert: chill rolledAttributes size equals: 1.
	self
		assert: (chill modSlots collect: #slotIdentifier)
		equals: #('gearMod1' 'gearMod2').
	store
		grantGearMod: 'punch-mod'
		definition: 'gearMod.criticalHitChance'
		tier: 2
		value: 0.04
		from: catalog
		forOwner: owner.
	store
		installMod: 'punch-mod'
		on: 'punch'
		socket: socket id
		from: catalog
		forOwner: owner.
	snapshot := (CIInventorySnapshotStore at: path) allRowsForOwner: owner.
	self
		assert: snapshot first modSlots first equippedModIdentifier
		equals: 'punch-mod'.
	description := snapshot first magritteDescription children
			detect: [ :field | field label = 'Generation layout' ].
	self
		assert: ((description read: snapshot first) modSockets collect: #id)
		equals: #('gearMod1').
	self
		assert: (snapshot first rolledAttributes collect: #generationSlotIdentifier)
		equals: #('minor1' 'minor2').
	self
		assert: snapshot second primaryAttribute generationSlotIdentifier
		equals: 'core'
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testNamedGearMovementAfterReload [
	| catalog runner store lookup ids encounter effects |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	store := CIInventoryReadStore new.
	ids := #('gear.kneepads.exotic.SawyersKneepads' 'gear.kneepads.exotic.AcostaKneepads' 'gear.kneepads.exotic.NinjaBikeMessengerKneepads' 'gear.kneepads.named.SnowMachine').
	self startInventory.
	ids
		do: [ :id | 
			| type item |
			type := catalog typeAt: id.
			item := store
					grantItem: id
					type: id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id.
			self assert: item talentIdentifier equals: type fixedTalent id.
			item equippedSlotIdentifier: item gearSlotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	lookup := [ :index :mode | 
		service
			gearTalentEncounterFor: (ids at: index)
			forVerifiedUser: (ids at: index)
			mode: mode ].

	encounter := lookup value: 1 value: #pve.
	self
		assert: (encounter sawyerPreventsExplosionStaggerFromMorozovaMortar: false).
	self deny: (encounter sawyerPreventsExplosionStaggerFromMorozovaMortar: true).
	encounter recordNamedGearStationary: true at: 0.
	self assert: (encounter totalWeaponDamageBonusAt: 0.99) equals: 0.
	self assert: (encounter totalWeaponDamageBonusAt: 1) closeTo: 0.03.
	self assert: (encounter totalWeaponDamageBonusAt: 10) closeTo: 0.30.
	self assert: (encounter totalWeaponDamageBonusAt: 11) closeTo: 0.30.
	encounter recordNamedGearStationary: false at: 11.
	self assert: (encounter totalWeaponDamageBonusAt: 20.99) closeTo: 0.30.
	self assert: (encounter totalWeaponDamageBonusAt: 21) equals: 0.
	encounter recordNamedGearStationary: true at: 21.
	self assert: (encounter totalWeaponDamageBonusAt: 22) closeTo: 0.03.

	encounter := lookup value: 2 value: #pve.
	self
		assert: encounter escapePlanStatusMovementImpairmentPenaltyMultiplier
		equals: 0.5.
	encounter recordEscapePlanEvent: #vault at: 0.
	self assert: (encounter escapePlanMovementSpeedBonusAt: 2.99) closeTo: 0.10.
	self assert: (encounter escapePlanMovementSpeedBonusAt: 3) equals: 0.
	encounter recordNamedGearStationary: true at: 3.
	encounter recordEscapePlanEvent: #statusApplied at: 7.
	self assert: (encounter escapePlanMovementSpeedBonusAt: 7.99) closeTo: 0.10.
	self assert: (encounter escapePlanMovementSpeedBonusAt: 8) closeTo: 0.20.
	self assert: (encounter escapePlanMovementSpeedBonusAt: 13) equals: 0.
	encounter := lookup value: 2 value: #pvp.
	self
		assert: encounter escapePlanStatusMovementImpairmentPenaltyMultiplier
		closeTo: 0.70.
	self assert: (encounter escapePlanMovementSpeedBonusAt: 0) closeTo: 0.06.
	encounter recordEscapePlanEvent: #vault at: 1.
	self assert: (encounter escapePlanMovementSpeedBonusAt: 1) closeTo: 0.06.

	encounter := lookup value: 3 value: #pve.
	self
		assertEmpty: (encounter parkourEffectsOnCompletedMove: #walk drawnWeapon: 'rifle').
	#(vault coverToCover)
		do: [ :move | 
			effects := encounter parkourEffectsOnCompletedMove: move drawnWeapon: 'rifle'.
			self assert: (effects at: #reloadWeaponIdentifier) equals: 'rifle'.
			self assert: (effects at: #reloadViaParkour).
			self assert: (effects at: #bonusArmorFraction) closeTo: 0.25.
			self assert: (effects at: #durationSeconds) equals: 5 ].

	self assertEmpty: (encounter flurryEffectOnStatusAppliedTo: 'enemy').
	encounter := lookup value: 4 value: #pve.
	self assertEmpty: (encounter flurryEffectOnStatusAppliedTo: nil).
	#('enemy' 'other-enemy' 'enemy')
		do: [ :target | 
			self
				assert: (encounter flurryEffectOnStatusAppliedTo: target)
				equals: {#effect -> #snowfall.
						#targetIdentifier -> target} asDictionary ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testNamedGearPassivesAfterReload [
	| catalog runner store lookup encounter ids |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	store := CIInventoryReadStore new.
	ids := #('gear.mask.exotic.CoyotesMask' 'gear.chest.exotic.Beacon' 'gear.mask.exotic.Investor' 'gear.chest.exotic.Provocator' 'gear.gloves.exotic.RuggedGauntlets' 'gear.kneepads.exotic.NursesKneepads').
	self startInventory.
	ids
		do: [ :id | 
			| type values item |
			type := catalog typeAt: id.
			values := runner
					generationValuesFor: type generationLayout
					layoutBoundary: #maximum.
			id = ids third
				ifTrue: [ values
						at: 'minor1'
						put: (CIGearAttributeRoll attribute: 'gear.minor.criticalHitChance' value: 0.05).
					values
						at: 'minor2'
						put: (CIGearAttributeRoll attribute: 'gear.minor.hazardProtection' value: 0.08).
					values
						at: 'minor3'
						put: (CIGearAttributeRoll attribute: 'gear.minor.statusEffects' value: 0.08) ].
			item := store
					grantItem: id
					type: id
					values: values
					from: catalog
					forOwner: id.
			self assert: item talentIdentifier equals: type fixedTalent id.
			service replaceReadRows: {item} forOwner: id.
			self
				should: [ service pveGearTalentEncounterFor: id forVerifiedUser: id ]
				raise: Error.
			item equippedSlotIdentifier: item gearSlotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	lookup := [ :index | 
		service
			pveGearTalentEncounterFor: (ids at: index)
			forVerifiedUser: (ids at: index) ].

	encounter := lookup value: 1.
	self assertEmpty: (encounter packInstinctsBonusesFor: #self).
	encounter recordPackInstinctsEnemyHitAtDistanceMetres: 14.99 at: 1.
	self
		assert: (encounter packInstinctsBonusesFor: #self)
		equals: {#criticalHitDamage -> 0.25} asDictionary.
	encounter recordPackInstinctsEnemyHitAtDistanceMetres: 15 at: 2.
	self
		assert: (encounter packInstinctsBonusesFor: #ally)
		equals: {#criticalHitDamage -> 0.10.
				#criticalHitChance -> 0.10} asDictionary.
	encounter recordPackInstinctsEnemyHitAtDistanceMetres: 25 at: 3.
	self
		assert: (encounter packInstinctsBonusesFor: #self)
		equals: {#criticalHitChance -> 0.25} asDictionary.
	self assertEmpty: (encounter packInstinctsBonusesFor: #enemy).

	encounter := lookup value: 2.
	self
		assert: (encounter
				bondBonusesFor: #self
				allyDistanceMetres: 10
				ownedGadgetDistanceMetres: 10)
		equals: {#criticalHitDamage -> 0.30.
				#gadgetEfficiency -> 0.15.
				#armorRegeneration -> 0.02} asDictionary.
	self
		assert: ((encounter
				bondBonusesFor: #ally
				allyDistanceMetres: 10
				ownedGadgetDistanceMetres: nil) at: #gadgetEfficiency)
		equals: 0.15.
	self
		assert: (encounter
				bondBonusesFor: #self
				allyDistanceMetres: 10.01
				ownedGadgetDistanceMetres: 10)
		equals: {#criticalHitDamage -> 0.15.
				#gadgetEfficiency -> 0.075.
				#armorRegeneration -> 0.01} asDictionary.
	self
		assertEmpty: (encounter
				bondBonusesFor: #ally
				allyDistanceMetres: nil
				ownedGadgetDistanceMetres: 10).
	self
		assertEmpty: (encounter
				bondBonusesFor: #self
				allyDistanceMetres: nil
				ownedGadgetDistanceMetres: 10.01).

	encounter := lookup value: 3.
	self
		assert: encounter slottedBonuses
		equals: {#criticalHitDamage -> 0.10.
				#gadgetEfficiency -> 0.05.
				#armorRegeneration -> 0.01} asDictionary.
	encounter := service
			gearTalentEncounterFor: ids third
			forVerifiedUser: ids third
			mode: #pvp.
	self
		assert: encounter slottedBonuses
		equals: {#criticalHitDamage -> 0.10.
				#gadgetEfficiency -> 0.05.
				#armorRegeneration -> 0.005} asDictionary.

	encounter := lookup value: 4.
	self
		assert: (encounter challengerDamageTakenMultiplierFromEnemy: true distanceMetres: 20)
		equals: 0.75.
	self
		assert: (encounter challengerDamageTakenMultiplierFromEnemy: true distanceMetres: 20.01)
		equals: 1.
	self
		assert: (encounter challengerDamageTakenMultiplierFromEnemy: false distanceMetres: 1)
		equals: 1.

	encounter := lookup value: 5.
	self
		assert: (encounter ironGripRecoilPenaltyMultiplierFor: #hipFire inCover: false)
		equals: 0.50.
	self
		assert: (encounter ironGripRecoilPenaltyMultiplierFor: #blindFire inCover: true)
		equals: 0.50.
	self
		assert: (encounter ironGripRecoilPenaltyMultiplierFor: #blindFire inCover: false)
		equals: 1.
	self
		assert: (encounter ironGripRecoilPenaltyMultiplierFor: #aimed inCover: true)
		equals: 1.

	encounter := lookup value: 6.
	self
		assert: (encounter imperviousHazardProtectionBonusFor: #self distanceMetres: nil)
		equals: 0.40.
	self
		assert: (encounter imperviousHazardProtectionBonusFor: #ally distanceMetres: 10)
		equals: 0.40.
	self
		assert: (encounter imperviousHazardProtectionBonusFor: #ally distanceMetres: 10.01)
		equals: 0.
	self
		assert: (encounter imperviousHazardProtectionBonusFor: #enemy distanceMetres: 1)
		equals: 0.
	encounter := service
			gearTalentEncounterFor: (ids at: 5)
			forVerifiedUser: (ids at: 5)
			mode: #pvp.
	self assert: encounter ironGripWeaponHandlingBonus closeTo: 0.20.
	self
		assert: (encounter ironGripRecoilPenaltyMultiplierFor: #hipFire inCover: false)
		equals: 1.
	encounter := service
			gearTalentEncounterFor: ids sixth
			forVerifiedUser: ids sixth
			mode: #pvp.
	self
		assert: (encounter imperviousHazardProtectionBonusFor: #ally distanceMetres: 30)
		equals: 0.40.
	self
		assert: (encounter imperviousHazardProtectionBonusFor: #ally distanceMetres: 30.01)
		equals: 0
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testNamedGearReferencesPreserveSplitRowsAndExposeSupportedLayouts [
	| catalog reference rows store minor1 minor2 values courier gloves |
	catalog := CIGameItemTypes buildCatalog.
	rows := catalog namedGearReferences.
	self assert: (rows count: [ :each | each kind = #named ]) equals: 65.
	self assert: (rows count: [ :each | each kind = #exotic ]) equals: 32.
	self
		assert: (rows count: [ :each | each itemDefinitionIdentifier notNil ])
		equals: 85.
	reference := catalog namedGearReferenceAt: 'Vile'.
	self assert: (reference fieldAt: #talent) equals: 'Toxic Delivery'.
	self
		assert: (reference evidenceForField: #name)
		equals: 'Gear Named + Exotics!D69'.
	self
		assert: (reference evidenceForField: #talent)
		equals: 'Gear Named + Exotics!F68'.
	reference := catalog namedGearReferenceAt: 'Forge'.
	self assert: reference slot equals: 'Holster'.
	self assert: reference itemDefinitionIdentifier isNil.
	reference := catalog namedGearReferenceAt: 'The Courier'.
	self
		assert: reference itemDefinitionIdentifier
		equals: 'gear.backpack.named.TheCourier'.
	store := CIInventoryReadStore new.
	minor1 := CIGearAttributeRoll
			attribute: 'gear.minor.criticalHitChance'
			value: 0.05.
	minor2 := CIGearAttributeRoll
			attribute: 'gear.minor.criticalHitDamage'
			value: 0.10.
	values := Dictionary new
			at: 'core' put: 50000;
			at: 'minor1' put: minor1;
			at: 'minor2' put: minor2;
			yourself.
	courier := store
			grantItem: 'courier'
			type: reference itemDefinitionIdentifier
			values: values
			from: catalog
			forOwner: 'owner'
			using: [ self error: 'Fixed talent must not draw' ].
	self assert: courier talentIdentifier equals: 'perfectCreepingDeath'.
	self assert: courier gearSlotIdentifier equals: 'Backpack'.
	self assert: courier modSlots size equals: 1.
	gloves := store
			grantItem: 'gloves'
			type: 'gear.gloves.named.FirmHandshake'
			values: (Dictionary new
					at: 'core' put: 0.10;
					at: 'minor2' put: minor1;
					yourself)
			from: catalog
			forOwner: 'owner'.
	self assert: gloves gearSlotIdentifier equals: 'Gloves'.
	self assert: gloves rolledAttributes first value equals: 0.16.
	self assertEmpty: gloves modSlots
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testNamedGearTargetingAfterReload [
	| catalog runner store lookup ids encounter roles hostiles |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	store := CIInventoryReadStore new.
	ids := #('gear.gloves.exotic.Overdogs' 'gear.kneepads.exotic.Blacklisters' 'gear.kneepads.named.Turmoil').
	self startInventory.
	ids
		do: [ :id | 
			| type item |
			type := catalog typeAt: id.
			item := store
					grantItem: id
					type: id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id.
			self assert: item talentIdentifier equals: type fixedTalent id.
			item equippedSlotIdentifier: item gearSlotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	lookup := [ :index :mode | 
		service
			gearTalentEncounterFor: (ids at: index)
			forVerifiedUser: (ids at: index)
			mode: mode ].

	encounter := lookup value: 1 value: #pve.
	roles := {'a' -> #hunter.
			'b' -> #engineer.
			'c' -> #other.
			'd' -> #other} asDictionary.
	self
		assert: (encounter weakestLinkWeaponDamageMultiplierFor: 'a' hostilesInCombat: roles)
		equals: 1.
	self
		assert: (encounter weakestLinkWeaponDamageMultiplierFor: 'b' hostilesInCombat: roles)
		equals: 1.
	self
		assert: (encounter weakestLinkWeaponDamageMultiplierFor: 'c' hostilesInCombat: roles)
		closeTo: 1.3.
	self
		assert: (encounter weakestLinkWeaponDamageMultiplierFor: 'd' hostilesInCombat: roles)
		closeTo: 1.3.
	self
		assert: (encounter
				weakestLinkWeaponDamageMultiplierFor: 'missing'
				hostilesInCombat: roles)
		equals: 1.
	roles
		removeKey: 'c';
		removeKey: 'd'.
	self
		assert: (encounter weakestLinkWeaponDamageMultiplierFor: 'b' hostilesInCombat: roles)
		closeTo: 1.3.
	roles removeKey: 'b'.
	self
		assert: (encounter weakestLinkWeaponDamageMultiplierFor: 'a' hostilesInCombat: roles)
		closeTo: 1.3.

	encounter := lookup value: 2 value: #pve.
	hostiles := #('a' 'b' 'c').
	self
		deny: (encounter
				recordOstracizeEnemyShot: 'missing'
				hostilesInCombat: hostiles
				at: 0).
	self
		assert: (encounter
				recordOstracizeEnemyShot: 'a'
				hostilesInCombat: hostiles
				at: 0).
	self
		deny: (encounter
				recordOstracizeEnemyShot: 'b'
				hostilesInCombat: hostiles
				at: 1).
	self
		assert: (encounter
				ostracizeDamageTakenMultiplierFrom: 'a'
				hostilesInCombat: hostiles
				at: 1)
		equals: 7.
	self
		assert: (encounter
				ostracizeDamageTakenMultiplierFrom: 'b'
				hostilesInCombat: hostiles
				at: 1)
		equals: 1.
	self
		assert: (encounter
				ostracizeDamageDealtMultiplierTo: 'a'
				hostilesInCombat: hostiles
				at: 1)
		equals: 1.
	self
		assert: (encounter
				ostracizeDamageDealtMultiplierTo: 'b'
				hostilesInCombat: hostiles
				at: 14.99)
		closeTo: 1.2.
	self
		assert: (encounter
				ostracizeDamageDealtMultiplierTo: 'b'
				hostilesInCombat: hostiles
				at: 15)
		equals: 1.
	self
		assert: (encounter
				recordOstracizeEnemyShot: 'a'
				hostilesInCombat: hostiles
				at: 15).
	hostiles := #('b' 'c').
	self
		assert: (encounter
				ostracizeDamageDealtMultiplierTo: 'b'
				hostilesInCombat: hostiles
				at: 16)
		equals: 1.
	self
		assert: (encounter
				recordOstracizeEnemyShot: 'b'
				hostilesInCombat: hostiles
				at: 16).
	self
		deny: (encounter
				recordOstracizeEnemyShot: 'b'
				hostilesInCombat: #('b')
				at: 17).
	self
		assert: (encounter
				ostracizeDamageTakenMultiplierFrom: 'b'
				hostilesInCombat: #('b')
				at: 17)
		equals: 1.
	self
		assert: (encounter
				recordOstracizeEnemyShot: 'c'
				hostilesInCombat: hostiles
				at: 17).

	encounter := lookup value: 3 value: #pve.
	self
		assert: (encounter
				bewilderedWeaponDamage: 100
				to: 'a'
				armorPlates: false
				orderedOtherEnemiesAtDistances: {'b' -> 30.01})
		equals: {'a' -> 100} asDictionary.
	self
		assert: (encounter
				bewilderedWeaponDamage: 100
				to: 'a'
				armorPlates: true
				orderedOtherEnemiesAtDistances: {'b' -> 10})
		equals: {'a' -> 100} asDictionary.
	self
		assert: (encounter
				bewilderedWeaponDamage: 100
				to: 'a'
				armorPlates: false
				orderedOtherEnemiesAtDistances: {'a' -> 0.
						'b' -> 30.
						'c' -> 10})
		equals: {'a' -> 50.
				'b' -> 50} asDictionary
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testNearSightedCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.assaultRifle.AUGA3CQC' 'nearSighted' 0.80) #('weapon.assaultRifle.named.GloryDaze' 'weapon.assaultRifle.named.GloryDaze.talent' 1.0)).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: (catalog typeAt: id) slotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id modifiers |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			self
				assert: (encounter
						recordWeaponShotFrom: 'other'
						magazineCapacity: 30
						roundsBeforeShot: 30
						at: 0) isNil.
			modifiers := encounter
					recordWeaponShotFrom: id
					magazineCapacity: 30
					roundsBeforeShot: 30
					at: 1.
			self assert: (modifiers at: #stability) closeTo: spec third.
			self assert: 100 * (1 + (modifiers at: #optimalRange)) closeTo: 65.
			self
				assert: (encounter
						recordWeaponShotFrom: id
						magazineCapacity: 30
						roundsBeforeShot: 1
						at: 10)
				equals: modifiers ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testNinjaBikeMessengerBackpackPreservesThreeCoreAttributesAfterReload [
	| catalog type talent path store item cores |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'gear.backpack.exotic.NinjaBikeMessengerBackpack'.
	self
		assert: (type generationLayout slots collect: #role)
		equals: #(core core core).
	talent := (type magritteDescription children
			detect: [ :description | description label = 'Fixed talent' ]) read: type.
	self assert: talent identicalTo: (catalog talentAt: 'resourceful').
	self
		assert: (talent parameters at: #eligibleSetKinds)
		equals: #(gearSet brandSet).
	self assert: (talent parameters at: #supportsMultipleSetsSimultaneously).
	path := (directory / 'ninjabike.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	store
		grantItem: 'ninjabike'
		type: type id
		values: {'core' -> 0.10.
				'armorCore' -> 50000} asDictionary
		from: catalog
		forOwner: 'ninjabike-owner'.
	item := ((CIInventorySnapshotStore at: path) allRowsForOwner: 'ninjabike-owner')
			first.
	cores := (item magritteDescription children
			detect: [ :description | description label = 'Core attributes' ]) read: item.
	self assert: (cores collect: #value) equals: #(0.10 50000 1).
	self
		assertEmpty: ((item magritteDescription children
				detect: [ :description | description label = 'Rolled minor attributes' ])
				read: item).
	self assert: item talentIdentifier equals: talent id.
	self assert: item modSlots size equals: 1
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testNinjaBikeMessengerKneepadsGeneratesAndReloads [
	| catalog type layout talent path store item |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'gear.kneepads.exotic.NinjaBikeMessengerKneepads'.
	layout := type generationLayout.
	talent := (type magritteDescription children
			detect: [ :description | description label = 'Fixed talent' ]) read: type.
	self assert: talent identicalTo: (catalog talentAt: 'parkour').
	self assert: (talent parameters at: #bonusArmor) equals: 0.25.
	self assert: (talent parameters at: #durationSeconds) equals: 5.
	self assert: (layout slots collect: #role) equals: #(core minor minor).
	self assert: (layout slots collect: #minimum) equals: #(0.015 0.012 0.06).
	self assert: (layout slots collect: #maximum) equals: #(0.15 0.06 0.12).
	self assert: layout hasModSocketLayout.
	self assertEmpty: layout modSockets.
	path := (directory / 'ninjaBikeMessengerKneepads.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	store
		grantItem: 'ninjaBikeMessengerKneepads'
		type: type id
		values: {'core' -> 0.10.
				'minor1' -> 0.012.
				'minor2' -> 0.12} asDictionary
		from: catalog
		forOwner: 'ninjaBikeMessengerKneepads-owner'.
	item := ((CIInventorySnapshotStore at: path)
			allRowsForOwner: 'ninjaBikeMessengerKneepads-owner') first.
	self assert: item talentIdentifier equals: talent id.
	self assert: (item rolledAttributes collect: #value) equals: #(0.012 0.12).
	self assertEmpty: item modSlots
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testNursesKneepadsGeneratesAndReloads [
	| catalog type layout talent path store item |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'gear.kneepads.exotic.NursesKneepads'.
	layout := type generationLayout.
	talent := (type magritteDescription children
			detect: [ :description | description label = 'Fixed talent' ]) read: type.
	self assert: talent identicalTo: (catalog talentAt: 'impervious').
	self assert: (talent parameters at: #allyRadiusMetres) equals: 10.
	self assert: (talent parameters at: #hazardProtectionBonus) equals: 0.40.
	self assert: (layout slots collect: #role) equals: #(core minor minor).
	self assert: (layout slots collect: #minimum) equals: #(0.015 0.012 0.06).
	self assert: (layout slots collect: #maximum) equals: #(0.15 0.06 0.12).
	self assert: layout hasModSocketLayout.
	self assertEmpty: layout modSockets.
	path := (directory / 'nursesKneepads.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	store
		grantItem: 'nursesKneepads'
		type: type id
		values: {'core' -> 0.10.
				'minor1' -> 0.012.
				'minor2' -> 0.12} asDictionary
		from: catalog
		forOwner: 'nursesKneepads-owner'.
	item := ((CIInventorySnapshotStore at: path)
			allRowsForOwner: 'nursesKneepads-owner') first.
	self assert: item talentIdentifier equals: talent id.
	self assert: (item rolledAttributes collect: #value) equals: #(0.012 0.12).
	self assertEmpty: item modSlots
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testObliterateAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'obliterate' ].
	specs := {{standard id.
				'obliterate'.
				20.
				16}.
			#('gear.chest.named.Equalizer' 'perfectObliterate' 24 20)}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Chest'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			#(pve pvp)
				do: [ :mode | 
					| encounter cap |
					encounter := service
							gearTalentEncounterFor: spec second
							forVerifiedUser: spec second
							mode: mode.
					cap := mode = #pve ifTrue: [ spec third ] ifFalse: [ spec fourth ].
					encounter recordEnemyShotCritical: false at: 0.
					self assert: (encounter totalWeaponDamageBonusAt: 0) equals: 0.
					encounter recordEnemyShotCritical: true at: 1.
					self assert: (encounter totalWeaponDamageBonusAt: 1) closeTo: 0.01.
					cap - 2 timesRepeat: [ encounter recordEnemyShotCritical: true at: 1 ].
					encounter recordEnemyShotCritical: true at: 2.
					encounter recordEnemyShotCritical: true at: 3.
					self
						assert: (encounter totalWeaponDamageBonusAt: 10.99)
						closeTo: cap * 0.01.
					self assert: (encounter totalWeaponDamageBonusAt: 11) closeTo: 0.01.
					encounter recordEnemyShotCritical: true at: 11.
					self assert: (encounter totalWeaponDamageBonusAt: 11) closeTo: 0.02.
					self assert: (encounter totalWeaponDamageBonusAt: 12) closeTo: 0.01.
					self assert: (encounter totalWeaponDamageBonusAt: 21) equals: 0 ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testOnEmptyCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.assaultRifle.AUGA3CQC' 'onEmpty' 0.60) #('weapon.assaultRifle.named.BurnOut' 'weapon.assaultRifle.named.BurnOut.talent' 0.80)).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: (catalog typeAt: id) slotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			encounter
				recordReloadFrom: id
				magazineCapacity: 30
				roundsBeforeReload: 1
				at: 0.
			encounter
				recordReloadFrom: 'other'
				magazineCapacity: 30
				roundsBeforeReload: 0
				at: 1.
			self assert: (encounter weaponHandlingBonusAt: 1) equals: 0.
			encounter
				recordReloadFrom: id
				magazineCapacity: 30
				roundsBeforeReload: 0
				at: 2.
			self assert: (encounter weaponHandlingBonusAt: 2) closeTo: spec third.
			self assert: (encounter weaponHandlingBonusAt: 11.99) closeTo: spec third.
			self assert: (encounter weaponHandlingBonusAt: 12) equals: 0.
			encounter
				recordReloadFrom: id
				magazineCapacity: 30
				roundsBeforeReload: 0
				at: 13.
			self assert: (encounter weaponHandlingBonusAt: 13) closeTo: spec third ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testOpportunisticAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'opportunistic' ].
	specs := {{standard id.
				'opportunistic'.
				1.10}.
			#('gear.backpack.named.TheSetup' 'perfectlyOpportunistic' 1.15)}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Backpack'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter multiplier |
			self assert: ((catalog talentAt: spec second) parametersForMode: #pvp) isNil.
			encounter := service
					pveGearTalentEncounterFor: spec second
					forVerifiedUser: spec second.
			multiplier := [ :enemy :time | encounter opportunisticDamageTakenMultiplierForEnemy: enemy at: time ].
			self
				deny: (encounter
						recordOpportunisticEnemyHit: 'first'
						weaponClass: #rifle
						at: 0).
			self
				deny: (encounter
						recordOpportunisticEnemyHit: nil
						weaponClass: #shotgun
						at: 0).
			self assert: (multiplier value: 'first' value: 0) equals: 1.
			self
				assert: (encounter
						recordOpportunisticEnemyHit: 'first'
						weaponClass: #shotgun
						at: 1).
			self assert: (multiplier value: 'first' value: 1) closeTo: spec third.
			self assert: (multiplier value: 'second' value: 1) equals: 1.
			self
				assert: (encounter
						recordOpportunisticEnemyHit: 'second'
						weaponClass: #marksmanRifle
						at: 2).
			self assert: (multiplier value: 'second' value: 2) closeTo: spec third.
			self
				assert: (encounter
						recordOpportunisticEnemyHit: 'second'
						weaponClass: #shotgun
						at: 3).
			self assert: (multiplier value: 'first' value: 5.99) closeTo: spec third.
			self assert: (multiplier value: 'first' value: 6) equals: 1.
			self assert: (multiplier value: 'second' value: 7.99) closeTo: spec third.
			self assert: (multiplier value: 'second' value: 8) equals: 1 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testOptimizedCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.assaultRifle.AUGA3CQC' 'optimized' nil) #('weapon.lmg.named.NewReliable' 'weapon.lmg.named.NewReliable.talent' 0.40)).
	self deny: ((catalog talentPoolFor: specs first first) includes: 'optimized').
	catalog talentPool: #('optimized') for: specs first first.
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: (catalog typeAt: id) slotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id modifiers |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			self
				assert: (encounter
						recordWeaponShotFrom: 'other'
						magazineCapacity: 30
						roundsBeforeShot: 30
						at: 0) isNil.
			modifiers := encounter
					recordWeaponShotFrom: id
					magazineCapacity: 30
					roundsBeforeShot: 30
					at: 1.
			self assert: (modifiers at: #weaponHandling) equals: spec third.
			self
				assert: (encounter
						recordWeaponShotFrom: id
						magazineCapacity: 30
						roundsBeforeShot: 1
						at: 10)
				equals: modifiers.
			self
				assert: (encounter
						recordWeaponShotFrom: id
						magazineCapacity: 30
						roundsBeforeShot: 0
						at: 11) isNil ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testOuroborosCombatEventsAfterReload [
	| catalog type store id item encounter shot application |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'weapon.smg.exotic.Ouroboros'.
	store := CIInventoryReadStore new.
	id := 'generated-ouroboros'.
	self startInventory.
	item := store
			grantItem: id
			type: type id
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			forOwner: id
			using: [ 0.5 ].
	self assert: item talentIdentifier equals: type id , '.talent'.
	self assert: type baseMagazineCapacity equals: 50.
	service replaceReadRows: {item} forOwner: id.
	service
		equipWeapon: id
		inSlot: type slotIdentifier
		forVerifiedUser: id.
	service stop.
	service := nil.
	self startInventory.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: encounter evidence equals: 'Weapons Named + Exotics!E134'.
	shot := [ :target :combat :time | 
		encounter
			ouroborosShotFrom: id
			target: target
			inCombat: combat
			at: time ].
	self
		deny: (encounter
				recordOuroborosOwnerStatus: #burn
				inCombat: false
				at: 0).
	self
		deny: (encounter
				recordOuroborosOwnerStatus: nil
				inCombat: true
				at: 0).
	self
		assert: (encounter
				loadOuroborosMagazineFrom: id
				inCombat: true
				at: 0)
		equals: 0.
	self
		assert: (encounter
				recordOuroborosOwnerStatus: #bleed
				inCombat: true
				at: 1).
	self
		deny: (encounter
				recordOuroborosOwnerStatus: #burn
				inCombat: true
				at: 1).
	self
		assert: (encounter ouroborosPendingStatusDescription read: encounter)
		equals: #bleed.
	self
		assert: (shot
				value: 'enemy'
				value: true
				value: 1) isNil.
	self
		assert: (encounter
				loadOuroborosMagazineFrom: 'other'
				inCombat: true
				at: 1) isNil.
	self
		assert: (encounter
				loadOuroborosMagazineFrom: id
				inCombat: true
				at: 2)
		equals: 25.
	self assert: encounter ouroborosPendingStatus isNil.
	self
		assert: (encounter ouroborosMagazineStatusDescription read: encounter)
		equals: #bleed.
	self
		assert: (encounter
				ouroborosShotFrom: 'other'
				target: 'enemy'
				inCombat: true
				at: 2) isNil.
	self
		assert: (encounter ouroborosChargedRoundsDescription read: encounter)
		equals: 25.
	self
		assert: (shot
				value: nil
				value: true
				value: 3) isNil.
	self
		assert: (shot
				value: 'enemy'
				value: false
				value: 3) isNil.
	self assert: encounter ouroborosChargedRounds equals: 23.
	23
		timesRepeat: [ application := shot
					value: 'enemy'
					value: true
					value: 4.
			self assert: application statusIdentifier equals: #bleed.
			self assert: application targetIdentifier equals: 'enemy'.
			self assert: application durationSeconds isNil ].
	self
		assert: (shot
				value: 'enemy'
				value: true
				value: 4) isNil.
	self assert: encounter ouroborosMagazineStatus isNil.
	self
		assert: (encounter
				loadOuroborosMagazineFrom: id
				inCombat: true
				at: 5)
		equals: 0.
	self
		assert: (encounter
				recordOuroborosOwnerStatus: #burn
				inCombat: true
				at: 5).
	self
		assert: (encounter
				loadOuroborosMagazineFrom: id
				inCombat: false
				at: 6)
		equals: 0.
	self
		assert: (encounter
				loadOuroborosMagazineFrom: id
				inCombat: true
				at: 7)
		equals: 0.
	self
		assert: (encounter
				recordOuroborosOwnerStatus: #burn
				inCombat: true
				at: 7).
	self
		assert: (encounter
				loadOuroborosMagazineFrom: id
				inCombat: true
				at: 7)
		equals: 25.
	self
		assert: (encounter
				loadOuroborosMagazineFrom: id
				inCombat: true
				at: 8)
		equals: 0.
	self
		assert: (shot
				value: 'enemy'
				value: true
				value: 8) isNil.
	self
		assert: (encounter
				recordOuroborosOwnerStatus: #burn
				inCombat: true
				at: 9).
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self
		assert: (encounter
				loadOuroborosMagazineFrom: id
				inCombat: true
				at: 0)
		equals: 0
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testOutsiderCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.smg.ConvertedSMG9' 'outsider' 1.0 1.0) #('weapon.smg.named.SafetyDistance' 'weapon.smg.named.SafetyDistance.talent' 1.50 1.25)).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: (catalog typeAt: id) slotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id check |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			check := [ :seconds :range :accuracy | 
				| bonuses |
				bonuses := encounter outsiderBonusesAt: seconds.
				self assert: (bonuses at: #optimalRange) closeTo: range.
				self assert: (bonuses at: #accuracy) closeTo: accuracy ].
			encounter
				recordEnemyHitFrom: id
				critical: true
				at: 0.
			encounter recordEnemyKillFrom: 'other' at: 1.
			check
				value: 1
				value: 0
				value: 0.
			encounter recordEnemyKillFrom: id at: 2.
			check
				value: 2
				value: spec third
				value: spec fourth.
			check
				value: 11.99
				value: spec third
				value: spec fourth.
			check
				value: 12
				value: 0
				value: 0.
			encounter recordEnemyKillFrom: id at: 13.
			check
				value: 13
				value: spec third
				value: spec fourth ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testOverclockUsesWorkbookRangeAndReducesOnlyActiveCooldowns [
	| catalog store runner standard specs remaining |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'overclock' ].
	specs := {{standard id.
				'overclock'.
				7.
				0.25.
				0.8}.
			#('gear.backpack.named.Hermano' 'perfectOverclock' 15 0.30 0.4)}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ id = 'perfectOverclock'
							ifTrue: [ self error: 'Fixed talent must not draw' ].
						((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			self assert: item gearSlotIdentifier equals: 'Backpack'.
			self assert: item modSlots size equals: 1.
			item equippedSlotIdentifier: 'Backpack'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	remaining := {#hive -> 1.
			#pulse -> 0.1.
			#shield -> 0} asDictionary.
	specs
		do: [ :row | 
			| encounter radius result |
			self assert: ((catalog talentAt: row second) parametersForMode: #pvp) isNil.
			encounter := service
					pveGearTalentEncounterFor: row second
					forVerifiedUser: row second.
			radius := row third.
			self
				assert: (encounter
						overclockReloadSpeedBonusFor: #self
						distanceFromDeployedGadgetMetres: radius)
				equals: row fourth.
			self
				assert: (encounter
						overclockReloadSpeedBonusFor: #ally
						distanceFromDeployedGadgetMetres: radius + 0.01)
				equals: 0.
			self
				assert: (encounter
						overclockReloadSpeedBonusFor: #enemy
						distanceFromDeployedGadgetMetres: radius)
				equals: 0.
			self
				assert: (encounter
						overclockReloadSpeedBonusFor: #ally
						distanceFromDeployedGadgetMetres: nil)
				equals: 0.
			result := encounter
					overclockCooldownsAfterTickFor: #ally
					distanceFromDeployedGadgetMetres: radius
					remainingGadgetCooldowns: remaining.
			self
				assert: result
				equals: {#hive -> row fifth.
						#pulse -> 0.
						#shield -> 0} asDictionary.
			self
				assert: (encounter
						overclockCooldownsAfterTickFor: #ally
						distanceFromDeployedGadgetMetres: radius + 1
						remainingGadgetCooldowns: remaining)
				equals: remaining ].
	self assert: (remaining at: #hive) equals: 1
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testOverdogsGeneratesAndReloads [
	| catalog type layout talent path store item |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'gear.gloves.exotic.Overdogs'.
	layout := type generationLayout.
	talent := (type magritteDescription children
			detect: [ :description | description label = 'Fixed talent' ]) read: type.
	self assert: talent identicalTo: (catalog talentAt: 'weakestLink').
	self assert: (talent parameters at: #tiersFromLowestToHighest) equals: #(3 2 1).
	self assert: (talent parameters at: #weaponDamageAmplification) equals: 0.30.
	self assert: (layout slots collect: #role) equals: #(core minor minor).
	self assert: (layout slots collect: #minimum) equals: #(0.015 0.012 0.06).
	self assert: (layout slots collect: #maximum) equals: #(0.15 0.06 0.12).
	self assert: layout hasModSocketLayout.
	self assertEmpty: layout modSockets.
	path := (directory / 'overdogs.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	store
		grantItem: 'overdogs'
		type: type id
		values: {'core' -> 0.10.
				'minor1' -> 0.012.
				'minor2' -> 0.12} asDictionary
		from: catalog
		forOwner: 'overdogs-owner'.
	item := ((CIInventorySnapshotStore at: path) allRowsForOwner: 'overdogs-owner')
			first.
	self assert: item talentIdentifier equals: talent id.
	self assert: (item rolledAttributes collect: #value) equals: #(0.012 0.12).
	self assertEmpty: item modSlots
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testOverflowingCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.assaultRifle.AUGA3CQC' 'overflowing' 3) #('weapon.assaultRifle.named.Manic' 'weapon.assaultRifle.named.Manic.talent' 2)).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: (catalog typeAt: id) slotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id reload effect |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			reload := [ :source :remaining :seconds | 
				encounter
					recordReloadFrom: source
					magazineCapacity: 30
					roundsBeforeReload: remaining
					at: seconds ].
			self
				assert: (reload
						value: 'other'
						value: 0
						value: 0) isNil.
			self
				assert: (reload
						value: id
						value: 1
						value: 1) isNil.
			spec third - 1
				timesRepeat: [ self
						assert: (reload
								value: id
								value: 0
								value: 2) isNil ].
			effect := reload
					value: id
					value: 0
					value: 3.
			self assert: 30 * (effect at: #baseMagazineCapacityMultiplier) equals: 60.
			self deny: (effect includesKey: #durationSeconds).
			spec third - 1
				timesRepeat: [ self
						assert: (reload
								value: id
								value: 0
								value: 4) isNil ].
			self
				assert: ((reload
						value: id
						value: 0
						value: 5) at: #baseMagazineCapacityMultiplier)
				equals: 2 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testOverlordThresholdsAndNamedLinks [
	| catalog family runner store evaluator rows |
	catalog := CIGameItemTypes buildCatalog.
	family := catalog
			gearFamilyAt: (CIWorkbookFamilyData brandIdentifierFor: 'Overlord Armaments').
	runner := CIGearCatalogRunner new.
	store := CIInventoryReadStore new.
	evaluator := CILoadoutFamilyEvaluator new.
	rows := #('Mask' 'Gloves' 'KneePads')
			collect: [ :slot | 
				| definition row |
				definition := catalog activeDefinitions
						detect: [ :each | 
							(each isKindOf: CIWorkbookFamilyGearType)
								and: [ each gearFamily == family and: [ each gearSlotIdentifier = slot ] ] ].
				row := store
						grantItem: definition id
						type: definition id
						values: (runner
								generationValuesFor: definition generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'overlord'.
				row equippedSlotIdentifier: slot.
				row ].
	#(pve pvp)
		do: [ :mode | 
			(0 to: 3)
				do: [ :count | 
					| activation |
					activation := (evaluator
							evaluateRows: (rows first: count)
							catalogue: catalog
							mode: mode) detect: [ :each | each family == family ].

					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #stat) asArray
						equals: (#(rifleDamage accuracy weaponHandling) first: count).
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: ((mode = #pve ifTrue: [ #(0.12 0.30 0.30) ] ifFalse: [ #(0.08 0.30 0.30) ])
								first: count) ] ].
	#('Fox’s Prayer')
		do: [ :name | 
			| variant description |
			variant := catalog
					typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier.
			description := variant magritteDescription children
					detect: [ :each | each label = 'Gear family' ].
			self assert: (description read: variant) identicalTo: family ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testOverwatchAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'overwatch' ].
	specs := {{standard id.
				'overwatch'.
				#(10 0.12).
				#(8 0.14)}.
			#('gear.chest.named.FerociousCalm' 'perfectOverwatch' #(8 0.14) #(6 0.18))}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Chest'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			#(pve pvp)
				do: [ :mode | 
					| encounter profile threshold neutral active |
					encounter := service
							gearTalentEncounterFor: spec second
							forVerifiedUser: spec second
							mode: mode.
					profile := mode = #pve ifTrue: [ spec third ] ifFalse: [ spec fourth ].
					threshold := profile first.
					neutral := {#weaponDamage -> 0.
							#skillDamage -> 0} asDictionary.
					active := {#weaponDamage -> profile second.
							#skillDamage -> profile second} asDictionary.
					self assert: (encounter squadDamageBonusesAt: 0) equals: neutral.
					encounter coverState: #inCover at: 1.
					encounter coverState: #coverMove at: 2.
					self
						assert: (encounter squadDamageBonusesAt: threshold + 2)
						equals: neutral.
					encounter coverState: #inCover at: threshold + 2.
					self
						assert: (encounter squadDamageBonusesAt: threshold * 2 + 1.99)
						equals: neutral.
					self
						assert: (encounter squadDamageBonusesAt: threshold * 2 + 2)
						equals: active.
					encounter coverState: #coverMove at: threshold * 2 + 2.
					self
						assert: (encounter squadDamageBonusesAt: threshold * 2 + 3)
						equals: active.
					encounter coverState: #inCover at: threshold * 2 + 4.
					self
						assert: (encounter squadDamageBonusesAt: threshold * 2 + 4)
						equals: active.
					encounter coverState: #exposed at: threshold * 2 + 5.
					self
						assert: (encounter squadDamageBonusesAt: threshold * 2 + 5)
						equals: neutral.
					encounter coverState: #inCover at: threshold * 2 + 6.
					self
						assert: (encounter squadDamageBonusesAt: threshold * 3 + 5.99)
						equals: neutral.
					self
						assert: (encounter squadDamageBonusesAt: threshold * 3 + 6)
						equals: active ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testOverwhelmCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.lmg.StonerLAMG' 'overwhelm' 0.10) #('weapon.lmg.named.QuietRoar' 'weapon.lmg.named.QuietRoar.talent' 0.12)).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: (catalog typeAt: id) slotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id bonus |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			bonus := [ :seconds | (encounter damageBonusesAt: seconds) at: #weaponDamage ].
			encounter
				recordEnemySuppressedFrom: id
				previouslySuppressed: true
				at: 0.
			encounter
				recordEnemySuppressedFrom: 'other'
				previouslySuppressed: false
				at: 1.
			self assert: (bonus value: 1) equals: 0.
			encounter
				recordEnemySuppressedFrom: id
				previouslySuppressed: false
				at: 2.
			self assert: (bonus value: 2) closeTo: spec third.
			4
				timesRepeat: [ encounter
						recordEnemySuppressedFrom: id
						previouslySuppressed: false
						at: 3 ].
			self assert: (bonus value: 13.99) closeTo: spec third * 4.
			self assert: (bonus value: 14) closeTo: spec third * 3.
			encounter
				recordEnemySuppressedFrom: id
				previouslySuppressed: false
				at: 14.
			self assert: (bonus value: 14) closeTo: spec third * 4.
			self assert: (bonus value: 15) closeTo: spec third.
			self assert: (bonus value: 26) equals: 0 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testOxpeckerSymbiosisAfterReload [
	| catalog type store id item encounter drain repair |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'weapon.smg.exotic.Oxpecker'.
	store := CIInventoryReadStore new.
	id := 'generated-oxpecker'.
	self startInventory.
	item := store
			grantItem: id
			type: type id
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			forOwner: id
			using: [ 0.5 ].
	self assert: item talentIdentifier equals: type id , '.talent'.
	service replaceReadRows: {item} forOwner: id.
	service
		equipWeapon: id
		inSlot: type slotIdentifier
		forVerifiedUser: id.
	service stop.
	service := nil.
	self startInventory.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: encounter evidence equals: 'Weapons Named + Exotics!E138'.
	drain := [ :weapon :seconds | encounter symbiosisShieldDrainFractionFrom: weapon deployedSeconds: seconds ].
	repair := [ :weapon :damage :deployed | 
		encounter
			symbiosisShieldRepairFrom: weapon
			damageDealt: damage
			shieldDeployed: deployed ].
	self assert: (drain value: 'other' value: 2) equals: 0.
	self assert: (drain value: id value: 0) equals: 0.
	self assert: (drain value: id value: 1 / 2) equals: 1 / 20.
	self assert: (drain value: id value: 1) equals: 1 / 10.
	self assert: (drain value: id value: 5 / 2) equals: 1 / 4.
	self
		assert: (repair
				value: id
				value: 200
				value: true)
		equals: 50.
	self
		assert: (repair
				value: id
				value: 50
				value: true)
		equals: 25 / 2.
	self
		assert: (repair
				value: 'other'
				value: 200
				value: true)
		equals: 0.
	self
		assert: (repair
				value: id
				value: 200
				value: false)
		equals: 0.
	self
		assert: (repair
				value: id
				value: 0
				value: true)
		equals: 0.
	self should: [ drain value: id value: -1 ] raise: Error.
	self
		should: [ repair
				value: id
				value: -1
				value: true ]
		raise: Error
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testPakhanCombatEventsAfterReload [
	| catalog type store id item encounter |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'weapon.lmg.exotic.Pakhan'.
	store := CIInventoryReadStore new.
	id := 'generated-pakhan'.
	self startInventory.
	item := store
			grantItem: id
			type: type id
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			forOwner: id
			using: [ 0.5 ].
	self assert: item talentIdentifier equals: type id , '.talent'.
	self assert: type baseMagazineCapacity equals: 40.
	service replaceReadRows: {item} forOwner: id.
	service
		equipWeapon: id
		inSlot: type slotIdentifier
		forVerifiedUser: id.
	service stop.
	service := nil.
	self startInventory.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: encounter evidence equals: 'Weapons Named + Exotics!E124'.
	self assert: (encounter loadPakhanMagazineFrom: id at: 0) equals: 60.
	self deny: (encounter recordPakhanKillFrom: 'other' at: 1).
	self assert: encounter pakhanKillStacks equals: 0.
	#(#(1 90) #(2 120) #(3 150) #(4 180) #(5 180))
		do: [ :spec | 
			spec first
				timesRepeat: [ self assert: (encounter recordPakhanKillFrom: id at: 2) ].
			self
				assert: (encounter pakhanKillStacksDescription read: encounter)
				equals: (spec first min: 4).
			self assert: (encounter loadPakhanMagazineFrom: 'other' at: 2) isNil.
			self assert: (encounter loadPakhanMagazineFrom: id at: 2) equals: spec second.
			self assert: encounter pakhanKillStacks equals: 0.
			self assert: (encounter loadPakhanMagazineFrom: id at: 2) equals: 60 ].
	self assert: (encounter recordPakhanKillFrom: id at: 3).
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: (encounter loadPakhanMagazineFrom: id at: 0) equals: 60
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testPalisadeAndHardWiredThresholdsAndUpgrades [
	| catalog runner loadout activate palisade hardWired |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	palisade := 'brand.workbook.palisadesteelworks'.
	hardWired := 'hardWired'.
	loadout := [ :family :slots | 
		slots
			collect: [ :slot | 
				| type row |
				type := catalog activeDefinitions
						detect: [ :definition | 
							(definition isKindOf: CIWorkbookFamilyGearType)
								and: [ definition gearFamilyIdentifier = family
										and: [ definition gearSlotIdentifier = slot ] ] ].
				row := CIInventoryReadStore new
						grantItem: type id
						type: type id
						values: (runner
								generationValuesFor: type generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'families'
						using: [ 0 ].
				row equippedSlotIdentifier: slot.
				row ] ].
	activate := [ :family :slots :mode | 
		(CILoadoutFamilyEvaluator new
			evaluateRows: (loadout value: family value: slots)
			catalogue: catalog
			mode: mode) detect: [ :activation | activation family id = family ] ].
	#('Proxy' 'Combustor')
		do: [ :name | 
			| type |
			type := catalog
					typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier.
			self assert: type gearFamily identicalTo: (catalog gearFamilyAt: palisade) ].
	#(0 1 2 3)
		do: [ :count | 
			#(pve pvp)
				do: [ :mode | 
					| activation |
					activation := activate
							value: palisade
							value: (#('Mask' 'Gloves' 'KneePads') first: count)
							value: mode.
					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: ((mode = #pve ifTrue: [ #(0.10 0.24 1) ] ifFalse: [ #(0.10 0.12 1) ])
								first: count) ] ].
	#(1 2 3)
		do: [ :count | 
			| activation |
			activation := activate
					value: hardWired
					value: (#('Mask' 'Chest' 'Backpack') first: count)
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: (2 to: count) asArray.
			self
				assertEmpty: (activation feedbackLoopEffectsOn: #use secondsSinceLastActivation: nil) ].
	#(#('Mask' 'Gloves' 'KneePads' 'Chest') #('Mask' 'Gloves' 'KneePads' 'Backpack') #('Mask' 'Gloves' 'Chest' 'Backpack'))
		withIndexDo: [ :slots :index | 
			| activation bonus cooldown |
			activation := activate
					value: hardWired
					value: slots
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: #(2 3 4).
			self
				assert: (activation modifiers collect: #magnitude) asArray
				equals: #(0.15 0.15 0.30).
			bonus := #(0.25 0.10 0.25) at: index.
			cooldown := #(10 5 5) at: index.
			#(use cancel)
				do: [ :event | 
					| effects |
					self
						assertEmpty: (activation
								feedbackLoopEffectsOn: event
								secondsSinceLastActivation: cooldown - 0.01).
					effects := activation
							feedbackLoopEffectsOn: event
							secondsSinceLastActivation: cooldown.
					self
						assert: effects
						equals: {#otherGadgetCooldownReductionSeconds -> 30.
								#totalGadgetDamageBonus -> bonus.
								#totalGadgetRepairBonus -> bonus.
								#buffDurationSeconds -> 20} asDictionary ].
			self
				assertEmpty: (activation feedbackLoopEffectsOn: #hit secondsSinceLastActivation: nil) ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testPathfinderDraftMagritteValidationAndRevisionRegistration [
	| catalog id baseline draft field restored path released |
	catalog := CIGameItemTypes buildCatalog.
	id := 'weapon.ranged.pathfinder'.
	baseline := catalog activeWeaponRevisionFor: id.
	self assert: baseline state equals: #baseline.
	self assert: baseline magazineCapacity equals: 30.
	self assert: baseline presentation missingBindings size equals: 16.
	self should: [ baseline magazineCapacity: 31 ] raise: Error.
	self should: [ baseline presentation icon: '/Game/Test' ] raise: Error.
	draft := baseline draftForNextRevision.
	field := draft magritteDescription children
			detect: [ :each | each label = 'Magazine capacity (rounds)' ].
	self deny: field isReadOnly.
	self should: [ field validate: 0 ] raise: Error.
	field validate: 31.
	field write: 31 to: draft.
	draft presentation icon: '/Game/Test/Icon'.
	path := directory / 'pathfinder-draft.ston'.
	draft writeDraftTo: path.
	restored := CIWeaponDefinitionRevision readDraftFrom: path.
	self assert: restored revision equals: 2.
	self assert: restored magazineCapacity equals: 31.
	self assert: restored presentation icon equals: '/Game/Test/Icon'.
	self assert: catalog weaponRevisions size equals: 1.
	self should: [ catalog publishWeaponDraft: restored ] raise: Error.
	restored presentation magritteDescription children
		do: [ :binding | binding write: '/Game/Test/FixtureBinding' to: restored presentation ].
	released := catalog publishWeaponDraft: restored.
	restored magazineCapacity: 32.
	self assert: released magazineCapacity equals: 31.
	self assert: (catalog typeAt: id) baseMagazineCapacity equals: 31.
	self assert: (catalog weaponRevisionFor: id number: 1) identicalTo: baseline.
	self should: [ catalog publishWeaponDraft: restored ] raise: Error
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testPathfinderGrantPinsDefinitionAndRolledTalentAcrossReload [
	| catalog id store path item restored revision encounter |
	catalog := CIGameItemTypes buildCatalog.
	id := 'weapon.ranged.pathfinder'.
	path := (directory / 'pathfinder-inventory.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	item := store
			grantItem: 'pathfinder-instance'
			type: id
			values: {'weaponDamage' -> 0.05} asDictionary
			from: catalog
			forOwner: 'rifle-test-owner'
			using: [ 0 ].
	self
		assert: item weaponDefinitionRevision
		identicalTo: (catalog activeWeaponRevisionFor: id).
	restored := ((CIInventorySnapshotStore at: path)
			allRowsForOwner: 'rifle-test-owner') first.
	self assert: restored itemIdentifier equals: 'pathfinder-instance'.
	self assert: restored talentIdentifier equals: 'optimist'.
	self assert: restored weaponGeneration damageRoll equals: 0.05.
	self assert: restored weaponGeneration talent id equals: 'optimist'.
	self assert: restored comparisonStats first value equals: 0.05.
	revision := restored weaponDefinitionRevision.
	self assert: revision definitionIdentifier equals: id.
	self assert: revision revision equals: 1.
	self assert: revision weaponDamage equals: 25.
	self assert: revision magazineCapacity equals: 30.
	encounter := CIWeaponTalentEncounter
			weapon: restored itemIdentifier
			talent: (revision talentAt: restored talentIdentifier).
	self
		assert: (encounter weaponDamageBonusForMagazine: 30 remaining: 28)
		equals: 0.
	self
		assert: (encounter weaponDamageBonusForMagazine: 30 remaining: 27)
		equals: 0.035
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testPathfinderMagritteDescribesTheCatalogDefinitionAndOwnedRifle [
	| catalog revision draft rifle field relationKeys generation talent |
	catalog := CIGameItemTypes buildCatalog.
	revision := catalog activeWeaponRevisionFor: 'weapon.ranged.pathfinder'.
	field := catalog magritteDescription children
			detect: [ :each | each label = 'Definitions' ].
	self assert: ((field read: catalog) includes: revision).
	relationKeys := #('UE presentation' 'Damage falloff' 'Generation policy' 'Sockets' 'Talent pool').
	relationKeys
		do: [ :label | 
			field := revision magritteDescription children
					detect: [ :each | each label = label ].
			self assert: (field isKindOf: MARelationDescription).
			self assert: (field read: revision) notNil ].
	field := revision magritteDescription children
			detect: [ :each | each label = 'Generation policy' ].
	generation := field read: revision.
	self assert: generation damageRollRule minimum equals: 0.
	self assert: generation damageRollRule maximum equals: 0.15.
	self assert: generation damageRollRule fixedValue isNil.
	self
		assert: (generation sockets collect: #mountKind)
		equals: #(optics magazine muzzle).
	draft := catalog draftForWeapon: revision definitionIdentifier.
	field := draft magritteDescription children
			detect: [ :each | each label = 'UE presentation' ].
	self deny: (field read: draft) magritteDescription children first isReadOnly.
	rifle := CIInventoryReadStore new
			grantItem: 'magritte-rifle'
			type: revision definitionIdentifier
			values: {'weaponDamage' -> 0.05} asDictionary
			from: catalog
			forOwner: 'magritte-owner'
			using: [ 0 ].
	field := rifle magritteDescription children
			detect: [ :each | each label = 'Pinned weapon revision' ].
	self assert: (field read: rifle) identicalTo: revision.
	field := rifle magritteDescription children
			detect: [ :each | each label = 'Rolled weapon talent' ].
	talent := field read: rifle.
	self assert: talent displayName equals: 'Optimist'.
	field := talent magritteDescription children
			detect: [ :each | each label = 'Parameters' ].
	self assert: ((field read: talent) includesSubstring: 'damagePerStep = 0.035')
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testPathfinderPolicyValidatesRollsAndUnspecifiedAttachmentInputs [
	| catalog revision generator result |
	catalog := CIGameItemTypes buildCatalog.
	revision := catalog activeWeaponRevisionFor: 'weapon.ranged.pathfinder'.
	self
		assert: (revision generationPolicy generateWithDamageRoll: 0 using: [ 0.25 ]) talent id
		equals: 'fastHands'.
	self
		assert: (revision generationPolicy generateWithDamageRoll: 0.15 using: [ 0 ]) damageRoll
		equals: 0.15.
	self
		should: [ revision generationPolicy
				generateWithDamageRoll: 0.16
				using: [ self error: 'Must validate before sampling' ] ]
		raise: Error.
	self
		should: [ revision generationPolicy generateWithDamageRoll: nil using: [ 0 ] ]
		raise: Error.
	generator := CIItemGenerator new.
	self
		should: [ generator
				generate: 'unsupported'
				type: revision definitionIdentifier
				values: {'weaponDamage' -> 0.05.
						'optic' -> 'undocumented-attachment'} asDictionary
				from: catalog
				using: [ 0 ] ]
		raise: Error.
	result := generator
			generate: 'known'
			type: revision definitionIdentifier
			values: {'weaponDamage' -> 0.05} asDictionary
			from: catalog
			using: [ 0 ].
	self assert: result weaponGeneration damageRoll equals: 0.05.
	self assert: result weaponGeneration talent id equals: 'optimist'.
	self
		assert: (result modSlots collect: #slotIdentifier) asSet
		equals: #('optic' 'magazine' 'muzzle') asSet.
	self
		assert: (result modSlots allSatisfy: [ :socket | socket equippedModIdentifier isNil ])
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testPathfinderUsesSocketTalentAndFalloffObjects [
	| catalog id revision draft talentPicker socketPicker alternate persisted legacy |
	catalog := CIGameItemTypes buildCatalog.
	id := 'weapon.ranged.pathfinder'.
	revision := catalog activeWeaponRevisionFor: id.
	self
		assert: (revision sockets collect: #mountKind)
		equals: #(optics magazine muzzle).
	self
		assert: (revision sockets allSatisfy: [ :socket | socket interface isNil ]).
	self
		assert: (revision talents allSatisfy: [ :talent | talent isKindOf: CIItemTalent ]).
	self assert: (revision rollTalentUsing: [ 0 ]) id equals: 'optimist'.
	self assert: revision falloffPoints first damageFraction equals: 0.65.
	draft := catalog draftForWeapon: id.
	talentPicker := draft magritteDescription children
			detect: [ :field | field label = 'Talent pool' ].
	socketPicker := draft magritteDescription children
			detect: [ :field | field label = 'Sockets' ].
	alternate := talentPicker options detect: [ :talent | talent id = 'ranger' ].
	talentPicker write: {alternate} to: draft.
	socketPicker write: {socketPicker options first} to: draft.
	self should: [ draft sockets: #('optic') ] raise: Error.
	self should: [ draft talents: #('optimist') ] raise: Error.
	persisted := STON fromString: (STON toString: draft).
	self assert: persisted sockets first mountKind equals: #optics.
	self assert: persisted talents first id equals: 'ranger'.
	self assert: revision talents first id equals: 'optimist'.
	legacy := STON
			fromString: 'CIWeaponDefinitionRevision{#state:#baseline,#socketIdentifiers:[''optic''],#falloffPoints:[[72,65]]}'.
	self assert: legacy sockets first mountKind equals: #optics.
	self assert: legacy falloffPoints first damageFraction equals: 0.65
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testPerfectBackAndForthUsesOneBonusAcrossEquippedWeapons [
	| catalog store ids rows check shared |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	ids := #('weapon.smg.named.Interchange' 'weapon.rifle.named.Trader').
	rows := ids
			collect: [ :id | 
				| row |
				row := store
						grantItem: id
						type: id
						values: {'weaponDamage' -> 0.10} asDictionary
						from: catalog
						forOwner: 'back-and-forth'
						using: [ self error: 'Expected a fixed talent' ].
				row equippedSlotIdentifier: 'RangedWeapon'.
				row ].
	self startInventory.
	rows do: [ :row | service replaceReadRows: {row} forOwner: row itemIdentifier ].
	service replaceReadRows: rows forOwner: 'back-and-forth'.
	service stop.
	service := nil.
	self startInventory.
	check := [ :bonuses :rate :damage | 
		self assert: (bonuses at: #rateOfFire) closeTo: rate.
		self assert: (bonuses at: #weaponDamage) closeTo: damage ].
	ids
		do: [ :id | 
			| encounter |
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			self
				assert: (encounter
						recordWeaponSwapFrom: 'other'
						to: 'also-other'
						at: 0) isNil.
			check
				value: (encounter damageBonusesAt: 0)
				value: 0
				value: 0.
			check
				value: (encounter
						recordWeaponSwapFrom: 'other'
						to: id
						at: 1)
				value: 0.13
				value: 0.12.
			check
				value: (encounter
						recordWeaponSwapFrom: id
						to: 'other'
						at: 4)
				value: 0.05
				value: 0.045.
			check
				value: (encounter damageBonusesAt: 13.99)
				value: 0.05
				value: 0.045.
			check
				value: (encounter damageBonusesAt: 14)
				value: 0
				value: 0.
			check
				value: (encounter
						recordWeaponSwapFrom: 'other'
						to: id
						at: 15)
				value: 0.13
				value: 0.12.
			check
				value: (encounter damageBonusesAt: 25)
				value: 0
				value: 0 ].
	shared := service
			weaponTalentEncounterFor: ids first
			forVerifiedUser: 'back-and-forth'.
	self
		assert: (shared
				recordWeaponSwapFrom: ids first
				to: ids second
				at: 0)
		equals: #selectionRequired.
	check
		value: (shared damageBonusesAt: 0)
		value: 0
		value: 0.
	check
		value: (shared
				recordWeaponSwapFrom: ids first
				to: ids second
				applyingTalentFrom: ids first
				at: 0)
		value: 0.05
		value: 0.045.
	check
		value: (shared
				recordWeaponSwapFrom: ids second
				to: ids first
				applyingTalentFrom: ids first
				at: 1)
		value: 0.13
		value: 0.12.
	check
		value: (shared damageBonusesAt: 10.99)
		value: 0.13
		value: 0.12.
	check
		value: (shared damageBonusesAt: 11)
		value: 0
		value: 0
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testPerfectFlatlineCombatEventsForBothImportedWeapons [
	| catalog store ids |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	ids := #('weapon.assaultRifle.named.Kingbreaker' 'weapon.lmg.named.Dare').
	self startInventory.
	ids
		do: [ :id | 
			| row |
			row := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ self error: 'Expected a fixed talent' ].
			row equippedSlotIdentifier: 'RangedWeapon'.
			service replaceReadRows: {row} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	ids
		do: [ :id | 
			| encounter |
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: id
						targetPulsed: false
						at: 0)
				equals: 1.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: 'other'
						targetPulsed: true
						at: 0)
				equals: 1.
			self
				assert: 100
						* (encounter
								weaponDamageMultiplierOnHitFrom: id
								targetPulsed: true
								at: 0)
				closeTo: 120.
			encounter recordEnemyKillFrom: id at: 1.
			encounter recordEnemyKillFrom: 'other' at: 2.
			encounter recordEnemyKillFrom: id at: 3.
			self assert: (encounter consumeStatusOnEnemyHitFrom: id at: 3) isNil.
			encounter recordEnemyKillFrom: id at: 4.
			self assert: (encounter consumeStatusOnEnemyHitFrom: 'other' at: 5) isNil.
			self assert: (encounter consumeStatusOnEnemyHitFrom: id at: 5) equals: #pulse.
			self assert: (encounter consumeStatusOnEnemyHitFrom: id at: 6) isNil.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: id
						targetPulsed: true
						at: 6)
				closeTo: 1.20.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: id
						targetPulsed: false
						at: 7)
				equals: 1 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testPerfectFrenzyReloadEventsForBothImportedWeapons [
	| catalog store ids |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	ids := #('weapon.assaultRifle.named.Huntsman' 'weapon.lmg.named.Sleipner').
	self startInventory.
	ids
		do: [ :id | 
			| row |
			row := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ self error: 'Expected a fixed talent' ].
			row equippedSlotIdentifier: 'RangedWeapon'.
			service replaceReadRows: {row} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	ids
		withIndexDo: [ :id :index | 
			| encounter capacity expected bonuses |
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			capacity := #(31 56) at: index.
			expected := #(0.09 0.21) at: index.
			encounter
				recordReloadFrom: id
				magazineCapacity: capacity
				roundsBeforeReload: 1
				at: 0.
			encounter
				recordReloadFrom: 'other'
				magazineCapacity: capacity
				roundsBeforeReload: 0
				at: 1.
			self assert: ((encounter damageBonusesAt: 1) at: #rateOfFire) equals: 0.
			encounter
				recordReloadFrom: id
				magazineCapacity: capacity
				roundsBeforeReload: 0
				at: 2.
			bonuses := encounter damageBonusesAt: 2.
			self assert: (bonuses at: #weaponDamage) closeTo: expected.
			self assert: (bonuses at: #rateOfFire) closeTo: expected.
			self
				assert: ((encounter damageBonusesAt: 10.99) at: #weaponDamage)
				closeTo: expected.
			bonuses := encounter damageBonusesAt: 11.
			self assert: (bonuses at: #weaponDamage) equals: 0.
			self assert: (bonuses at: #rateOfFire) equals: 0.
			encounter
				recordReloadFrom: id
				magazineCapacity: 8
				roundsBeforeReload: 0
				at: 12.
			self
				assert: ((encounter damageBonusesAt: 12) at: #weaponDamage)
				closeTo: 0.03 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testPerfectKillerCombatEventsForBothImportedWeapons [
	| catalog store ids |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	ids := #('weapon.assaultRifle.named.Caretaker' 'weapon.smg.named.DarkWinter').
	self startInventory.
	ids
		do: [ :id | 
			| row |
			row := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ self error: 'Expected a fixed talent' ].
			row equippedSlotIdentifier: 'RangedWeapon'.
			service replaceReadRows: {row} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	ids
		do: [ :id | 
			| encounter |
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			encounter
				recordEnemyHitFrom: id
				critical: true
				at: 0.
			encounter
				recordEnemyKillFrom: 'other'
				critical: true
				at: 1.
			encounter recordEnemyKillFrom: id at: 2.
			self
				assert: ((encounter damageBonusesAt: 2) at: #criticalHitDamage)
				equals: 0.
			encounter
				recordEnemyKillFrom: id
				critical: true
				at: 3.
			self
				assert: ((encounter damageBonusesAt: 3) at: #criticalHitDamage)
				equals: 0.90.
			self
				assert: ((encounter damageBonusesAt: 12.99) at: #criticalHitDamage)
				equals: 0.90.
			self
				assert: ((encounter damageBonusesAt: 13) at: #criticalHitDamage)
				equals: 0.
			encounter
				recordEnemyKillFrom: id
				critical: true
				at: 14.
			self
				assert: ((encounter damageBonusesAt: 14) at: #criticalHitDamage)
				equals: 0.90 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testPerfectPrecisionStrikeCombatEventsForBothImportedWeapons [
	| catalog store ids |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	ids := #('weapon.assaultRifle.named.TheDrill' 'weapon.lmg.named.Cricket').
	self startInventory.
	ids
		do: [ :id | 
			| row |
			row := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ self error: 'Expected a fixed talent' ].
			row equippedSlotIdentifier: 'RangedWeapon'.
			service replaceReadRows: {row} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	ids
		do: [ :id | 
			| encounter |
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			encounter
				recordEnemyKillFrom: id
				distanceMetres: 20
				at: 0.
			encounter
				recordEnemyKillFrom: 'other'
				distanceMetres: 21
				at: 0.
			self
				assert: (encounter
						recordEnemyHitFrom: id
						distanceMetres: 20
						at: 1)
				equals: 0.
			3
				timesRepeat: [ encounter
						recordEnemyKillFrom: id
						distanceMetres: 20.01
						at: 2 ].
			self
				assert: (encounter
						recordEnemyHitFrom: id
						distanceMetres: 20.01
						at: 3)
				equals: 0.
			self
				assert: (encounter
						recordEnemyHitFrom: 'other'
						distanceMetres: 20
						at: 3)
				equals: 0.
			self
				assert: (encounter
						recordEnemyHitFrom: id
						distanceMetres: 20
						at: 4)
				equals: 2.
			self
				assert: 100 * (encounter precisionStrikeDamageMultiplierAgainstEnemyAtMetres: 20 at: 4)
				closeTo: 135.
			self
				assert: (encounter precisionStrikeDamageMultiplierAgainstEnemyAtMetres: 20.01 at: 4)
				equals: 1.
			self
				assert: (encounter precisionStrikeDamageMultiplierAgainstEnemyAtMetres: 10 at: 8.99)
				closeTo: 1.35.
			self
				assert: (encounter precisionStrikeDamageMultiplierAgainstEnemyAtMetres: 10 at: 9)
				equals: 1.
			self
				assert: (encounter
						recordEnemyHitFrom: id
						distanceMetres: 10
						at: 9)
				equals: 0.
			encounter
				recordEnemyKillFrom: id
				distanceMetres: 30
				at: 10.
			self
				assert: (encounter
						recordEnemyHitFrom: id
						distanceMetres: 10
						at: 11)
				equals: 1 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testPerfectPressurePointCombatEventsForBothImportedWeapons [
	| catalog store ids |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	ids := #('weapon.assaultRifle.named.Goalie' 'weapon.lmg.named.Rusty').
	self startInventory.
	ids
		do: [ :id | 
			| row |
			row := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ self error: 'Expected a fixed talent' ].
			row equippedSlotIdentifier: 'RangedWeapon'.
			service replaceReadRows: {row} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	ids
		do: [ :id | 
			| encounter |
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: id
						targetStatusAffected: false
						at: 0)
				equals: 1.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: 'other'
						targetStatusAffected: true
						at: 1)
				equals: 1.
			self
				assert: 100
						* (encounter
								weaponDamageMultiplierOnHitFrom: id
								targetStatusAffected: true
								at: 2)
				closeTo: 120.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: id
						targetStatusAffected: false
						at: 3)
				equals: 1.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: id
						targetStatusAffected: true
						at: 4)
				closeTo: 1.20 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testPerfectSledgehammerCombatEventsForBothImportedWeapons [
	| catalog store standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'sledgehammer' ].
	specs := {{standard id.
				'sledgehammer'.
				1.15.
				0.80}.
			#('weapon.shotgun.named.Lefty' 'weapon.shotgun.named.Lefty.talent' 1.40 0.90).
			#('weapon.rifle.named.StageLeft' 'weapon.rifle.named.StageLeft.talent' 1.40 0.90)}.
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			service replaceReadRows: {item} forOwner: id.
			service
				equipWeapon: id
				inSlot: (catalog typeAt: id) slotIdentifier
				forVerifiedUser: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| id encounter mark |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			self
				assert: (encounter
						recordGrenadeDamage: 0
						toEnemy: 'enemy-a'
						from: id
						at: 0) isNil.
			self
				assert: (encounter
						recordGrenadeDamage: 100
						toEnemy: 'enemy-a'
						from: 'other'
						at: 1) isNil.
			self
				assert: (encounter
						recordGrenadeDamage: 100
						toEnemy: nil
						from: id
						at: 1) isNil.
			mark := encounter
					recordGrenadeDamage: 100
					toEnemy: 'enemy-b'
					from: id
					at: 2.
			self assert: (mark at: #target) equals: 'enemy-b'.
			self assert: (mark at: #damageToArmorTakenMultiplier) closeTo: spec third.
			self assert: (mark at: #movementSpeedMultiplier) closeTo: spec fourth.
			self assert: (mark at: #durationSeconds) equals: 10.
			self
				assert: (encounter
						sledgehammerDamageMultiplierOn: 'enemy-a'
						layer: #armor
						at: 2)
				equals: 1.
			self
				assert: (encounter
						sledgehammerDamageMultiplierOn: 'enemy-b'
						layer: #health
						at: 2)
				equals: 1.
			self
				assert: (encounter
						sledgehammerDamageMultiplierOn: 'enemy-b'
						layer: #armor
						at: 2)
				closeTo: spec third.
			self
				assert: (encounter
						sledgehammerDamageMultiplierOn: 'enemy-b'
						layer: #armorPlating
						at: 11.99)
				closeTo: spec third.
			self
				assert: (encounter
						sledgehammerDamageMultiplierOn: 'enemy-b'
						layer: #armor
						at: 12)
				equals: 1.
			self assert: (encounter sledgehammerMarkOn: 'enemy-b' at: 12) isNil ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testPerfectStabilizeShotEventsForBothImportedWeapons [
	| catalog store ids |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	ids := #('weapon.assaultRifle.named.BornGreat' 'weapon.smg.named.GrownGreat').
	self startInventory.
	ids
		do: [ :id | 
			| row |
			row := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ self error: 'Expected a fixed talent' ].
			row equippedSlotIdentifier: 'RangedWeapon'.
			service replaceReadRows: {row} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	ids
		do: [ :id | 
			| encounter check |
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			check := [ :seconds :expected | 
				| bonuses |
				bonuses := encounter stabilizeBonusesAt: seconds.
				self assert: (bonuses at: #accuracy) closeTo: expected.
				self assert: (bonuses at: #stability) closeTo: expected ].
			encounter
				recordEnemyHitFrom: id
				critical: false
				at: 0.
			encounter recordWeaponShotFrom: 'other' at: 0.
			check value: 0 value: 0.
			encounter recordWeaponShotFrom: id at: 1.
			check value: 1 value: 0.01.
			76 timesRepeat: [ encounter recordWeaponShotFrom: id at: 2 ].
			check value: 2 value: 0.75.
			encounter recordWeaponStoppedShootingFrom: 'other' at: 3.
			check value: 9 value: 0.75.
			encounter recordWeaponStoppedShootingFrom: id at: 10.
			check value: 15.99 value: 0.75.
			check value: 16 value: 0.
			encounter recordWeaponShotFrom: id at: 17.
			check value: 17 value: 0.01 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testPerfectThunderStrikeCombatEventsForBothImportedWeapons [
	| catalog store ids |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	ids := #('weapon.lmg.named.BigShow' 'weapon.smg.named.Cabaret').
	self startInventory.
	ids
		do: [ :id | 
			| row |
			row := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ self error: 'Expected a fixed talent' ].
			row equippedSlotIdentifier: 'RangedWeapon'.
			service replaceReadRows: {row} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	ids
		do: [ :id | 
			| encounter |
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: id
						targetShocked: false
						at: 0)
				equals: 1.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: 'other'
						targetShocked: true
						at: 1)
				equals: 1.
			self
				assert: 100
						* (encounter
								weaponDamageMultiplierOnHitFrom: id
								targetShocked: true
								at: 2)
				closeTo: 135.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: id
						targetShocked: false
						at: 3)
				equals: 1.
			self
				assert: (encounter
						weaponDamageMultiplierOnHitFrom: id
						targetShocked: true
						at: 4)
				closeTo: 1.35.
			2 timesRepeat: [ encounter recordEnemyKillFrom: id at: 5 ].
			self assert: (encounter consumeStatusOnEnemyHitFrom: id at: 6) isNil.
			encounter recordEnemyKillFrom: id at: 7.
			self assert: (encounter consumeStatusOnEnemyHitFrom: id at: 8) equals: #shock.
			self assert: (encounter consumeStatusOnEnemyHitFrom: id at: 9) isNil ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testPerfectlyMeasuredShotEventsForBothImportedWeapons [
	| catalog store ids |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	ids := #('weapon.lmg.named.GearShift' 'weapon.smg.named.TheApartment').
	self startInventory.
	ids
		do: [ :id | 
			| row |
			row := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ self error: 'Expected a fixed talent' ].
			row equippedSlotIdentifier: 'RangedWeapon'.
			service replaceReadRows: {row} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	ids
		do: [ :id | 
			| encounter shot |
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			shot := [ :capacity :remaining :seconds | 
				encounter
					recordWeaponShotFrom: id
					magazineCapacity: capacity
					roundsBeforeShot: remaining
					at: seconds ].
			self
				assert: (encounter
						recordWeaponShotFrom: 'other'
						magazineCapacity: 30
						roundsBeforeShot: 30
						at: 0) isNil.
			self
				assert: (shot
						value: 30
						value: 30
						value: 1)
				equals: {#rateOfFire -> 0.25.
						#weaponDamage -> -0.30} asDictionary.
			self
				assert: (shot
						value: 30
						value: 16
						value: 2)
				equals: {#rateOfFire -> 0.25.
						#weaponDamage -> -0.30} asDictionary.
			self
				assert: (shot
						value: 30
						value: 15
						value: 3)
				equals: {#rateOfFire -> -0.18.
						#weaponDamage -> 0.38} asDictionary.
			self
				assert: (shot
						value: 30
						value: 1
						value: 4)
				equals: {#rateOfFire -> -0.18.
						#weaponDamage -> 0.38} asDictionary.
			self
				assert: (shot
						value: 30
						value: 0
						value: 5) isNil.
			self
				assert: ((shot
						value: 31
						value: 17
						value: 6) at: #weaponDamage)
				equals: -0.30.
			self
				assert: (shot
						value: 31
						value: 16
						value: 7) isNil.
			self
				assert: ((shot
						value: 31
						value: 15
						value: 8) at: #weaponDamage)
				equals: 0.38 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testPerfectlyStrainedFiringEventsForBothImportedWeapons [
	| catalog store ids |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	ids := #('weapon.lmg.named.TheHeadlinegrabber' 'weapon.smg.named.ColdRelations').
	self startInventory.
	ids
		do: [ :id | 
			| row |
			row := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ self error: 'Expected a fixed talent' ].
			row equippedSlotIdentifier: 'RangedWeapon'.
			service replaceReadRows: {row} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	ids
		do: [ :id | 
			| encounter bonus |
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			bonus := [ :seconds | (encounter damageBonusesAt: seconds) at: #criticalHitDamage ].
			encounter recordWeaponStartedShootingFrom: 'other' at: 0.
			self assert: (bonus value: 1) equals: 0.
			encounter recordWeaponStartedShootingFrom: id at: 2.
			self assert: (bonus value: 2.49) equals: 0.
			self assert: (bonus value: 2.50) closeTo: 0.10.
			encounter recordWeaponStartedShootingFrom: id at: 2.75.
			encounter recordWeaponStoppedShootingFrom: 'other' at: 3.
			self assert: (bonus value: 3) closeTo: 0.20.
			self assert: (bonus value: 5.99) closeTo: 0.70.
			self assert: (bonus value: 6) closeTo: 0.80.
			self assert: (bonus value: 8) closeTo: 0.80.
			encounter recordWeaponStoppedShootingFrom: id at: 9.
			self assert: (bonus value: 9) equals: 0.
			encounter recordWeaponStartedShootingFrom: id at: 10.
			self assert: (bonus value: 10.49) equals: 0.
			self assert: (bonus value: 10.50) closeTo: 0.10 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testPerpetuationCombatEventsAfterReload [
	| catalog store ordinary specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	ordinary := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'perpetuation' ].
	specs := {{ordinary id.
				'perpetuation'.
				20}.
			{'weapon.rifle.named.EverlastingGaze'.
				'weapon.rifle.named.EverlastingGaze.talent'.
				16}}.
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			service replaceReadRows: {item} forOwner: id.
			service
				equipWeapon: id
				inSlot: (catalog typeAt: id) slotIdentifier
				forVerifiedUser: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| id cooldown encounter |
			id := spec first.
			cooldown := spec third.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			self assert: (encounter perpetuationBonusOnOwnerStatusAppliedAt: 0) equals: 0.
			self deny: (encounter recordPerpetuationHeadshotFrom: 'other' at: 0).
			self assert: (encounter recordPerpetuationHeadshotFrom: id at: 1).
			self
				assert: (encounter perpetuationReadyAtDescription read: encounter)
				equals: 1 + cooldown.
			self
				assert: (encounter perpetuationBonusOnOwnerStatusAppliedAt: 2)
				equals: 0.75.
			self assert: (encounter perpetuationBonusOnOwnerStatusAppliedAt: 2) equals: 0.
			self deny: (encounter recordPerpetuationHeadshotFrom: id at: cooldown).
			self assert: (encounter recordPerpetuationHeadshotFrom: id at: 1 + cooldown).
			self
				deny: (encounter recordPerpetuationHeadshotFrom: id at: 2 + (2 * cooldown)).
			self
				assert: (encounter perpetuationBonusOnOwnerStatusAppliedAt: 2 + (2 * cooldown))
				equals: 0.75.
			self
				assert: (encounter recordPerpetuationHeadshotFrom: id at: 2 + (2 * cooldown)) ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testPerturbCombatEvents [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.assaultRifle.exotic.Agitator' 'weapon.assaultRifle.exotic.Agitator.talent')).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: (catalog typeAt: id) slotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id check |
			id := spec first.
			encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
			check := [ :shooter :time :rate :damage :threat | 
				| shot |
				shot := encounter perturbShotFrom: shooter at: time.
				self assert: (shot at: #rateOfFire) closeTo: rate.
				self assert: (shot at: #weaponDamage) closeTo: damage.
				self assert: (shot at: #threatMultiplier) closeTo: threat ].
			encounter
				recordPerturbSwapFrom: id
				to: 'other'
				at: 1.
			check
				valueWithArguments: {'other'.
						2.
						0.
						0.
						0.5}.
			encounter
				recordPerturbSwapFrom: 'other'
				to: id
				at: 10.
			check
				valueWithArguments: {id.
						10.
						0.
						0.
						1}.
			encounter
				recordPerturbSwapFrom: id
				to: 'other'
				at: 11.
			encounter
				recordPerturbSwapFrom: 'other'
				to: 'third'
				at: 20.
			encounter
				recordPerturbSwapFrom: 'third'
				to: id
				at: 21.
			check
				valueWithArguments: {id.
						21.
						0.25.
						0.30.
						2}.
			encounter
				recordPerturbSwapFrom: id
				to: 'other'
				at: 22.
			check
				valueWithArguments: {'other'.
						22.
						0.
						0.
						0.5}.
			encounter
				recordPerturbSwapFrom: 'other'
				to: id
				at: 23.
			check
				valueWithArguments: {id.
						23.
						0.
						0.
						1}.
			encounter
				recordPerturbSwapFrom: id
				to: 'other'
				at: 24.
			encounter
				recordPerturbSwapFrom: 'other'
				to: id
				at: 34.
			check
				valueWithArguments: {id.
						53.99.
						0.25.
						0.30.
						2}.
			check
				valueWithArguments: {id.
						54.
						0.
						0.
						1} ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testPestilenceCombatEventsAfterReload [
	| catalog type store id item encounter hit rate stack |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'weapon.lmg.exotic.Pestilence'.
	store := CIInventoryReadStore new.
	id := 'generated-pestilence'.
	self startInventory.
	item := store
			grantItem: id
			type: type id
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			forOwner: id
			using: [ 0.5 ].
	self assert: item talentIdentifier equals: type id , '.talent'.
	service replaceReadRows: {item} forOwner: id.
	service
		equipWeapon: id
		inSlot: type slotIdentifier
		forVerifiedUser: id.
	service stop.
	service := nil.
	self startInventory.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: encounter evidence equals: 'Weapons Named + Exotics!E126'.
	hit := [ :target :damage :time | 
		encounter
			recordPlagueHitFrom: id
			on: target
			weaponDamage: damage
			at: time ].
	rate := [ :target :time | encounter plagueDamagePerSecondOn: target at: time ].
	self
		assert: (encounter
				recordPlagueHitFrom: 'other'
				on: 'source'
				weaponDamage: 200
				at: 0) isNil.
	self
		assert: (hit
				value: nil
				value: 200
				value: 0) isNil.
	self assert: (rate value: 'source' value: 0) equals: 0.
	stack := hit
			value: 'source'
			value: 200
			value: 0.
	self assert: (stack damageDescription read: stack) equals: 200.
	self assert: (stack expiresAtDescription read: stack) equals: 10.
	self assert: (rate value: 'source' value: 0) equals: 20.
	hit
		value: 'source'
		value: 100
		value: 2.
	self assert: (rate value: 'source' value: 2) equals: 30.
	self assert: (rate value: 'recipient' value: 2) equals: 0.
	self
		assert: (encounter
				recordPlagueDeathOf: 'source'
				transferTo: 'recipient'
				distance: 25
				at: 4)
		equals: 2.
	self assert: (rate value: 'source' value: 4) equals: 0.
	self assert: (rate value: 'recipient' value: 9.99) equals: 30.
	self assert: (rate value: 'recipient' value: 10) equals: 10.
	self
		assert: (encounter
				recordPlagueDeathOf: 'recipient'
				transferTo: 'outside'
				distance: 25.01
				at: 11)
		equals: 0.
	self assert: (rate value: 'recipient' value: 11) equals: 0.
	self assert: (rate value: 'outside' value: 11) equals: 0.
	49
		timesRepeat: [ hit
				value: 'cap'
				value: 100
				value: 12 ].
	self
		assert: (hit
				value: 'cap'
				value: 100
				value: 12) notNil.
	self
		assert: (hit
				value: 'cap'
				value: 200
				value: 13) isNil.
	self assert: (rate value: 'cap' value: 13) equals: 500.
	2
		timesRepeat: [ hit
				value: 'occupied'
				value: 200
				value: 14 ].
	self
		assert: (encounter
				recordPlagueDeathOf: 'cap'
				transferTo: 'occupied'
				distance: 24
				at: 15)
		equals: 48.
	self assert: (rate value: 'occupied' value: 15) equals: 520.
	self assert: (rate value: 'occupied' value: 22) equals: 40.
	self assert: (rate value: 'occupied' value: 24) equals: 0.
	self
		assert: (encounter
				recordPlagueDeathOf: 'occupied'
				transferTo: 'other'
				distance: 1
				at: 24)
		equals: 0.
	hit
		value: 'no-recipient'
		value: 100
		value: 25.
	self
		assert: (encounter
				recordPlagueDeathOf: 'no-recipient'
				transferTo: nil
				distance: nil
				at: 26)
		equals: 0.
	self assert: (rate value: 'no-recipient' value: 26) equals: 0.
	hit
		value: 'fresh'
		value: 100
		value: 27.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: (rate value: 'fresh' value: 0) equals: 0
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testPetrovThresholdsAndNamedLinks [
	| catalog family runner store evaluator rows |
	catalog := CIGameItemTypes buildCatalog.
	family := catalog
			gearFamilyAt: (CIWorkbookFamilyData brandIdentifierFor: 'Petrov Defense Group').
	runner := CIGearCatalogRunner new.
	store := CIInventoryReadStore new.
	evaluator := CILoadoutFamilyEvaluator new.
	rows := #('Mask' 'Gloves' 'KneePads')
			collect: [ :slot | 
				| definition row |
				definition := catalog activeDefinitions
						detect: [ :each | 
							(each isKindOf: CIWorkbookFamilyGearType)
								and: [ each gearFamily == family and: [ each gearSlotIdentifier = slot ] ] ].
				row := store
						grantItem: definition id
						type: definition id
						values: (runner
								generationValuesFor: definition generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'petrov'.
				row equippedSlotIdentifier: slot.
				row ].
	#(pve pvp)
		do: [ :mode | 
			(0 to: 3)
				do: [ :count | 
					| activation |
					activation := (evaluator
							evaluateRows: (rows first: count)
							catalogue: catalog
							mode: mode) detect: [ :each | each family == family ].

					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #stat) asArray
						equals: (#(lmgDamage weaponHandling ammoCapacity) first: count).
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: (#(0.12 0.15 0.50) first: count) ] ].
	#('Vedmedytsya Vest' 'Contractor’s Gloves')
		do: [ :name | 
			| variant description |
			variant := catalog
					typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier.
			description := variant magritteDescription children
					detect: [ :each | each label = 'Gear family' ].
			self assert: (description read: variant) identicalTo: family ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testPositionAndDamageGearTalentsAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'glassCannon' ].
	specs := {{standard id.
				'glassCannon'.
				#glassCannon.
				#(1.25 1.50).
				#(1.20 1.40)}.
			#('gear.chest.named.TheSacrifice' 'perfectGlassCannon' glassCannon #(1.30 1.60) #(1.25 1.50)).
			{standard id.
				'spotter'.
				#spotter.
				#(1.15).
				#(1.10)}.
			#('gear.chest.named.Closer' 'perfectSpotter' spotter #(1.20) #(1.15)).
			{standard id.
				'braced'.
				#braced.
				#(0.45).
				#(0.42)}.
			#('gear.chest.named.VedmedytsyaVest' 'perfectBraced' braced #(0.50) #(0.58))}.
	self startInventory.
	specs
		do: [ :spec | 
			| type id pool roll item |
			type := catalog typeAt: spec first.
			id := spec second.
			pool := catalog talentPoolFor: type id.
			roll := ((pool indexOf: id) - 0.5) / pool size.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Chest'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| id |
			id := spec second.
			#(pve pvp)
				with: {spec fourth.
						spec fifth}
				do: [ :mode :expected | 
					| encounter |
					encounter := service
							gearTalentEncounterFor: id
							forVerifiedUser: id
							mode: mode.
					spec third
						caseOf: {[ #glassCannon ]
									-> [ self
											assert: encounter glassCannonDealtDamageMultiplier
											closeTo: expected first.
										self
											assert: encounter glassCannonTakenDamageMultiplier
											closeTo: expected second ].
								[ #spotter ]
									-> [ self
											assert: (encounter spotterWeaponAndGadgetDamageMultiplierAgainstPulsed: false)
											equals: 1.
										self
											assert: (encounter spotterWeaponAndGadgetDamageMultiplierAgainstPulsed: true)
											closeTo: expected first ].
								[ #braced ]
									-> [ self assert: (encounter bracedWeaponHandlingBonusAt: 0) equals: 0.
										encounter coverState: #inCover at: 1.
										self
											assert: (encounter bracedWeaponHandlingBonusAt: 1)
											closeTo: expected first.
										encounter coverState: #exposed at: 2.
										self assert: (encounter bracedWeaponHandlingBonusAt: 2) equals: 0 ]} ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testProtectedReloadAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'protectedReload' ].
	specs := {{standard id.
				'protectedReload'.
				#(20 18 9).
				#(10 12 0)}.
			#('gear.chest.named.Sleight' 'perfectProtectedReload' #(40 30 0) #(15 12 0))}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Chest'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			#(pve pvp)
				do: [ :mode | 
					| encounter profile bonus range |
					encounter := service
							gearTalentEncounterFor: spec second
							forVerifiedUser: spec second
							mode: mode.
					profile := mode = #pve ifTrue: [ spec third ] ifFalse: [ spec fourth ].
					bonus := [ :role :reloading :cores | 
						encounter
							protectedReloadBonusArmorRangeFor: role
							reloading: reloading
							wearerArmor: 100
							armorCoreCount: cores ].
					self
						assert: (bonus
								value: #self
								value: false
								value: 6)
						equals: #(0 0).
					self
						assert: (bonus
								value: #enemy
								value: true
								value: 6)
						equals: #(0 0).
					range := bonus
							value: #self
							value: true
							value: 0.
					self assert: range first closeTo: profile first.
					self assert: range last closeTo: profile first.
					self
						assert: (bonus
								value: #ally
								value: true
								value: 0)
						equals: #(0 0).
					range := bonus
							value: #ally
							value: true
							value: 3.
					self assert: range first closeTo: profile third.
					self
						assert: range last
						closeTo: (profile third = 0 ifTrue: [ profile second ] ifFalse: [ profile third ]).
					range := bonus
							value: #ally
							value: true
							value: 6.
					self assert: range first closeTo: profile second.
					self assert: range last closeTo: profile second.
					self
						assert: (bonus
								value: #ally
								value: false
								value: 6)
						equals: #(0 0).
					self
						assert: (bonus
								value: #self
								value: false
								value: 0)
						equals: #(0 0) ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testProtectorAfterReload [
	| catalog store runner standard pool item encounter grant |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'protector' ].
	self
		assert: (catalog talentReferenceAt: 'Gear Talents!D41') perfectTalentIdentifier isNil.
	self assert: ((catalog talentAt: 'protector') parametersForMode: #pvp) isNil.
	pool := catalog talentPoolFor: standard id.
	item := store
			grantItem: 'protector-pack'
			type: standard id
			values: (runner
					generationValuesFor: standard generationLayout
					layoutBoundary: #maximum)
			from: catalog
			forOwner: 'protector-owner'
			using: [ ((pool indexOf: 'protector') - 0.5) / pool size ].
	self assert: item talentIdentifier equals: 'protector'.
	item equippedSlotIdentifier: 'Backpack'.
	self startInventory.
	service replaceReadRows: {item} forOwner: 'protector-owner'.
	service stop.
	service := nil.
	self startInventory.
	encounter := service
			pveGearTalentEncounterFor: 'protector-pack'
			forVerifiedUser: 'protector-owner'.
	self
		assertEmpty: (encounter
				recordProtectorShieldDamage: 0
				wearerArmor: 100
				at: 0).
	grant := encounter
			recordProtectorShieldDamage: 1
			wearerArmor: 100
			at: 0.
	self assert: (grant at: #selfBonusArmor) closeTo: 5.
	self assert: (grant at: #otherAllyBonusArmor) closeTo: 15.
	self assert: (grant at: #durationSeconds) equals: 3.
	self
		assertEmpty: (encounter
				recordProtectorShieldDamage: 1
				wearerArmor: 100
				at: 2.99).
	grant := encounter
			recordProtectorShieldDamage: 1
			wearerArmor: 200
			at: 3.
	self assert: (grant at: #selfBonusArmor) closeTo: 10.
	self assert: (grant at: #otherAllyBonusArmor) closeTo: 30.
	self
		assertEmpty: (encounter
				recordProtectorShieldDamage: 1
				wearerArmor: 200
				at: 3)
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testPrototypeConversionRequiresEligibleQualityLevelAndGrade [
	| catalog rule capacitor |
	catalog := CIGameItemTypes buildCatalog.
	rule := catalog attributeCatalogue ruleAt: 'prototype.conversion'.
	capacitor := catalog weaponReferences
			detect: [ :reference | reference name = 'Capacitor' and: [ reference kind = #exotic ] ].
	self assert: rule sourceQualities equals: #(highEnd named gearSet).
	self assert: rule requiredItemLevel equals: 40.
	self assert: rule requiredItemGrade equals: 30.
	self assert: rule requiredPrototypeCores equals: 1.
	self
		deny: (rule
				eligibilityForQuality: capacitor kind
				itemLevel: 40
				itemGrade: 30
				itemEligible: nil).
	self
		deny: (rule
				eligibilityForQuality: #highEnd
				itemLevel: 39
				itemGrade: 30
				itemEligible: true).
	self
		deny: (rule
				eligibilityForQuality: #highEnd
				itemLevel: 40
				itemGrade: 29
				itemEligible: true).
	self
		deny: (rule
				eligibilityForQuality: #gearSet
				itemLevel: 40
				itemGrade: 30
				itemEligible: false).
	self
		assert: (rule
				eligibilityForQuality: #named
				itemLevel: 40
				itemGrade: 30
				itemEligible: nil) isNil.
	self
		assert: (rule
				eligibilityForQuality: #highEnd
				itemLevel: nil
				itemGrade: 30
				itemEligible: true) isNil.
	self
		assert: (rule
				eligibilityForQuality: #highEnd
				itemLevel: 40
				itemGrade: 30
				itemEligible: true)
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testProvidenceThresholdsAndNamedLinks [
	| catalog family runner store evaluator rows |
	catalog := CIGameItemTypes buildCatalog.
	family := catalog
			gearFamilyAt: (CIWorkbookFamilyData brandIdentifierFor: 'Providence Defense').
	runner := CIGearCatalogRunner new.
	store := CIInventoryReadStore new.
	evaluator := CILoadoutFamilyEvaluator new.
	rows := #('Mask' 'Gloves' 'KneePads')
			collect: [ :slot | 
				| definition row |
				definition := catalog activeDefinitions
						detect: [ :each | 
							(each isKindOf: CIWorkbookFamilyGearType)
								and: [ each gearFamily == family and: [ each gearSlotIdentifier = slot ] ] ].
				row := store
						grantItem: definition id
						type: definition id
						values: (runner
								generationValuesFor: definition generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'providence'.
				row equippedSlotIdentifier: slot.
				row ].
	#(pve pvp)
		do: [ :mode | 
			(0 to: 3)
				do: [ :count | 
					| activation |
					activation := (evaluator
							evaluateRows: (rows first: count)
							catalogue: catalog
							mode: mode) detect: [ :each | each family == family ].

					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #stat) asArray
						equals: (#(headshotDamage criticalHitChance criticalHitDamage) first: count).
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: ((mode = #pve ifTrue: [ #(0.13 0.08 0.13) ] ifFalse: [ #(0.06 0.08 0.20) ])
								first: count) ] ].
	#('The Gift' 'The Sacrifice')
		do: [ :name | 
			| variant description |
			variant := catalog
					typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier.
			description := variant magritteDescription children
					detect: [ :each | each label = 'Gear family' ].
			self assert: (description read: variant) identicalTo: family ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testProvocatorGeneratesAndReloads [
	| catalog type layout talent path store item |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'gear.chest.exotic.Provocator'.
	layout := type generationLayout.
	talent := (type magritteDescription children
			detect: [ :description | description label = 'Fixed talent' ]) read: type.
	self assert: talent identicalTo: (catalog talentAt: 'challenger').
	self assert: (talent parameters at: #enemyRadiusMetres) equals: 20.
	self assert: (talent parameters at: #damageResistance) equals: 0.25.
	self assert: (layout slots collect: #role) equals: #(core minor minor).
	self assert: (layout slots collect: #minimum) equals: #(16594 1689 0.05).
	self assert: (layout slots collect: #maximum) equals: #(170000 4925 0.10).
	self assert: (layout modSockets collect: #id) equals: #('gearMod1').
	path := (directory / 'provocator.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	store
		grantItem: 'provocator'
		type: type id
		values: {'core' -> 50000.
				'minor1' -> 1689.
				'minor2' -> 0.10} asDictionary
		from: catalog
		forOwner: 'provocator-owner'.
	item := ((CIInventorySnapshotStore at: path)
			allRowsForOwner: 'provocator-owner') first.
	self assert: item talentIdentifier equals: talent id.
	self assert: (item rolledAttributes collect: #value) equals: #(1689 0.10).
	self assert: item modSlots size equals: 1
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testProxyGeneratesWithFixedPerfectlyTamperProof [
	| catalog reference values proxy |
	catalog := CIGameItemTypes buildCatalog.
	reference := catalog namedGearReferenceAt: 'Proxy'.
	self
		assert: reference itemDefinitionIdentifier
		equals: 'gear.backpack.named.Proxy'.
	self assert: (catalog talentAt: 'tamperProof') eligibility equals: #Chest.
	self
		assert: (catalog talentAt: 'perfectlyTamperProof') eligibility
		equals: #Backpack.
	values := Dictionary new
			at: 'core' put: 50000;
			at: 'minor1'
				put: (CIGearAttributeRoll attribute: 'gear.minor.criticalHitChance' value: 0.05);
			at: 'minor2'
				put: (CIGearAttributeRoll attribute: 'gear.minor.criticalHitDamage' value: 0.10);
			yourself.
	proxy := CIInventoryReadStore new
			grantItem: 'proxy'
			type: reference itemDefinitionIdentifier
			values: values
			from: catalog
			forOwner: 'owner'
			using: [ self error: 'Fixed talent must not draw' ].
	self assert: proxy talentIdentifier equals: 'perfectlyTamperProof'.
	self assert: proxy gearSlotIdentifier equals: 'Backpack'.
	self assert: proxy modSlots size equals: 1
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testPummelCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.shotgun.DoubleBarrelShotgun' 'pummel' 3) #('weapon.shotgun.named.Tsunami' 'weapon.shotgun.named.Tsunami.talent' 2) #('weapon.shotgun.named.Enforcer' 'weapon.shotgun.named.Enforcer.talent' 2)).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: (catalog typeAt: id) slotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id effect bonus |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			bonus := [ :seconds | (encounter damageBonusesAt: seconds) at: #weaponDamage ].
			self assert: (encounter recordEnemyKillFrom: id at: 0) isNil.
			self assert: (encounter recordEnemyKillFrom: 'other' at: 1) isNil.
			spec third - 1
				timesRepeat: [ self assert: (encounter recordEnemyKillFrom: id at: 2) isNil ].
			self assert: (bonus value: 2) equals: 0.
			effect := encounter recordEnemyKillFrom: id at: 3.
			self assert: (effect at: #refillMagazine).
			self assert: (bonus value: 3) closeTo: 0.40.
			self assert: (bonus value: 12.99) closeTo: 0.40.
			self assert: (bonus value: 13) equals: 0.
			spec third - 1
				timesRepeat: [ self assert: (encounter recordEnemyKillFrom: id at: 14) isNil ].
			self assert: ((encounter recordEnemyKillFrom: id at: 15) at: #refillMagazine) ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testPumpedUpCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.shotgun.DoubleBarrelShotgun' 'pumpedUp' 0.012 25) #('weapon.shotgun.named.Boomstick' 'weapon.shotgun.named.Boomstick.talent' 0.06 5)).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: (catalog typeAt: id) slotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id bonus |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			bonus := [ :seconds | (encounter damageBonusesAt: seconds) at: #weaponDamage ].
			encounter
				recordReloadFrom: 'other'
				magazineCapacity: 5
				roundsBeforeReload: 0
				at: 0.
			self assert: (bonus value: 0) equals: 0.
			encounter
				recordReloadFrom: id
				magazineCapacity: 5
				roundsBeforeReload: 1
				at: 1.
			self assert: (bonus value: 1) closeTo: spec third.
			spec fourth
				timesRepeat: [ encounter
						recordReloadFrom: id
						magazineCapacity: 5
						roundsBeforeReload: 0
						at: 2 ].
			self assert: (bonus value: 2) closeTo: 0.30.
			self assert: (bonus value: 10.99) closeTo: 0.30.
			self assert: (bonus value: 11) closeTo: spec third * (spec fourth - 1).
			self assert: (bonus value: 12) equals: 0.
			encounter
				recordReloadFrom: id
				magazineCapacity: 5
				roundsBeforeReload: 0
				at: 13.
			self assert: (bonus value: 13) closeTo: spec third ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testPvPGearTalentProfilesPreserveConflictsAndUseDocumentedOverrides [
	| catalog normal perfect resolved missing owner row encounter cover |
	catalog := self catalogWithPrototypeGearFixtures.
	normal := catalog talentAt: 'obliterate'.
	perfect := catalog talentAt: 'perfectObliterate'.
	self assert: ((normal parametersForMode: #pvp) at: #maxStacks) equals: 16.
	self assert: ((perfect parametersForMode: #pvp) at: #maxStacks) equals: 20.
	self assert: ((perfect parametersForMode: #pve) at: #maxStacks) equals: 24.
	resolved := (catalog talentAt: 'unbreakable') modeProfileFor: #pvp.
	self assert: resolved status equals: #documented.
	self
		assert: ((resolved sources at: 'Gear Talents!H14') includesSubstring: '50%').
	self
		assert: ((resolved sources at: 'Gear Talents!K14') includesSubstring: '30%').
	self
		assert: (resolved sources includesKey: 'Ubisoft TUY8S3.1 PvP breakdown p. 4').
	self
		assert: (((catalog talentAt: 'unbreakable') parametersForMode: #pvp)
				at: #armorRepairOnDepletion)
		equals: 0.20.
	missing := (catalog talentAt: 'creepingDeath') modeProfileFor: #pvp.
	self assert: missing status equals: #unspecified.
	self assert: (missing sources at: 'Gear Talents!K47') isNil.
	self startInventory.
	owner := 'pvp-talent-owner'.
	row := (catalog typeAt: 'gear.launch.vossAndVale.chest')
			inventoryItem: 'vest'
			values: (Dictionary new
					at: 'weaponDamage' put: 0.1;
					yourself)
			talentIdentifier: 'obliterate'.
	row equippedSlotIdentifier: 'Chest'.
	service replaceReadRows: {row} forOwner: owner.
	encounter := service
			gearTalentEncounterFor: 'vest'
			forVerifiedUser: owner
			mode: #pvp.
	20 timesRepeat: [ encounter recordEnemyShotCritical: true at: 0 ].
	self assert: (encounter totalWeaponDamageBonusAt: 0) closeTo: 0.16.
	self assert: (encounter totalWeaponDamageBonusAt: 10) equals: 0.
	cover := CIGearTalentEncounter
			talent: (catalog talentAt: 'perfectOverwatch')
			mode: #pvp.
	cover coverState: #inCover at: 0.
	self assert: ((cover squadDamageBonusesAt: 5) at: #weaponDamage) equals: 0.
	self assert: ((cover squadDamageBonusesAt: 6) at: #weaponDamage) equals: 0.18
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testRavenousCombatEventsAfterReload [
	| catalog type store id item encounter fire outcome |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'weapon.rifle.exotic.TheRavenous'.
	store := CIInventoryReadStore new.
	id := 'generated-ravenous'.
	self startInventory.
	item := store
			grantItem: id
			type: type id
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			forOwner: id
			using: [ 0.5 ].
	self assert: item talentIdentifier equals: type id , '.talent'.
	service replaceReadRows: {item} forOwner: id.
	service
		equipWeapon: id
		inSlot: type slotIdentifier
		forVerifiedUser: id.
	service stop.
	service := nil.
	self startInventory.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: encounter evidence equals: 'Weapons Named + Exotics!E159'.
	fire := [ :shoulder :targets | 
		encounter
			ravenousTriggerFrom: id
			shoulder: shoulder
			barrelTargets: targets
			at: 0 ].
	self
		assertEmpty: (encounter
				ravenousTriggerFrom: 'other'
				shoulder: #right
				barrelTargets: #('a' 'a')
				at: 0).
	self should: [ fire value: #right value: #('a') ] raise: Error.
	self assertEmpty: (fire value: #right value: #(nil nil)).
	self assert: (encounter ravenousPrimerCountOn: 'a' shoulder: #right) equals: 0.
	4 timesRepeat: [ self assertEmpty: (fire value: #right value: #('a' 'a')) ].
	self assertEmpty: (fire value: #right value: #('a' 'b')).
	self assert: (encounter ravenousPrimerCountOn: 'a' shoulder: #right) equals: 9.
	self assert: (encounter ravenousPrimerCountOn: 'b' shoulder: #right) equals: 1.
	outcome := (fire value: #left value: #('a' 'a')) first.
	self assert: outcome targetIdentifier equals: 'a'.
	self
		assert: (outcome weaponDamageMultiplierDescription read: outcome)
		equals: 9.
	self assert: outcome bonusArmorFraction isNil.
	self assert: (encounter ravenousPrimerCountOn: 'a' shoulder: #right) equals: 0.
	self assert: (encounter ravenousPrimerCountOn: 'a' shoulder: #left) equals: 2.
	4 timesRepeat: [ self assertEmpty: (fire value: #left value: #('a' 'a')) ].
	self assert: (encounter ravenousPrimerCountOn: 'a' shoulder: #left) equals: 10.
	outcome := (fire value: #right value: #('a' nil)) first.
	self assert: outcome weaponDamageMultiplier isNil.
	self assert: outcome bonusArmorFraction equals: 4 / 5.
	self assert: outcome armorPlateAmplification equals: 2.
	self assert: outcome durationSeconds equals: 5.
	self assert: (encounter ravenousPrimerCountOn: 'a' shoulder: #left) equals: 0.
	5 timesRepeat: [ fire value: #right value: #('a' 'a') ].
	self assert: (encounter ravenousPrimerCountOn: 'a' shoulder: #right) equals: 11.
	outcome := (fire value: #left value: #('a' 'b')) first.
	self assert: outcome weaponDamageMultiplier equals: 22.
	self assert: (encounter ravenousPrimerCountOn: 'b' shoulder: #right) equals: 0.
	outcome := (fire value: #right value: #('b' nil)) first.
	self assert: outcome bonusArmorFraction equals: 1 / 25.
	self assert: outcome armorPlateAmplification equals: 1 / 10.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: (encounter ravenousPrimerCountOn: 'a' shoulder: #left) equals: 0
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testReassignedAfterReload [
	| catalog store runner type pool item reference |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	type := catalog activeDefinitions
			detect: [ :each | 
				(each isKindOf: CIWorkbookFamilyGearType)
					and: [ (catalog talentPoolFor: each id) includes: 'reassigned' ] ].
	reference := catalog talentReferenceAt: 'Gear Talents!D25'.
	self assert: reference talentIdentifier equals: 'reassigned'.
	self assert: reference perfectTalentIdentifier isNil.
	pool := catalog talentPoolFor: type id.
	item := store
			grantItem: 'reassigned-chest'
			type: type id
			values: (runner
					generationValuesFor: type generationLayout
					layoutBoundary: #maximum)
			from: catalog
			forOwner: 'reassigned-owner'
			using: [ ((pool indexOf: 'reassigned') - 0.5) / pool size ].
	self assert: item talentIdentifier equals: 'reassigned'.
	item equippedSlotIdentifier: 'Chest'.
	self startInventory.
	service replaceReadRows: {item} forOwner: 'reassigned-owner'.
	service stop.
	service := nil.
	self startInventory.
	#(#(pve 15 1) #(pvp 8 2))
		do: [ :profile | 
			| encounter cooldown choiceCount grant |
			encounter := service
					gearTalentEncounterFor: 'reassigned-chest'
					forVerifiedUser: 'reassigned-owner'
					mode: profile first.
			cooldown := profile second.
			choiceCount := 0.
			grant := [ :sidearm :time | 
				encounter
					reassignedAmmoOnEnemyKillForSidearm: sidearm
					choosingSpecialAmmo: [ choiceCount := choiceCount + 1.
						choiceCount = 1 ifTrue: [ #firstSpecial ] ifFalse: [ #secondSpecial ] ]
					at: time ].
			self assertEmpty: (grant value: nil value: 0).
			self assert: choiceCount equals: 0.
			self
				assert: (grant value: 'sidearm' value: 1)
				equals: {#sidearmIdentifier -> 'sidearm'.
						#specialAmmoIdentifier -> #firstSpecial.
						#rounds -> profile third} asDictionary.
			self assertEmpty: (grant value: 'sidearm' value: cooldown + 0.99).
			self assert: choiceCount equals: 1.
			self
				assert: (grant value: 'sidearm' value: cooldown + 1)
				equals: {#sidearmIdentifier -> 'sidearm'.
						#specialAmmoIdentifier -> #secondSpecial.
						#rounds -> profile third} asDictionary.
			self assertEmpty: (grant value: 'sidearm' value: cooldown + 1).
			self assert: choiceCount equals: 2 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testRedLotusCombatStacksDecayAndRefreshWithLoadout [
	| owner catalog rows encounter |
	self startInventory.
	owner := 'red-lotus-combat'.
	catalog := self catalogWithPrototypeGearFixtures.
	service instVarNamed: 'itemTypeCatalog' put: catalog.
	rows := self
			gearRowsForFamily: 'redLotusAssault'
			slots: #('Mask' 'Chest' 'Backpack' 'Gloves' 'KneePads')
			catalogue: catalog.
	service replaceReadRows: rows forOwner: owner.
	encounter := service classifiedEncounterForVerifiedUser: owner mode: #pve.
	50 timesRepeat: [ encounter recordWeaponHit ].
	self assert: encounter decayTick equals: 49.
	2 timesRepeat: [ encounter recordWeaponHit ].
	self assert: encounter decayTick equals: 49.
	300 timesRepeat: [ encounter recordWeaponHit ].
	self assert: encounter recordWeaponHit equals: 200.
	self assert: (encounter redLotusDamageMultiplier - 2.8) abs < 0.0001.
	self assert: encounter decayTick equals: 197.
	rows second equippedSlotIdentifier: nil.
	service replaceReadRows: rows forOwner: owner.
	service
		updateClassifiedEncounter: encounter
		forVerifiedUser: owner
		mode: #pve.
	self assert: encounter recordWeaponHit equals: 100.
	self assert: (encounter redLotusDamageMultiplier - 1.9) abs < 0.0001.
	rows third equippedSlotIdentifier: nil.
	service replaceReadRows: rows forOwner: owner.
	service
		updateClassifiedEncounter: encounter
		forVerifiedUser: owner
		mode: #pve.
	self assert: encounter recordWeaponHit equals: 0.
	self assert: encounter redLotusDamageMultiplier equals: 1
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testReformationCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.marksmanRifle.ClassicM44Carbine' 'reformation' 0.60) #('weapon.marksmanRifle.named.DesignatedHitter' 'weapon.marksmanRifle.named.DesignatedHitter.talent' 0.80)).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: 'RangedWeapon'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			encounter
				recordEnemyHitFrom: id
				critical: true
				headshot: false
				at: 0.
			encounter
				recordEnemyHitFrom: 'other'
				critical: false
				headshot: true
				at: 1.
			self assert: (encounter gadgetRepairBonusAt: 1) equals: 0.
			encounter
				recordEnemyHitFrom: id
				critical: false
				headshot: true
				at: 2.
			self assert: (encounter gadgetRepairBonusAt: 2) closeTo: spec third.
			self assert: (encounter gadgetRepairBonusAt: 16.99) closeTo: spec third.
			self assert: (encounter gadgetRepairBonusAt: 17) equals: 0.
			encounter
				recordEnemyHitFrom: id
				critical: false
				headshot: true
				at: 18.
			self assert: (encounter gadgetRepairBonusAt: 18) closeTo: spec third ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testRefreshingCombatEvents [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.rifle.named.Cooler' 'weapon.rifle.named.Cooler.talent')).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: 'RangedWeapon'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id check |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			check := [ :ally :seconds :stacks | 
				| bonuses |
				bonuses := encounter refreshingBonusesFor: ally at: seconds.
				self assert: (bonuses at: #stacks) equals: stacks.
				self
					assert: (bonuses at: #hazardProtection)
					equals: (stacks > 0 ifTrue: [ 0.50 ] ifFalse: [ 0 ]) ].
			encounter
				recordRefreshingAllyHitFrom: 'other'
				ally: 'a'
				at: 0.
			encounter
				recordRefreshingAllyHitFrom: id
				ally: nil
				at: 0.
			check
				value: 'a'
				value: 0
				value: 0.
			6
				timesRepeat: [ encounter
						recordRefreshingAllyHitFrom: id
						ally: 'a'
						at: 1 ].
			encounter
				recordRefreshingAllyHitFrom: id
				ally: 'b'
				at: 2.
			check
				value: 'a'
				value: 2.99
				value: 5.
			check
				value: 'a'
				value: 3
				value: 4.
			check
				value: 'b'
				value: 3
				value: 1.
			check
				value: 'b'
				value: 4
				value: 0.
			check
				value: 'a'
				value: 10.99
				value: 1.
			check
				value: 'a'
				value: 11
				value: 0.
			encounter
				recordRefreshingAllyHitFrom: id
				ally: 'a'
				at: 12.
			check
				value: 'a'
				value: 12
				value: 1 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testRegularFamilyGearGeneratesAndReloads [
	| catalog types runner store path expected restored |
	self timeLimit: 30 seconds.
	catalog := CIGameItemTypes buildCatalog.
	types := catalog activeDefinitions
			select: [ :type | type isKindOf: CIWorkbookFamilyGearType ].
	self assert: types size equals: 325.
	path := (directory / 'regular-family-gear.ston') fullName.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	expected := Dictionary new.
	types
		do: [ :type | 
			| ids values family |
			family := (type magritteDescription children
					detect: [ :description | description label = 'Gear family' ]) read: type.
			self
				assert: family
				identicalTo: (catalog gearFamilyAt: type gearFamilyIdentifier).
			ids := type eligibleTalents
					ifEmpty: [ {nil} ]
					ifNotEmpty: [ :talents | talents collect: #id ].
			values := runner
					generationValuesFor: type generationLayout
					layoutBoundary: #maximum.
			ids
				withIndexDo: [ :id :index | 
					| item |
					item := store
							grantItem: type id , '.' , index asString
							type: type id
							values: values
							from: catalog
							forOwner: 'families'
							using: [ (index - 0.5) / ids size ].
					self assert: item talentIdentifier equals: id.
					expected at: item itemIdentifier put: (runner inventorySignatureFor: item) ] ].
	(CIInventorySnapshotStore at: path)
		replaceRows: (store allRowsForOwner: 'families')
		forOwner: 'families'.
	restored := (CIInventorySnapshotStore at: path) allRowsForOwner: 'families'.
	self assert: restored size equals: 1953.
	restored
		do: [ :row | 
			self
				assert: (runner inventorySignatureFor: row)
				equals: (expected at: row itemIdentifier).
			self
				assert: (catalog typeAt: row definitionIdentifier) gearFamily manufacturer
				equals: row brandName ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testRegularFamilyThresholdsAndEclipseUpgrades [
	| catalog types runner make evaluate gila eclipse mask gloves knees chest backpack base |
	catalog := CIGameItemTypes buildCatalog.
	types := catalog activeDefinitions
			select: [ :type | type isKindOf: CIWorkbookFamilyGearType ].
	runner := CIGearCatalogRunner new.
	make := [ :family :slot | 
		| type row |
		type := types
				detect: [ :candidate | 
					candidate gearFamilyIdentifier = family
						and: [ candidate gearSlotIdentifier = slot ] ].
		row := CIInventoryReadStore new
				grantItem: type id
				type: type id
				values: (runner
						generationValuesFor: type generationLayout
						layoutBoundary: #maximum)
				from: catalog
				forOwner: 'sets'
				using: [ 0 ].
		row equippedSlotIdentifier: slot.
		row ].
	evaluate := [ :family :rows :mode | 
		(CILoadoutFamilyEvaluator new
			evaluateRows: rows
			catalogue: catalog
			mode: mode) detect: [ :activation | activation family id = family ] ].
	gila := 'brand.workbook.gilaguard'.
	eclipse := 'eclipseProtocol'.
	#('Nightwatcher' 'Chill Out' 'Pointman')
		do: [ :name | 
			| variant |
			variant := catalog
					typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier.
			self assert: variant gearFamily identicalTo: (catalog gearFamilyAt: gila) ].
	#(0 1 2 3)
		do: [ :size | 
			| rows activation |
			rows := (#('Mask' 'Gloves' 'KneePads') first: size)
					collect: [ :slot | make value: gila value: slot ].
			activation := evaluate
					value: gila
					value: rows
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: (1 to: size) asArray.
			size = 2
				ifTrue: [ self assert: activation modifiers last magnitude equals: 0.20.
					self
						assert: (evaluate
								value: gila
								value: rows
								value: #pvp) modifiers last magnitude
						equals: 0.30 ] ].
	mask := make value: eclipse value: 'Mask'.
	gloves := make value: eclipse value: 'Gloves'.
	knees := make value: eclipse value: 'KneePads'.
	chest := make value: eclipse value: 'Chest'.
	backpack := make value: eclipse value: 'Backpack'.
	base := {mask.
			gloves.
			knees}.
	#(1 2 3)
		do: [ :size | 
			| activation |
			activation := evaluate
					value: eclipse
					value: (base first: size)
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: (2 to: size) asArray.
			self assertEmpty: activation activeTalents ].
	{base copyWith: chest.
		base copyWith: backpack.
		{mask.
			gloves.
			chest.
			backpack}}
		withIndexDo: [ :rows :index | 
			| activation effect spread |
			activation := evaluate
					value: eclipse
					value: rows
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: #(2 3 4).
			effect := CIJupiterTransmission forActivation: activation.
			spread := effect
					spreadOnKillOf: 'source'
					statuses: {CICombatStatusApplication
								status: #burn
								target: 'source'
								durationSeconds: 8}
					targetsAtDistances: {'near' -> 8.
							'far' -> 12} asDictionary.
			self assert: spread size equals: (#(2 1 2) at: index).
			self assert: spread first durationSeconds equals: (#(6 4 6) at: index).
			self
				assert: (effect damageMultiplierForStatusAffected: true)
				equals: (#(1 1.30 1.30) at: index).
			self assert: (effect damageMultiplierForStatusAffected: false) equals: 1 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testRegulusRegicideAfterReload [
	| catalog type store id item encounter distances explosion |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'weapon.pistol.exotic.Regulus'.
	store := CIInventoryReadStore new.
	id := 'generated-regulus'.
	self startInventory.
	item := store
			grantItem: id
			type: type id
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			forOwner: id
			using: [ 0.5 ].
	self assert: item talentIdentifier equals: type id , '.talent'.
	service replaceReadRows: {item} forOwner: id.
	service
		equipWeapon: id
		inSlot: type slotIdentifier
		forVerifiedUser: id.
	service stop.
	service := nil.
	self startInventory.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: encounter evidence equals: 'Weapons Named + Exotics!E179'.
	distances := {'defeated' -> 0.
			'edge' -> 5.
			'inside' -> 1.
			'outside' -> 5.01} asDictionary.
	self
		assert: (encounter
				regicideOnKillFrom: 'other'
				headshot: true
				defeated: 'defeated'
				nearbyEnemyDistances: distances
				at: 0) isNil.
	self
		assert: (encounter
				regicideOnKillFrom: id
				headshot: false
				defeated: 'defeated'
				nearbyEnemyDistances: distances
				at: 0) isNil.
	self
		assert: (encounter
				regicideOnKillFrom: id
				headshot: true
				defeated: nil
				nearbyEnemyDistances: distances
				at: 0) isNil.
	explosion := encounter
			regicideOnKillFrom: id
			headshot: true
			defeated: 'defeated'
			nearbyEnemyDistances: distances
			at: 1.
	self assert: explosion defeatedIdentifier equals: 'defeated'.
	self assert: explosion radiusMetres equals: 5.
	self assert: explosion weaponDamageMultiplier equals: 4.
	self
		assert: ((explosion bleedApplicationsDescription read: explosion)
				collect: #targetIdentifier)
		equals: #('edge' 'inside').
	self
		assert: (explosion bleedApplications
				allSatisfy: [ :application | application statusIdentifier = #bleed and: [ application durationSeconds isNil ] ]).
	explosion := encounter
			regicideOnKillFrom: id
			headshot: true
			defeated: 'isolated'
			nearbyEnemyDistances: Dictionary new
			at: 2.
	self assert: explosion radiusMetres equals: 5.
	self assertEmpty: explosion bleedApplications.
	self
		should: [ encounter
				regicideOnKillFrom: id
				headshot: true
				defeated: 'defeated'
				nearbyEnemyDistances: {'broken' -> -1} asDictionary
				at: 3 ]
		raise: Error
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testRichterKaiserAndRefactorThresholdsAndUpgrades [
	| catalog runner loadout activate richter refactor |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	richter := 'brand.workbook.richterkaisergmbh'.
	refactor := 'refactor'.
	loadout := [ :family :slots | 
		slots
			collect: [ :slot | 
				| type row |
				type := catalog activeDefinitions
						detect: [ :definition | 
							(definition isKindOf: CIWorkbookFamilyGearType)
								and: [ definition gearFamilyIdentifier = family
										and: [ definition gearSlotIdentifier = slot ] ] ].
				row := CIInventoryReadStore new
						grantItem: type id
						type: type id
						values: (runner
								generationValuesFor: type generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'families'
						using: [ 0 ].
				row equippedSlotIdentifier: slot.
				row ] ].
	activate := [ :family :slots :mode | 
		(CILoadoutFamilyEvaluator new
			evaluateRows: (loadout value: family value: slots)
			catalogue: catalog
			mode: mode) detect: [ :activation | activation family id = family ] ].
	#(0 1 2 3)
		do: [ :count | 
			#(pve pvp)
				do: [ :mode | 
					| activation |
					activation := activate
							value: richter
							value: (#('Mask' 'Gloves' 'KneePads') first: count)
							value: mode.
					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: ((mode = #pve
								ifTrue: [ mode = #pvp ifTrue: [ #(0.10 0.40 0.52) ] ifFalse: [ #(0.10 0.40 0.52) ] ]
								ifFalse: [ mode = #pvp ifTrue: [ #(0.10 0.40 0.52) ] ifFalse: [ #(0.10 0.40 0.52) ] ])
								first: count) ] ].
	#(#('Mask' 'skillTier') #('Chest' 'skillTier') #('Backpack' 'armor') #('Gloves' 'armor') #('KneePads' 'armor'))
		do: [ :spec | 
			self
				assert: (loadout value: refactor value: {spec first}) first primaryAttribute
						attributeIdentifier
				equals: spec second ].
	#(1 2 3)
		do: [ :count | 
			| activation |
			activation := activate
					value: refactor
					value: (#('Mask' 'Chest' 'Backpack') first: count)
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: (2 to: count) asArray.
			self
				assertEmpty: (activation
						returnToSenderOnGadgetDamage: 100
						wearerAtFullArmor: true
						totalArmor: 100
						currentBonusArmor: 0) ].
	#(#('Mask' 'Gloves' 'KneePads' 'Chest') #('Mask' 'Gloves' 'KneePads' 'Backpack') #('Mask' 'Gloves' 'Chest' 'Backpack'))
		withIndexDo: [ :slots :index | 
			#(pve pvp)
				do: [ :mode | 
					| activation wearer ally result |
					activation := activate
							value: refactor
							value: slots
							value: mode.
					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: #(2 3 4).
					wearer := (mode = #pvp ifTrue: [ #(15 5 15) ] ifFalse: [ #(25 10 25) ])
							at: index.
					ally := (mode = #pvp ifTrue: [ #(20 10 20) ] ifFalse: [ #(35 20 35) ])
							at: index.
					result := activation
							returnToSenderOnGadgetDamage: 100
							wearerAtFullArmor: false
							totalArmor: 100
							currentBonusArmor: 79.
					self assert: (result at: #wearerRepair) closeTo: wearer.
					self assert: (result at: #allyRepair) closeTo: ally.
					result := activation
							returnToSenderOnGadgetDamage: 100
							wearerAtFullArmor: true
							totalArmor: 100
							currentBonusArmor: 79.
					index = 1
						ifTrue: [ self assert: (result at: #wearerRepair) closeTo: wearer ]
						ifFalse: [ self assert: (result at: #wearerBonusArmor) closeTo: 1 ].
					self assert: (result at: #allyRepair) closeTo: ally ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testRidgewaysPrideGeneratesAndReloads [
	| catalog type layout talent path store item |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'gear.chest.exotic.RidgewaysPride'.
	layout := type generationLayout.
	talent := (type magritteDescription children
			detect: [ :description | description label = 'Fixed talent' ]) read: type.
	self assert: talent identicalTo: (catalog talentAt: 'bleedingEdge').
	self assert: (talent parameters at: #bleedRadiusMetres) equals: 15.
	self
		assert: ((talent parameters at: #repairArmorFractionPerSecondByBleedingEnemyCount) at: 5)
		equals: 0.48.
	self assert: (layout slots collect: #role) equals: #(core minor minor).
	self assert: (layout slots collect: #minimum) equals: #(0.015 0.012 0.06).
	self assert: (layout slots collect: #maximum) equals: #(0.15 0.06 0.12).
	self assert: (layout modSockets collect: #id) equals: #('gearMod1').
	path := (directory / 'ridgewaysPride.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	store
		grantItem: 'ridgewaysPride'
		type: type id
		values: {'core' -> 0.10.
				'minor1' -> 0.012.
				'minor2' -> 0.12} asDictionary
		from: catalog
		forOwner: 'ridgewaysPride-owner'.
	item := ((CIInventorySnapshotStore at: path)
			allRowsForOwner: 'ridgewaysPride-owner') first.
	self assert: item talentIdentifier equals: talent id.
	self assert: (item rolledAttributes collect: #value) equals: #(0.012 0.12).
	self assert: item modSlots size equals: 1
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testRiflemanCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.rifle.ACRSS' 'rifleman' 0.10 5) #('weapon.rifle.named.ArtistsTool' 'weapon.rifle.named.ArtistsTool.talent' 0.11 6)).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: 'RangedWeapon'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id bonus |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			bonus := [ :seconds | (encounter damageBonusesAt: seconds) at: #weaponDamage ].
			encounter
				recordEnemyHitFrom: id
				critical: true
				headshot: false
				at: 0.
			encounter
				recordEnemyHitFrom: 'other'
				critical: false
				headshot: true
				at: 1.
			self assert: (bonus value: 1) equals: 0.
			encounter
				recordEnemyHitFrom: id
				critical: false
				headshot: true
				at: 2.
			self assert: (bonus value: 2) closeTo: spec third.
			encounter
				recordEnemyHitFrom: id
				critical: false
				headshot: true
				at: 3.
			self assert: (bonus value: 3) closeTo: spec third * 2.
			7
				timesRepeat: [ encounter
						recordEnemyHitFrom: id
						critical: false
						headshot: true
						at: 4 ].
			self assert: (bonus value: 4) closeTo: spec third * spec fourth.
			encounter
				recordEnemyHitFrom: id
				critical: false
				headshot: true
				at: 8.
			encounter
				recordEnemyHitFrom: id
				critical: true
				headshot: false
				at: 12.
			self assert: (bonus value: 12.99) closeTo: spec third * spec fourth.
			self assert: (bonus value: 13) equals: 0.
			encounter
				recordEnemyHitFrom: id
				critical: false
				headshot: true
				at: 14.
			self assert: (bonus value: 14) closeTo: spec third ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testRiggerAppliesNonRefreshingBuffAndResetsCanceledGadget [
	| catalog rule standard improved |
	catalog := CIGameItemTypes buildCatalog.
	rule := (catalog gearFamilyReferenceAt: 'Rigger') gadgetTalentRule.
	self assert: rule evidence equals: 'Gearsets!E43:G43'.
	standard := {#interactedGadgetDamageBonus -> 0.25.
			#buffDurationSeconds -> 10} asDictionary.
	improved := {#interactedGadgetDamageBonus -> 0.50.
			#buffDurationSeconds -> 10} asDictionary.
	#(use deploy changeTarget heal)
		do: [ :action | 
			self
				assert: (rule
						damageBuffOnGadgetInteraction: action
						equippedPieces: 4
						buffActive: false
						bestBuds: false)
				equals: standard ].
	self
		assert: (rule
				damageBuffOnGadgetInteraction: #heal
				equippedPieces: 4
				buffActive: false
				bestBuds: true)
		equals: improved.
	self
		assertEmpty: (rule
				damageBuffOnGadgetInteraction: #heal
				equippedPieces: 4
				buffActive: true
				bestBuds: true).
	self
		assertEmpty: (rule
				damageBuffOnGadgetInteraction: #deploy
				equippedPieces: 3
				buffActive: false
				bestBuds: false).
	self
		assertEmpty: (rule
				damageBuffOnGadgetInteraction: #cancel
				equippedPieces: 4
				buffActive: false
				bestBuds: false).
	self
		assert: (rule
				cooldownAfterGadgetEndsBy: #cancel
				remainingSeconds: 24
				equippedPieces: 4
				completeUptime: true)
		equals: 0.
	self
		assert: (rule
				cooldownAfterGadgetEndsBy: #expired
				remainingSeconds: 24
				equippedPieces: 4
				completeUptime: true)
		equals: 24.
	self
		assert: (rule
				cooldownAfterGadgetEndsBy: #destroyed
				remainingSeconds: 24
				equippedPieces: 4
				completeUptime: true)
		equals: 24.
	self
		assert: (rule
				cooldownAfterGadgetEndsBy: #cancel
				remainingSeconds: 24
				equippedPieces: 4
				completeUptime: false)
		equals: 24.
	self
		assert: (rule
				cooldownAfterGadgetEndsBy: #cancel
				remainingSeconds: 24
				equippedPieces: 3
				completeUptime: true)
		equals: 24
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testRockNRollGeneratesWithPerfectlyExtraIncludedInMagazineCapacity [
	| catalog weapon talent item acs12 |
	catalog := CIGameItemTypes buildCatalog.
	weapon := catalog typeAt: 'weapon.workbook.rockNRoll'.
	acs12 := catalog weaponReferenceAt: 'Weapons!C156'.
	talent := catalog talentAt: 'perfectlyExtra'.
	self assert: weapon statisticsReference weaponClass equals: #shotgun.
	self assert: (talent parameters at: #magazineCapacityBonus) equals: 0.50.
	self
		assert: (talent parameters at: #evidence)
		equals: 'Weapons Named + Exotics!E52'.
	self assert: (acs12 fieldAt: #baseMagazine) asNumber equals: 20.
	self assert: weapon baseMagazineCapacity equals: 30.
	self
		assert: weapon baseMagazineCapacity
		equals: (acs12 fieldAt: #baseMagazine) asNumber
				* (1 + (talent parameters at: #magazineCapacityBonus)).
	item := CIItemGenerator new
			generate: 'rockNRoll'
			type: weapon id
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			using: [ 0 ].
	self assert: item talentIdentifier equals: 'perfectlyExtra'
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testRoundAfterRoundQualifiesAfterTwentySecondsAndCountsOnlyNewIntervals [
	| catalog encounter loadout rule expected |
	catalog := CIGameItemTypes buildCatalog.
	loadout := catalog
			specializationLoadoutNamed: 'Sharpshooter'
			selected: #('sharpshooter.roundafterround').
	encounter := CISpecializationEncounter
			forLoadout: loadout
			mode: #pve
			startedAt: 0.
	self
		assert: (encounter roundAfterRoundAmmoAccrualAfterCoverSeconds: 19.99) isNil.
	rule := encounter roundAfterRoundAmmoAccrualAfterCoverSeconds: 20.
	self assert: rule condition equals: #inCover.
	self assert: rule qualificationSeconds equals: 20.
	self assert: rule intervalSeconds equals: 10.
	expected := {#marksmanRifle -> 5.
			#rifle -> 5} asDictionary.
	self assert: rule roundsByTarget equals: expected.
	self assertEmpty: (rule roundsAccruedFromActiveSeconds: 0 through: 9.99).
	self
		assert: (rule roundsAccruedFromActiveSeconds: 9.99 through: 10)
		equals: expected.
	self assertEmpty: (rule roundsAccruedFromActiveSeconds: 10 through: 10).
	self
		assert: (rule roundsAccruedFromActiveSeconds: 10 through: 30.5)
		equals: {#marksmanRifle -> 10.
				#rifle -> 10} asDictionary.
	self assert: (encounter roundAfterRoundAmmoAccrualAfterCoverSeconds: 0) isNil
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testRoyalWorksThresholdsAndNamedLinks [
	| catalog family runner store evaluator rows |
	catalog := CIGameItemTypes buildCatalog.
	family := catalog
			gearFamilyAt: (CIWorkbookFamilyData brandIdentifierFor: 'Royal Works').
	runner := CIGearCatalogRunner new.
	store := CIInventoryReadStore new.
	evaluator := CILoadoutFamilyEvaluator new.
	rows := #('Mask' 'Gloves' 'KneePads')
			collect: [ :slot | 
				| definition row |
				definition := catalog activeDefinitions
						detect: [ :each | 
							(each isKindOf: CIWorkbookFamilyGearType)
								and: [ each gearFamily == family and: [ each gearSlotIdentifier = slot ] ] ].
				row := store
						grantItem: definition id
						type: definition id
						values: (runner
								generationValuesFor: definition generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'royal-works'.
				row equippedSlotIdentifier: slot.
				row ].
	#(pve pvp)
		do: [ :mode | 
			(0 to: 3)
				do: [ :count | 
					| activation |
					activation := (evaluator
							evaluateRows: (rows first: count)
							catalogue: catalog
							mode: mode) detect: [ :each | each family == family ].

					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #stat) asArray
						equals: (#(weaponHandling lmgDamage accuracy) first: count).
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: ((mode = #pve ifTrue: [ #(0.05 0.24 0.50) ] ifFalse: [ #(0.05 0.12 0.40) ])
								first: count) ] ].
	#('Bulldog' 'Robin')
		do: [ :name | 
			| variant description |
			variant := catalog
					typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier.
			description := variant magritteDescription children
					detect: [ :each | each label = 'Gear family' ].
			self assert: (description read: variant) identicalTo: family ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testRuggedGauntletsGeneratesAndReloads [
	| catalog type layout talent path store item |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'gear.gloves.exotic.RuggedGauntlets'.
	layout := type generationLayout.
	talent := (type magritteDescription children
			detect: [ :description | description label = 'Fixed talent' ]) read: type.
	self assert: talent identicalTo: (catalog talentAt: 'ironGrip').
	self
		assert: (talent parameters at: #hipFireRecoilPenaltyReduction)
		equals: 0.50.
	self
		assert: (talent parameters at: #blindFireFromCoverRecoilPenaltyReduction)
		equals: 0.50.
	self assert: (layout slots collect: #role) equals: #(core minor minor).
	self assert: (layout slots collect: #minimum) equals: #(0.015 0.012 0.06).
	self assert: (layout slots collect: #maximum) equals: #(0.15 0.06 0.12).
	self assert: layout hasModSocketLayout.
	self assertEmpty: layout modSockets.
	path := (directory / 'ruggedGauntlets.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	store
		grantItem: 'ruggedGauntlets'
		type: type id
		values: {'core' -> 0.10.
				'minor1' -> 0.012.
				'minor2' -> 0.12} asDictionary
		from: catalog
		forOwner: 'ruggedGauntlets-owner'.
	item := ((CIInventorySnapshotStore at: path)
			allRowsForOwner: 'ruggedGauntlets-owner') first.
	self assert: item talentIdentifier equals: talent id.
	self assert: (item rolledAttributes collect: #value) equals: #(0.012 0.12).
	self assertEmpty: item modSlots
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSacrumImperiumCombatEventsAfterReload [
	| catalog type store id item encounter tag kill result |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'weapon.marksmanRifle.exotic.SacrumImperium'.
	store := CIInventoryReadStore new.
	id := 'generated-sacrum-imperium'.
	self startInventory.
	item := store
			grantItem: id
			type: type id
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			forOwner: id
			using: [ 0.5 ].
	self assert: item talentIdentifier equals: type id , '.talent'.
	service replaceReadRows: {item} forOwner: id.
	service
		equipWeapon: id
		inSlot: type slotIdentifier
		forVerifiedUser: id.
	service stop.
	service := nil.
	self startInventory.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: encounter evidence equals: 'Weapons Named + Exotics!E163'.
	tag := [ :target :dwell | 
		encounter
			recordTrapCrosshairFrom: id
			enemy: target
			scopedSeconds: dwell
			at: 1 ].
	kill := [ :target :headshot :mode :time | 
		encounter
			recordTrapOwnerKillOf: target
			headshot: headshot
			mode: mode
			at: time ].
	self
		deny: (encounter
				recordTrapCrosshairFrom: 'other'
				enemy: 'wrong'
				scopedSeconds: 1
				at: 0).
	self deny: (tag value: 'short' value: 0.99).
	self deny: (tag value: nil value: 1).
	1 to: 10 do: [ :index | self assert: (tag value: index asString value: 1) ].
	self assert: (tag value: '1' value: 1).
	self deny: (tag value: 'overflow' value: 1).
	self
		assertEmpty: (kill
				value: 'short'
				value: true
				value: #pve
				value: 1).
	self
		assertEmpty: (kill
				value: 'overflow'
				value: true
				value: #pve
				value: 1).
	result := kill
			value: '1'
			value: true
			value: #pve
			value: 2.
	self assert: result size equals: 9.
	self
		deny: (result anySatisfy: [ :effect | effect burn targetIdentifier = '1' ]).
	self
		assert: (result
				allSatisfy: [ :effect | 
					effect movementSpeedMultiplier = (1 / 2)
						and: [ effect burn statusIdentifier = #burn and: [ effect burn durationSeconds = 10 ] ] ]).
	self assert: (encounter trapReadyAtDescription read: encounter) equals: 32.
	self
		assertEmpty: (kill
				value: '2'
				value: false
				value: #pve
				value: 3).
	self assert: encounter trapReadyAt equals: 32.
	self
		assertEmpty: (kill
				value: 'unmarked'
				value: true
				value: #pve
				value: 5).
	self assert: encounter trapReadyAt equals: 22.
	self
		assertEmpty: (kill
				value: '3'
				value: true
				value: #pve
				value: 15).
	self assert: encounter trapReadyAt equals: 15.
	result := kill
			value: '4'
			value: true
			value: #pvp
			value: 15.
	self assert: result size equals: 6.
	self
		assert: (result allSatisfy: [ :effect | effect movementSpeedMultiplier = (1 / 5) ]).
	self
		assert: (result first burnDescription read: result first)
		identicalTo: result first burn.
	self assert: encounter trapReadyAt equals: 45.
	self
		assertEmpty: (kill
				value: '5'
				value: true
				value: #pvp
				value: 44.99).
	self assert: encounter trapReadyAt equals: 44.99.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self
		assertEmpty: (kill
				value: '6'
				value: true
				value: #pve
				value: 0).
	self assert: encounter trapReadyAt isNil
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSadistArmsOneBleedOnTheNextHitFromTheSameWeapon [
	| catalog encounter |
	catalog := CIGameItemTypes buildCatalog.
	encounter := CIWeaponTalentEncounter
			weapon: 'd50'
			talent: (catalog talentAt: 'perfectSadist.survivalistD50').
	self assert: (encounter weaponDamageBonusAgainstBleeding: true) equals: 0.25.
	self assert: (encounter weaponDamageBonusAgainstBleeding: false) equals: 0.
	encounter recordEnemyKillFrom: 'd50' at: 0.
	encounter recordEnemyKillFrom: 'd50' at: 1.
	encounter recordEnemyKillFrom: 'other' at: 2.
	self assert: (encounter consumeStatusOnEnemyHitFrom: 'd50' at: 2) isNil.
	encounter recordEnemyKillFrom: 'd50' at: 3.
	self assert: (encounter consumeStatusOnEnemyHitFrom: 'other' at: 4) isNil.
	self
		assert: (encounter consumeStatusOnEnemyHitFrom: 'd50' at: 4)
		equals: #bleed.
	self assert: (encounter consumeStatusOnEnemyHitFrom: 'd50' at: 5) isNil
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSafeguardAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'safeguard' ].
	specs := {{standard id.
				'safeguard'.
				1.30}.
			#('gear.backpack.named.MommaBadger' 'perfectSafeguard' 1.60)}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Backpack'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter |
			self assert: ((catalog talentAt: spec second) parametersForMode: #pvp) isNil.
			encounter := service
					pveGearTalentEncounterFor: spec second
					forVerifiedUser: spec second.
			self
				assert: (encounter safeguardGadgetRepairBonusAtArmorFraction: 0)
				equals: 0.
			self
				assert: (encounter safeguardGadgetRepairBonusAtArmorFraction: 0.999)
				equals: 0.
			self
				assert: (encounter safeguardGadgetRepairBonusAtArmorFraction: 1)
				closeTo: spec third.
			self
				assert: (encounter safeguardGadgetRepairBonusAtArmorFraction: 0.999)
				equals: 0.
			self
				assert: (encounter safeguardGadgetRepairBonusAtArmorFraction: 1)
				closeTo: spec third ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSalvageCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.pistol.M1911' 'salvage' 0.70) #('weapon.pistol.named.LightningRod' 'weapon.pistol.named.LightningRod.talent' 0.85)).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: (catalog typeAt: id) slotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			self
				assert: (encounter
						recordSalvageKillFrom: 'other'
						at: 0
						using: [ self error: 'Other weapon kill sampled' ]) isNil.
			self
				assert: (encounter
						recordSalvageKillFrom: id
						at: 1
						using: [ spec third ]) isNil.
			self
				assert: ((encounter
						recordSalvageKillFrom: id
						at: 2
						using: [ spec third - 0.001 ]) at: #refillMagazine).
			self
				assert: (encounter
						recordSalvageKillFrom: id
						at: 3
						using: [ 0.99 ]) isNil.
			self
				assert: ((encounter
						recordSalvageKillFrom: id
						at: 4
						using: [ 0 ]) at: #refillMagazine) ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSandmanCombatEventsAfterReload [
	| catalog store variants |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	variants := #(#('Lullaby' 'Weapons Named + Exotics!E140') #('SweetDreams' 'Weapons Named + Exotics!E142')).
	self startInventory.
	variants
		do: [ :spec | 
			| type id item |
			id := spec first.
			type := catalog typeAt: 'weapon.shotgun.exotic.' , id.
			item := store
					grantItem: id
					type: type id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ 0.5 ].
			self assert: item talentIdentifier equals: type id , '.talent'.
			service replaceReadRows: {item} forOwner: id.
			service
				equipWeapon: id
				inSlot: type slotIdentifier
				forVerifiedUser: id ].
	service stop.
	service := nil.
	self startInventory.
	variants
		do: [ :spec | 
			| id encounter |
			id := spec first.
			encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
			self assert: encounter evidence equals: spec second.
			self
				deny: (encounter
						sandmanMeleeFrom: 'other'
						enemy: 'enemy'
						elite: false
						at: 0).
			self
				deny: (encounter
						sandmanMeleeFrom: id
						enemy: nil
						elite: false
						at: 0).
			self
				deny: (encounter
						sandmanMeleeFrom: id
						enemy: 'elite'
						elite: true
						at: 0).
			self assert: encounter sandmanReadyAt isNil.
			self
				assert: (encounter
						sandmanMeleeFrom: id
						enemy: 'enemy'
						elite: false
						at: 1).
			self assert: (encounter sandmanReadyAtDescription read: encounter) equals: 16.
			self
				deny: (encounter
						sandmanMeleeFrom: id
						enemy: 'second-enemy'
						elite: false
						at: 1).
			self
				deny: (encounter
						sandmanMeleeFrom: id
						enemy: 'second-enemy'
						elite: false
						at: 15.99).
			self
				deny: (encounter
						sandmanMeleeFrom: id
						enemy: 'elite'
						elite: true
						at: 16).
			self
				assert: (encounter
						sandmanMeleeFrom: id
						enemy: 'second-enemy'
						elite: false
						at: 16).
			self
				deny: (encounter
						sandmanMeleeFrom: id
						enemy: 'enemy'
						elite: false
						at: 30.99).
			self
				assert: (encounter
						sandmanMeleeFrom: id
						enemy: 'enemy'
						elite: false
						at: 31).
			encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
			self
				assert: (encounter
						sandmanMeleeFrom: id
						enemy: 'enemy'
						elite: false
						at: 0) ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSavedSpecializationChangesGadgetTierAndSurvivesRestart [
	| owner catalog gadget loadout stats graph |
	self startInventory.
	owner := 'specialization-save-owner'.
	catalog := CIGameItemTypes buildCatalog.
	gadget := (catalog typeAt: 'gadget.workbook.pulse.scanner')
			inventoryItem: 'scanner'
			values: Dictionary new.
	gadget equippedSlotIdentifier: 'GadgetLeft'.
	service replaceReadRows: {gadget} forOwner: owner.
	self
		assert: ((service workbookGadgetStatsFor: 'scanner' forVerifiedUser: owner)
				at: 'Duration')
		equals: 8.
	service
		selectSpecialization: 'Technician'
		perks: #('technician.amped')
		forVerifiedUser: owner.
	self
		should: [ service
				selectSpecialization: 'Gunner'
				perks: #('technician.amped')
				forVerifiedUser: owner ]
		raise: Error.
	self assert: (service specializationLoadoutForVerifiedUser: 'other') isNil.
	service stop.
	service := nil.
	self startInventory.
	loadout := service specializationLoadoutForVerifiedUser: owner.
	self assert: loadout definition name equals: 'Technician'.
	self assert: (loadout selectedPerks collect: #id) equals: #('technician.amped').
	stats := service workbookGadgetStatsFor: 'scanner' forVerifiedUser: owner.
	self assert: (stats at: 'Duration') closeTo: 9.2.
	graph := service profileGraphForVerifiedUser: owner.
	self assert: ((STON toString: graph) includesSubstring: '9.200 s').
	service clearSpecializationForVerifiedUser: owner.
	self assert: (service specializationLoadoutForVerifiedUser: owner) isNil.
	self
		assert: ((service workbookGadgetStatsFor: 'scanner' forVerifiedUser: owner)
				at: 'Duration')
		equals: 8
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSavedSpecializationOnlyExposesItsSelectedEquipmentRewards [
	| owner rewards |
	self startInventory.
	owner := 'specialization-equipment-owner'.
	self
		assertEmpty: (service specializationEquipmentRewardPerksForVerifiedUser: owner).
	service
		selectSpecialization: 'Firewall'
		perks: #('firewall.clustergrenade' 'firewall.firestartersawedoffshotgun' 'firewall.fieryresponse')
		forVerifiedUser: owner.
	rewards := service specializationEquipmentRewardPerksForVerifiedUser: owner.
	self
		assert: (rewards collect: #id)
		equals: #('firewall.clustergrenade' 'firewall.firestartersawedoffshotgun').
	self assertEmpty: rewards first equipmentReward appliedStatuses.
	self
		assertEmpty: (service specializationEquipmentRewardPerksForVerifiedUser: 'another-owner').
	self
		assertEmpty: (service
				rowsForVerifiedUser: owner
				offset: 0
				limit: 32)
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSawyersKneepadsGeneratesAndReloads [
	| catalog type layout talent path store item |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'gear.kneepads.exotic.SawyersKneepads'.
	layout := type generationLayout.
	talent := (type magritteDescription children
			detect: [ :description | description label = 'Fixed talent' ]) read: type.
	self assert: talent identicalTo: (catalog talentAt: 'standYourGround').
	self assert: (talent parameters at: #maximumStacks) equals: 10.
	self
		assert: (talent parameters at: #stackClearDelayAfterMovingSeconds)
		equals: 10.
	self assert: (layout slots collect: #role) equals: #(core minor minor).
	self assert: (layout slots collect: #minimum) equals: #(16594 0.01 8405).
	self assert: (layout slots collect: #maximum) equals: #(170000 0.10 18935).
	self assert: layout hasModSocketLayout.
	self assertEmpty: layout modSockets.
	path := (directory / 'sawyersKneepads.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	store
		grantItem: 'sawyersKneepads'
		type: type id
		values: {'core' -> 50000.
				'minor1' -> 0.01.
				'minor2' -> 18935} asDictionary
		from: catalog
		forOwner: 'sawyersKneepads-owner'.
	item := ((CIInventorySnapshotStore at: path)
			allRowsForOwner: 'sawyersKneepads-owner') first.
	self assert: item talentIdentifier equals: talent id.
	self assert: (item rolledAttributes collect: #value) equals: #(0.01 18935).
	self assertEmpty: item modSlots
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testScorpioVenomThresholdsAndStackNineRefresh [
	| catalog type store owner id item scorpio hit outcome |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'weapon.launch.scorpio'.
	store := CIInventoryReadStore new.
	owner := 'scorpio-owner'.
	id := 'generated-scorpio'.
	self startInventory.
	item := store
			grantItem: id
			type: type id
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			forOwner: owner
			using: [ 0.5 ].
	self assert: item talentIdentifier equals: 'septicShock'.
	service replaceReadRows: {item} forOwner: owner.
	service
		equipWeapon: id
		inSlot: type slotIdentifier
		forVerifiedUser: owner.
	service stop.
	service := nil.
	self startInventory.
	scorpio := service exoticWeaponEncounterFor: id forVerifiedUser: owner.
	self assert: scorpio evidence equals: 'Weapons Named + Exotics!E148'.
	hit := [ :target :fraction :time | 
		scorpio
			recordScorpioHitFrom: id
			on: target
			venomStacks: 1
			pelletHitFraction: fraction
			at: time ].
	self
		assert: (scorpio
				recordScorpioHitFrom: 'other'
				on: 'target'
				venomStacks: 1
				pelletHitFraction: 1
				at: 0) isNil.
	#(#() #(poison) #() #(disorient) #() #(shock) #())
		withIndexDo: [ :statuses :stack | 
			outcome := hit
					value: 'target'
					value: 0.5
					value: 0.
			self assert: outcome stackCount equals: stack.
			self assert: outcome triggeredStatuses equals: statuses.
			self assert: outcome pelletHitFraction equals: 0.5.
			self assert: outcome damageMultiplier isNil ].
	outcome := hit
			value: 'target'
			value: 1
			value: 0.
	self assert: outcome stackCount equals: 8.
	self assert: outcome damageMultiplier equals: 1.20.
	self deny: outcome refreshesDamageDebuff.
	outcome := hit
			value: 'target'
			value: 1
			value: 0.
	self assert: outcome stackCount equals: 9.
	self assert: outcome damageMultiplier equals: 1.20.
	self assert: outcome refreshesDamageDebuff.
	outcome := hit
			value: 'target'
			value: 1
			value: 9.99.
	self assert: outcome stackCount equals: 9.
	self deny: outcome refreshesDamageDebuff.
	self
		assert: (hit
				value: 'other-target'
				value: 1
				value: 9.99) stackCount
		equals: 1.
	outcome := hit
			value: 'target'
			value: 1
			value: 10.
	self assert: outcome stackCount equals: 1.
	self assertEmpty: outcome triggeredStatuses
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testScrapingByOnlyAccruesCurrentWeaponAmmoDuringCombatCoverToCover [
	| catalog loadout encounter inactive rule |
	catalog := CIGameItemTypes buildCatalog.
	loadout := catalog
			specializationLoadoutNamed: 'Survivalist'
			selected: #('survivalist.scrapingby').
	encounter := CISpecializationEncounter
			forLoadout: loadout
			mode: #pve
			startedAt: 0.
	inactive := CISpecializationEncounter
			forLoadout: (catalog specializationLoadoutNamed: 'Survivalist' selected: #())
			mode: #pve
			startedAt: 0.
	self
		assert: (encounter scrapingByAmmoAccrualDuringCoverToCover: true inCombat: false) isNil.
	self
		assert: (encounter scrapingByAmmoAccrualDuringCoverToCover: false inCombat: true) isNil.
	self
		assert: (inactive scrapingByAmmoAccrualDuringCoverToCover: true inCombat: true) isNil.
	rule := encounter scrapingByAmmoAccrualDuringCoverToCover: true inCombat: true.
	self assert: rule condition equals: #coverToCoverInCombat.
	self assert: rule intervalSeconds equals: 1.
	self assertEmpty: (rule roundsAccruedFromActiveSeconds: 0 through: 0.99).
	self
		assert: (rule roundsAccruedFromActiveSeconds: 0.99 through: 2.2)
		equals: {#currentWeapon -> 10} asDictionary.
	self assertEmpty: (rule roundsAccruedFromActiveSeconds: 2.2 through: 2.9).
	self should: [ rule roundsAccruedFromActiveSeconds: 1 through: 0 ] raise: Error
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSelectedGadgetUpgradesReachInventoryInspectorAndEncounter [
	| owner catalog tactician scanner weapon stats graph encounter |
	self startInventory.
	owner := 'applied-gadget-upgrade-owner'.
	catalog := CIGameItemTypes buildCatalog.
	tactician := (catalog typeAt: 'gadget.workbook.drone.tactician')
			inventoryItem: 'tactician'
			values: Dictionary new.
	tactician equippedSlotIdentifier: 'GadgetLeft'.
	scanner := (catalog typeAt: 'gadget.workbook.pulse.scanner')
			inventoryItem: 'scanner'
			values: Dictionary new.
	scanner equippedSlotIdentifier: 'GadgetRight'.
	weapon := (catalog typeAt: 'weapon.launch.akM')
			inventoryItem: 'weapon'
			values: (Dictionary new
					at: 'weaponDamage' put: 0.1;
					yourself)
			talentIdentifier: 'futurePerfect'.
	weapon equippedSlotIdentifier: 'RangedWeapon'.
	service
		replaceReadRows: {tactician.
				scanner.
				weapon}
		forOwner: owner.
	self
		assert: ((service workbookGadgetStatsFor: 'tactician' forVerifiedUser: owner)
				at: 'Duration')
		equals: 300.
	service
		selectSpecialization: 'Sharpshooter'
		perks: #('sharpshooter.tactician' 'sharpshooter.graphenebattery' 'sharpshooter.carbonfiberframe')
		forVerifiedUser: owner.
	stats := service workbookGadgetStatsFor: 'tactician' forVerifiedUser: owner.
	self assert: (stats at: 'Duration') closeTo: 345.
	self assert: (stats at: 'Scan Range') equals: 50.
	self assert: (stats at: 'Cooldown') equals: 20.
	self
		assert: ((service workbookGadgetStatsFor: 'scanner' forVerifiedUser: owner)
				at: 'Duration')
		equals: 8.
	graph := service profileGraphForVerifiedUser: owner.
	self assert: ((STON toString: graph) includesSubstring: '345 s').
	encounter := service
			gadgetEncounterFor: 'tactician'
			weapon: 'weapon'
			forVerifiedUser: owner.
	self assert: ((encounter statsAt: 0) at: 'Duration') closeTo: 345.
	self assert: (encounter recordWeaponKillFrom: 'weapon' at: 1).
	stats := encounter statsAt: 1.
	self assert: (stats at: 'Duration') closeTo: 345.
	self assert: (stats at: 'Scan Range') closeTo: 55.
	service clearSpecializationForVerifiedUser: owner.
	self
		assert: ((service workbookGadgetStatsFor: 'tactician' forVerifiedUser: owner)
				at: 'Duration')
		equals: 300
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSelectedSpecializationGadgetsCanBeClaimedOnceAndSurviveRestart [
	| owner perk item retry |
	self startInventory.
	owner := 'specialization-gadget-claim-owner'.
	perk := 'sharpshooter.tactician'.
	self
		should: [ service claimSpecializationGadgetForPerk: perk forVerifiedUser: owner ]
		raise: Error.
	service
		selectSpecialization: 'Sharpshooter'
		perks: #('sharpshooter.tactician' 'sharpshooter.graphenebattery')
		forVerifiedUser: owner.
	self
		should: [ service claimSpecializationGadgetForPerk: perk forVerifiedUser: 'other-owner' ]
		raise: Error.
	self
		should: [ service
				claimSpecializationGadgetForPerk: 'sharpshooter.graphenebattery'
				forVerifiedUser: owner ]
		raise: Error.
	item := service claimSpecializationGadgetForPerk: perk forVerifiedUser: owner.
	self
		assert: item definitionIdentifier
		equals: 'gadget.workbook.drone.tactician'.
	self assert: item equippedSlotIdentifier isNil.
	self
		assert: ((service workbookGadgetStatsFor: item itemIdentifier forVerifiedUser: owner)
				at: 'Duration')
		closeTo: 345.
	retry := service claimSpecializationGadgetForPerk: perk forVerifiedUser: owner.
	self assert: retry itemIdentifier equals: item itemIdentifier.
	service stop.
	service := nil.
	self startInventory.
	retry := service claimSpecializationGadgetForPerk: perk forVerifiedUser: owner.
	self assert: retry itemIdentifier equals: item itemIdentifier.
	self
		assert: (service
				rowsForVerifiedUser: owner
				offset: 0
				limit: 32) size
		equals: 1
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSheriffAutenticoUsesBuiltInBonusesAndNoDamageFalloff [
	| catalog weapon item rows owner id |
	catalog := CIGameItemTypes buildCatalog.
	weapon := catalog typeAt: 'weapon.workbook.theSheriff'.
	self assert: weapon namedReference kind equals: #exotic.
	self assert: weapon damageFalloffPolicy equals: #none.
	self assertEmpty: weapon inspectorFalloffRows.
	self
		assert: (catalog typeAt: 'weapon.workbook.slingshot') damageFalloffPolicy isNil.
	self
		assert: (catalog typeAt: 'weapon.ranged.pathfinder') damageFalloffPolicy
		equals: #curve.
	self assert: (weapon fixedAttributes collect: #magnitude) equals: #(0.35 1).
	self
		assert: (weapon fixedAttributes
				allSatisfy: [ :attribute | attribute evidence = 'Weapons Named + Exotics!E146' ]).
	owner := 'sheriff-owner'.
	id := 'theSheriff'.
	self startInventory.
	item := CIItemGenerator new
			generate: id
			type: weapon id
			values: {'weaponDamage' -> 0} asDictionary
			from: catalog
			using: [ 0 ].
	service replaceReadRows: {item} forOwner: owner.
	service
		equipWeapon: id
		inSlot: weapon slotIdentifier
		forVerifiedUser: owner.
	service stop.
	service := nil.
	self startInventory.
	item := (service
			rowsForVerifiedUser: owner
			offset: 0
			limit: 10) first.
	self assert: item itemIdentifier equals: id.
	self assert: item equippedSlotIdentifier equals: weapon slotIdentifier.
	weapon := catalog typeAt: item definitionIdentifier.
	self assert: weapon damageFalloffPolicy equals: #none.
	self assert: (item comparisonStats collect: #value) equals: #(0 0.35 1).
	rows := (weapon inspectorSectionsAtUtilityTier: 0 item: item) first third.
	self assert: rows first second asNumber equals: 526412.
	self assert: item talentIdentifier isNil
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testShinyMonkeyAndRiggerThresholdsAndUpgrades [
	| catalog runner loadout activate shinyMonkey rigger |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	shinyMonkey := 'brand.workbook.shinymonkey'.
	rigger := 'rigger'.
	loadout := [ :family :slots | 
		slots
			collect: [ :slot | 
				| type row |
				type := catalog activeDefinitions
						detect: [ :definition | 
							(definition isKindOf: CIWorkbookFamilyGearType)
								and: [ definition gearFamilyIdentifier = family
										and: [ definition gearSlotIdentifier = slot ] ] ].
				row := CIInventoryReadStore new
						grantItem: type id
						type: type id
						values: (runner
								generationValuesFor: type generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'families'
						using: [ 0 ].
				row equippedSlotIdentifier: slot.
				row ] ].
	activate := [ :family :slots :mode | 
		(CILoadoutFamilyEvaluator new
			evaluateRows: (loadout value: family value: slots)
			catalogue: catalog
			mode: mode) detect: [ :activation | activation family id = family ] ].
	#('Axel' 'Grease')
		do: [ :name | 
			| type |
			type := catalog
					typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier.
			self assert: type gearFamily identicalTo: (catalog gearFamilyAt: shinyMonkey) ].
	#(0 1 2 3)
		do: [ :count | 
			#(pve pvp)
				do: [ :mode | 
					| activation |
					activation := activate
							value: shinyMonkey
							value: (#('Mask' 'Gloves' 'KneePads') first: count)
							value: mode.
					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: ((mode = #pve ifTrue: [ #(0.15 0.05 0.52) ] ifFalse: [ #(0.15 0.05 0.52) ])
								first: count) ] ].
	#(1 2 3)
		do: [ :count | 
			| activation |
			activation := activate
					value: rigger
					value: (#('Mask' 'Chest' 'Backpack') first: count)
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: (2 to: count) asArray.
			self
				assertEmpty: (activation riggerDamageBuffOnGadgetInteraction: #use buffActive: false).
			self
				assert: (activation riggerCooldownAfterGadgetEndsBy: #cancel remainingSeconds: 12)
				equals: 12 ].
	#(#('Mask' 'Gloves' 'KneePads' 'Chest') #('Mask' 'Gloves' 'KneePads' 'Backpack') #('Mask' 'Gloves' 'Chest' 'Backpack'))
		withIndexDo: [ :slots :index | 
			| activation damage |
			activation := activate
					value: rigger
					value: slots
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: #(2 3 4).
			self
				assert: (activation modifiers collect: #magnitude) asArray
				equals: #(0.15 0.15).
			self
				assert: activation activeRiggerGadgetRule
				identicalTo: (catalog gearFamilyReferenceAt: 'Rigger') gadgetTalentRule.
			damage := #(0.50 0.25 0.50) at: index.
			#(use deploy changeTarget heal)
				do: [ :action | 
					self
						assert: (activation riggerDamageBuffOnGadgetInteraction: action buffActive: false)
						equals: {#interactedGadgetDamageBonus -> damage.
								#buffDurationSeconds -> 10} asDictionary.
					self
						assertEmpty: (activation riggerDamageBuffOnGadgetInteraction: action buffActive: true) ].
			self
				assertEmpty: (activation riggerDamageBuffOnGadgetInteraction: #hit buffActive: false).
			self
				assert: (activation riggerCooldownAfterGadgetEndsBy: #cancel remainingSeconds: 12)
				equals: (#(12 0 0) at: index).
			self
				assert: (activation riggerCooldownAfterGadgetEndsBy: #expire remainingSeconds: 12)
				equals: 12 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testShockAndAweAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'shockAndAwe' ].
	specs := {{standard id.
				'shockAndAwe'.
				#(20 0.20).
				#(15 0.08)}.
			#('gear.backpack.named.StrategicAlignment' 'perfectShockAndAwe' #(27 0.20) #(20 0.12))}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Backpack'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			#(pve pvp)
				do: [ :mode | 
					| encounter profile duration bonus verify |
					encounter := service
							gearTalentEncounterFor: spec second
							forVerifiedUser: spec second
							mode: mode.
					profile := mode = #pve ifTrue: [ spec third ] ifFalse: [ spec fourth ].
					duration := profile first.
					bonus := profile second.
					verify := [ :time :expected | 
						self assert: (encounter totalSkillDamageBonusAt: time) closeTo: expected.
						self
							assert: (encounter shockAndAweGadgetRepairBonusAt: time)
							closeTo: expected ].
					encounter recordShockAndAweStatusAppliedToEnemy: nil at: 0.
					encounter recordEnemyShotCritical: true at: 0.
					verify value: 0 value: 0.
					encounter recordShockAndAweStatusAppliedToEnemy: 'first-enemy' at: 1.
					verify value: 1 value: bonus.
					verify value: duration + 0.99 value: bonus.
					verify value: duration + 1 value: 0.
					encounter
						recordShockAndAweStatusAppliedToEnemy: 'first-enemy'
						at: duration + 1.
					encounter
						recordShockAndAweStatusAppliedToEnemy: 'second-enemy'
						at: duration + 2.
					verify value: duration * 2 + 1 value: bonus.
					verify value: duration * 2 + 2 value: 0 ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testShroudCombatEventsAfterReload [
	| catalog type store id item encounter roles multiplier |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'weapon.marksmanRifle.exotic.Shroud'.
	store := CIInventoryReadStore new.
	id := 'generated-shroud'.
	self startInventory.
	item := store
			grantItem: id
			type: type id
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			forOwner: id
			using: [ 0.5 ].
	self assert: item talentIdentifier equals: type id , '.talent'.
	service replaceReadRows: {item} forOwner: id.
	service
		equipWeapon: id
		inSlot: type slotIdentifier
		forVerifiedUser: id.
	service stop.
	service := nil.
	self startInventory.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: encounter evidence equals: 'Weapons Named + Exotics!E169'.
	multiplier := [ :target | 
		encounter
			shroudDamageMultiplierFrom: id
			target: target
			hostilesInCombat: roles ].
	roles := Dictionary new.
	self assert: (multiplier value: 'absent') equals: 1.
	roles at: 'proxy' put: #gadgetProxy.
	roles at: 'ordinary' put: #ordinary.
	self assert: (multiplier value: 'proxy') equals: 9 / 4.
	self assert: (multiplier value: 'ordinary') equals: 9 / 4.
	roles at: 'support' put: #support.
	self assert: (multiplier value: 'support') equals: 9 / 4.
	self assert: (multiplier value: 'proxy') equals: 1.
	roles at: 'medic' put: #medic.
	roles at: 'tank' put: #miniTank.
	roles at: 'hound' put: #warhound.
	self assert: (multiplier value: 'medic') equals: 9 / 4.
	self assert: (multiplier value: 'hound') equals: 9 / 4.
	self assert: (multiplier value: 'support') equals: 1.
	self assert: (multiplier value: 'tank') equals: 1.
	self
		assert: (encounter
				shroudDamageMultiplierFrom: 'other'
				target: 'medic'
				hostilesInCombat: roles)
		equals: 1.
	self
		assert: (encounter
				shroudDamageFrom: id
				target: 'medic'
				hostilesInCombat: roles
				shotDamage: 100
				headhunterBonus: 20)
		equals: 270.
	self
		assert: (encounter
				shroudDamageFrom: id
				target: 'support'
				hostilesInCombat: roles
				shotDamage: 100
				headhunterBonus: 20)
		equals: 120.
	roles removeKey: 'medic'.
	roles removeKey: 'hound'.
	self assert: (multiplier value: 'medic') equals: 1.
	self assert: (multiplier value: 'tank') equals: 9 / 4.
	roles removeKey: 'support'.
	roles removeKey: 'tank'.
	self assert: (multiplier value: 'proxy') equals: 9 / 4
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSignatureAmmoDeviceDestructionAndMultikillsUseDistinctEvents [
	| technician gunner demolitionist |
	technician := self
			signatureAmmoEncounterNamed: 'Technician'
			selected: #('technician.micromissileammoacquisition' 'technician.groupsignatureammoacquisition').
	gunner := self
			signatureAmmoEncounterNamed: 'Gunner'
			selected: #('gunner.762minigunammoacquisition' 'gunner.groupsignatureammoacquisition').
	demolitionist := self
			signatureAmmoEncounterNamed: 'Demolitionist'
			selected: #('demolitionist.40mmammoacquisition' 'demolitionist.groupsignatureammosupply').
	#(skillProxy drone robotics)
		do: [ :target | 
			self
				assertSignatureAmmo: (technician
						signatureAmmoForDestroyedHostileTarget: target
						fromSignatureWeapon: true)
				personal: 3
				group: 1 ].
	self
		assertSignatureAmmo: (technician
				signatureAmmoForDestroyedHostileTarget: #human
				fromSignatureWeapon: false)
		personal: 0
		group: 0.
	self
		assertSignatureAmmo: (gunner
				signatureAmmoForKillsWithoutReleasingTrigger: 1
				fromSignatureWeapon: false)
		personal: 0
		group: 0.
	self
		assertSignatureAmmo: (gunner
				signatureAmmoForKillsWithoutReleasingTrigger: 2
				fromSignatureWeapon: false)
		personal: 3
		group: 1.
	self
		assertSignatureAmmo: (gunner
				signatureAmmoForKillsWithoutReleasingTrigger: 2
				fromSignatureWeapon: true)
		personal: 0
		group: 0.
	self
		assertSignatureAmmo: (demolitionist
				signatureAmmoForEnemyKillWithHeadshot: false
				targetHadStatusEffect: false
				explosive: true
				distance: nil
				fromSignatureWeapon: false)
		personal: 3
		group: 0.
	self
		assertSignatureAmmo: (demolitionist
				signatureAmmoForExplosiveMultikill: 1
				fromSignatureWeapon: false)
		personal: 0
		group: 0.
	self
		assertSignatureAmmo: (demolitionist
				signatureAmmoForExplosiveMultikill: 2
				fromSignatureWeapon: false)
		personal: 0
		group: 2.
	self
		assertSignatureAmmo: (demolitionist
				signatureAmmoForExplosiveMultikill: 2
				fromSignatureWeapon: true)
		personal: 0
		group: 0.
	gunner := self
			signatureAmmoEncounterNamed: 'Gunner'
			selected: #('gunner.groupsignatureammoacquisition').
	self
		assertSignatureAmmo: (gunner
				signatureAmmoForKillsWithoutReleasingTrigger: 2
				fromSignatureWeapon: false)
		personal: 0
		group: 1
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSignatureAmmoSingleKillsHonorQualificationAndWeaponExclusions [
	| sharpshooter survivalist firewall kill |
	sharpshooter := self
			signatureAmmoEncounterNamed: 'Sharpshooter'
			selected: #('sharpshooter.50caliberammoacquisition' 'sharpshooter.groupsigantureammosupply' 'sharpshooter.breathcontrol').
	survivalist := self
			signatureAmmoEncounterNamed: 'Survivalist'
			selected: #('survivalist.explosiveboltaqusition' 'survivalist.groupsigantureammosupply').
	firewall := self
			signatureAmmoEncounterNamed: 'Firewall'
			selected: #('firewall.firewallammoacquisition' 'firewall.groupsignatureammoacquisition').
	kill := [ :encounter :headshot :status :metres :signature | 
		encounter
			signatureAmmoForEnemyKillWithHeadshot: headshot
			targetHadStatusEffect: status
			explosive: false
			distance: metres
			fromSignatureWeapon: signature ].
	self
		assertSignatureAmmo: (kill
				valueWithArguments: {sharpshooter.
						true.
						false.
						nil.
						false})
		personal: 2
		group: 1.
	self
		assertSignatureAmmo: (kill
				valueWithArguments: {sharpshooter.
						true.
						false.
						nil.
						true})
		personal: 0
		group: 0.
	self
		assertSignatureAmmo: (kill
				valueWithArguments: {sharpshooter.
						false.
						true.
						nil.
						false})
		personal: 0
		group: 0.
	self
		assertSignatureAmmo: (kill
				valueWithArguments: {survivalist.
						false.
						true.
						nil.
						false})
		personal: 3
		group: 3.
	self
		assertSignatureAmmo: (kill
				valueWithArguments: {survivalist.
						false.
						true.
						nil.
						true})
		personal: 0
		group: 0.
	self
		assertSignatureAmmo: (kill
				valueWithArguments: {survivalist.
						true.
						false.
						nil.
						false})
		personal: 0
		group: 0.
	self
		assertSignatureAmmo: (kill
				valueWithArguments: {firewall.
						false.
						false.
						10.
						false})
		personal: 3
		group: 1.
	self
		assertSignatureAmmo: (kill
				valueWithArguments: {firewall.
						false.
						false.
						10.01.
						false})
		personal: 0
		group: 0.
	self
		assertSignatureAmmo: (kill
				valueWithArguments: {firewall.
						false.
						false.
						10.
						true})
		personal: 0
		group: 0
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSignatureWeaponClaimsRequireMatchingSelectionAndSurviveRestart [
	| owner perk item retry |
	self startInventory.
	owner := 'signature-weapon-claim-owner'.
	perk := 'gunner.minigun'.
	self
		should: [ service claimSpecializationSignatureWeaponForPerk: perk forVerifiedUser: owner ]
		raise: Error.
	service
		selectSpecialization: 'Gunner'
		perks: {perk.
				'gunner.riotfoamgrenade'}
		forVerifiedUser: owner.
	self
		should: [ service
				claimSpecializationSignatureWeaponForPerk: 'gunner.riotfoamgrenade'
				forVerifiedUser: owner ]
		raise: Error.
	self
		should: [ service
				claimSpecializationSignatureWeaponForPerk: perk
				forVerifiedUser: 'other-owner' ]
		raise: Error.
	item := service
			claimSpecializationSignatureWeaponForPerk: perk
			forVerifiedUser: owner.
	self
		assert: item definitionIdentifier
		equals: 'weapon.signature.gunner.minigun'.
	service stop.
	service := nil.
	self startInventory.
	retry := service
			claimSpecializationSignatureWeaponForPerk: perk
			forVerifiedUser: owner.
	self assert: retry itemIdentifier equals: item itemIdentifier.
	self deny: (retry permitsCapturedEquipmentSlot: 'RangedWeapon').
	self
		assert: (service
				rowsForVerifiedUser: owner
				offset: 0
				limit: 32) size
		equals: 1
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSignatureWeaponRewardsClaimWithSourceNamesAndUnspecifiedCombatStats [
	| catalog store owner cases |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	owner := 'signature-weapon-reward-types'.
	cases := #(#('Sharpshooter' 'sharpshooter.tac50crifle' 'TAC-50 C Rifle' 'Specializations!G18') #('Survivalist' 'survivalist.crossbow' 'Crossbow' 'Specializations!K18') #('Technician' 'technician.p017launcher' 'P-017 Launcher' 'Specializations!G38') #('Gunner' 'gunner.minigun' 'Minigun' 'Specializations!K37') #('Demolitionist' 'demolitionist.m32a1multishotgrenadelauncher' 'M32A1 Multi-shot Grenade Launcher' 'Specializations!G57') #('Firewall' 'firewall.k8jetstreamflamethrower' 'K8-JetStream Flamethrower' 'Specializations!K57')).
	cases
		do: [ :row | 
			| item type perk |
			store
				specialization: (CISpecializationSelection specialization: row first perks: {row second})
				forOwner: owner.
			item := store
					claimSpecializationSignatureWeaponForPerk: row second
					from: catalog
					forOwner: owner.
			self assert: item displayName equals: row third.
			self deny: (item permitsCapturedEquipmentSlot: 'RangedWeapon').
			type := catalog typeAt: item definitionIdentifier.
			perk := type rewardPerk.
			self assert: perk evidence equals: row fourth.
			self assert: perk equipmentReward weaponStatistics isNil.
			self assertEmpty: (catalog talentPoolFor: type id) ].
	self assert: (store allRowsForOwner: owner) size equals: 6
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSkillEfficiencyUsesActualHasteForCooldownAndDoublesOnlyTheReportedHaste [
	| rule actual reported |
	rule := CIGameItemTypes buildCatalog attributeCatalogue
			ruleAt: 'skillEfficiency'.
	self assert: rule evidence equals: 'Attribute Info!E49,G49'.
	actual := rule actualContributionsForEfficiency: 0.2.
	self
		assert: actual keys asSet
		equals: #(skillDamage skillHaste skillDuration skillHealth repairSkills statusEffects)
				asSet.
	self assert: (actual values allSatisfy: [ :value | value = 0.2 ]).
	reported := rule reportedContributionsForEfficiency: 0.2.
	self assert: (reported at: #skillHaste) closeTo: 0.4.
	reported at: #skillHaste put: 0.2.
	self assert: reported equals: actual.
	self assert: (rule cooldownSecondsFromBase: 60 efficiency: 0.2) closeTo: 50.
	self assert: (rule cooldownSecondsFromBase: 60 efficiency: 1) equals: 30.
	self assert: (rule cooldownSecondsFromBase: 60 efficiency: 0) equals: 60.
	self
		assert: (rule
				cooldownSecondsFromBase: 60
				skillHaste: 0.50
				efficiency: 0.20)
		closeTo: 60 / 1.70.
	self
		assert: (rule
				cooldownSecondsFromBase: 60
				skillHaste: 0.50
				efficiency: 0)
		equals: 40.
	self
		assert: (rule
				cooldownSecondsFromBase: 60
				skillHaste: 0
				efficiency: 0.20)
		closeTo: 50.
	self
		should: [ rule
				cooldownSecondsFromBase: 60
				skillHaste: nil
				efficiency: 0.20 ]
		raise: Error.
	self
		should: [ rule
				cooldownSecondsFromBase: 60
				skillHaste: -1.20
				efficiency: 0.10 ]
		raise: Error.
	self should: [ rule actualContributionsForEfficiency: -0.1 ] raise: Error
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSkillInfoDamageMatrixAfterReload [
	| catalog path store owner familyRows variants restored marked |
	catalog := CIGameItemTypes buildCatalog.
	path := (directory / 'skill-info-matrix.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	owner := 'skill-info-matrix'.
	familyRows := #(#('Trap' 'Shrapnel' 37 #(explosiveDamage damageToArmor)) #('Turret' 'Incinerator' 38 #(damageToArmor)) #('Turret' 'Artillery' 39 #(explosiveDamage damageToArmor)) #('Turret' 'Sniper' 40 #()) #('Turret' 'Assault' 41 #()) #('Sticky Bomb' 'Explosive' 42 #(explosiveDamage damageToArmor)) #('Sticky Bomb' 'Burn' 43 #(damageToArmor)) #('Hive' 'Stinger' 44 #(damageToArmor)) #('Drone' 'Bombardier' 45 #(explosiveDamage damageToArmor)) #('Drone' 'Striker' 46 #()) #('Chem Launcher' 'Firestarter' 47 #(damageToArmor)) #('Chem Launcher' 'Oxidizer' 48 #(damageToArmor damageToTargetsOutOfCover)) #('Seeker' 'Explosive' 49 #(explosiveDamage damageToArmor)) #('Seeker' 'Cluster' 50 #(explosiveDamage damageToArmor)) #('Seeker' 'Airburst' 51 #(damageToArmor)) #('Firefly' 'Burster' 52 #(explosiveDamage damageToArmor)) #('Firefly' 'Demolisher' 53 #(damageToArmor damageToTargetsOutOfCover))).
	variants := familyRows
			collect: [ :spec | (catalog gadgetFamilyNamed: spec first) variantNamed: spec second ].
	variants
		do: [ :variant | 
			| id |
			id := CIWorkbookGadgetData identifierFor: variant.
			store
				grantItem: id
				type: id
				values: Dictionary new
				from: catalog
				forOwner: owner ].
	restored := (CIInventorySnapshotStore at: path) allRowsForOwner: owner.
	self assert: restored size equals: 17.
	marked := 0.
	variants
		withIndexDo: [ :variant :index | 
			| item actual spec row |
			item := restored
					detect: [ :each | each definitionIdentifier = (CIWorkbookGadgetData identifierFor: variant) ].
			actual := (catalog typeAt: item definitionIdentifier)
					workbookVariantDefinition.
			spec := familyRows at: index.
			row := spec third asString.
			self assert: actual documentedDamageAttributes equals: spec fourth.
			self
				assert: actual damageAttributeEvidence
				equals: 'Skill Info!M' , row , ':U' , row.
			marked := marked + actual documentedDamageAttributes size ].
	self assert: marked equals: 23.
	self
		assert: ((catalog gadgetFamilyNamed: 'Pulse') variantNamed: 'Scanner')
				damageAttributeEvidence isNil
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSkilledAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'skilled' ].
	specs := {{standard id.
				'skilled'.
				0.25.
				0.20}.
			#('gear.chest.named.CaesarsGuard' 'perfectlySkilled' 0.30 0.25)}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Chest'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			#(pve pvp)
				do: [ :mode | 
					| encounter chance remaining ready |
					encounter := service
							gearTalentEncounterFor: spec second
							forVerifiedUser: spec second
							mode: mode.
					chance := mode = #pve ifTrue: [ spec third ] ifFalse: [ spec fourth ].
					remaining := {#hive -> 9.
							#pulse -> 2.
							#shield -> 0} asDictionary.
					ready := {#hive -> 0.
							#pulse -> 0.
							#shield -> 0} asDictionary.
					self
						assert: (encounter
								recordGadgetKillAt: 0
								roll: chance
								remainingGadgetCooldowns: remaining)
						equals: remaining.
					self
						assert: (encounter
								recordGadgetKillAt: 1
								roll: chance - 0.001
								remainingGadgetCooldowns: remaining)
						equals: ready.
					self assert: (remaining at: #hive) equals: 9.
					self assert: (encounter gadgetCooldownOnStart: 8 at: 2) equals: 8.
					encounter
						recordGadgetKillAt: 3
						roll: 0
						remainingGadgetCooldowns: ready.
					encounter
						recordGadgetKillAt: 4
						roll: 0
						remainingGadgetCooldowns: ready.
					self assert: (encounter gadgetCooldownOnStart: 0 at: 5) equals: 0.
					self assert: (encounter gadgetCooldownOnStart: 8 at: 5) equals: 0.
					self assert: (encounter gadgetCooldownOnStart: 8 at: 5) equals: 8 ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSkilledGearTalentBanksOnlyOneResetForTheNextGadget [
	| catalog encounter ready |
	catalog := CIGameItemTypes buildCatalog.
	encounter := CIGearTalentEncounter talent: (catalog talentAt: 'skilled').
	ready := {#hive -> 0.
			#pulse -> 0} asDictionary.
	encounter
		recordGadgetKillAt: 0
		roll: 0.25
		remainingGadgetCooldowns: ready.
	self assert: (encounter gadgetCooldownOnStart: 10 at: 1) equals: 10.
	self
		assert: (encounter
				recordGadgetKillAt: 2
				roll: 0.1
				remainingGadgetCooldowns: ready)
		equals: ready.
	encounter
		recordGadgetKillAt: 3
		roll: 0.1
		remainingGadgetCooldowns: ready.
	self assert: (encounter gadgetCooldownOnStart: 0 at: 4) equals: 0.
	self assert: (encounter gadgetCooldownOnStart: 10 at: 5) equals: 0.
	self assert: (encounter gadgetCooldownOnStart: 20 at: 5) equals: 20
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSkilledGearTalentResetsActiveCooldownsAtDocumentedChances [
	| catalog reference remaining ready |
	catalog := CIGameItemTypes buildCatalog.
	reference := catalog talentReferenceAt: 'Gear Talents!D21'.
	self assert: reference talentIdentifier equals: 'skilled'.
	self assert: reference perfectTalentIdentifier equals: 'perfectlySkilled'.
	remaining := {#hive -> 9.
			#pulse -> 2.
			#shield -> 0} asDictionary.
	ready := {#hive -> 0.
			#pulse -> 0.
			#shield -> 0} asDictionary.
	{{reference talentIdentifier.
			#pve.
			0.25.
			0.24}.
		{reference perfectTalentIdentifier.
			#pve.
			0.30.
			0.29}.
		{reference talentIdentifier.
			#pvp.
			0.20.
			0.19}.
		{reference perfectTalentIdentifier.
			#pvp.
			0.25.
			0.24}}
		do: [ :row | 
			| talent encounter |
			talent := catalog talentAt: row first.
			self assert: talent eligibility equals: #Chest.
			encounter := CIGearTalentEncounter talent: talent mode: row second.
			self
				assert: (encounter
						recordGadgetKillAt: 0
						roll: row third
						remainingGadgetCooldowns: remaining)
				equals: remaining.
			self
				assert: (encounter
						recordGadgetKillAt: 1
						roll: row fourth
						remainingGadgetCooldowns: remaining)
				equals: ready.
			self assert: (encounter gadgetCooldownOnStart: 8 at: 2) equals: 8 ].
	self assert: (remaining at: #hive) equals: 9
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSlingshotGeneratesWithDocumentedTotalOptimalRange [
	| catalog weapon range item comparison |
	catalog := CIGameItemTypes buildCatalog.
	weapon := catalog typeAt: 'weapon.workbook.slingshot'.
	self assert: weapon statisticsReference weaponClass equals: #smg.
	self assert: weapon optimalRangeMetres equals: 60.
	self
		assert: (weapon namedReference fieldAt: #talentOrAttribute)
		equals: '+45 Optimal Range (60 total)'.
	range := weapon fixedAttributes
			detect: [ :attribute | attribute statIdentifier = 'optimalRangeMetres' ].
	self assert: range magnitude equals: 60.
	self assert: range unit equals: #metres.
	self assert: range evidence equals: 'Weapons!M142'.
	item := CIItemGenerator new
			generate: 'slingshot'
			type: weapon id
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			using: [ 0 ].
	comparison := item comparisonStats
			detect: [ :stat | stat statIdentifier = 'optimalRangeMetres' ].
	self assert: comparison value equals: 60.
	self assert: item talentIdentifier isNil.
	self
		should: [ CIItemGenerator new
				generate: 'bad'
				type: weapon id
				values: {'weaponDamage' -> 0.10.
						'optimalRangeMetres' -> 61} asDictionary
				from: catalog
				using: [ 0 ] ]
		raise: Error
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSoftSpotCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.assaultRifle.AUGA3CQC' 'softSpot' 0.19) #('weapon.rifle.named.Achilles' 'weapon.rifle.named.Achilles.talent' 0.24) #('weapon.marksmanRifle.named.Instigator' 'weapon.marksmanRifle.named.Instigator.talent' 0.24)).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: 'RangedWeapon'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			encounter
				recordEnemyHitFrom: id
				critical: false
				headshot: true
				at: 0.
			encounter recordWeakpointDestroyedFrom: 'other' at: 1.
			self assert: ((encounter damageBonusesAt: 1) at: #weaponDamage) equals: 0.
			encounter recordWeakpointDestroyedFrom: id at: 2.
			self
				assert: ((encounter damageBonusesAt: 2) at: #weaponDamage)
				closeTo: spec third.
			self
				assert: ((encounter damageBonusesAt: 16.99) at: #weaponDamage)
				closeTo: spec third.
			self assert: ((encounter damageBonusesAt: 17) at: #weaponDamage) equals: 0.
			encounter recordWeakpointDestroyedFrom: id at: 18.
			self
				assert: ((encounter damageBonusesAt: 18) at: #weaponDamage)
				closeTo: spec third ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSokolovThresholdsAndNamedLinks [
	| catalog family runner store evaluator rows |
	catalog := CIGameItemTypes buildCatalog.
	family := catalog
			gearFamilyAt: (CIWorkbookFamilyData brandIdentifierFor: 'Sokolov Concern').
	runner := CIGearCatalogRunner new.
	store := CIInventoryReadStore new.
	evaluator := CILoadoutFamilyEvaluator new.
	rows := #('Mask' 'Gloves' 'KneePads')
			collect: [ :slot | 
				| definition row |
				definition := catalog activeDefinitions
						detect: [ :each | 
							(each isKindOf: CIWorkbookFamilyGearType)
								and: [ each gearFamily == family and: [ each gearSlotIdentifier = slot ] ] ].
				row := store
						grantItem: definition id
						type: definition id
						values: (runner
								generationValuesFor: definition generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'sokolov'.
				row equippedSlotIdentifier: slot.
				row ].
	#(pve pvp)
		do: [ :mode | 
			(0 to: 3)
				do: [ :count | 
					| activation |
					activation := (evaluator
							evaluateRows: (rows first: count)
							catalogue: catalog
							mode: mode) detect: [ :each | each family == family ].

					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #stat) asArray
						equals: (#(smgDamage criticalHitDamage criticalHitChance) first: count).
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: (#(0.12 0.13 0.08) first: count) ] ].
	#('Firm Handshake')
		do: [ :name | 
			| variant description |
			variant := catalog
					typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier.
			description := variant magritteDescription children
					detect: [ :each | each label = 'Gear family' ].
			self assert: (description read: variant) identicalTo: family ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSparkAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'spark' ].
	specs := {{standard id.
				'spark'.
				0.15.
				0.14.
				15.
				8}.
			#('gear.chest.named.DoorKickersKnock' 'perfectSpark' 0.18 0.18 20 12)}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Chest'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			#(pve pvp)
				do: [ :mode | 
					| encounter bonus duration |
					encounter := service
							gearTalentEncounterFor: spec second
							forVerifiedUser: spec second
							mode: mode.
					bonus := mode = #pve ifTrue: [ spec third ] ifFalse: [ spec fourth ].
					duration := mode = #pve ifTrue: [ spec fifth ] ifFalse: [ spec sixth ].
					self assert: (encounter totalWeaponDamageBonusAt: 0) equals: 0.
					encounter recordGadgetDamageToEnemy: nil at: 0.
					encounter
						recordWeaponDamageToEnemy: 'enemy'
						at: 0
						remainingGadgetCooldowns: Dictionary new.
					self assert: (encounter totalWeaponDamageBonusAt: 0) equals: 0.
					encounter recordGadgetDamageToEnemy: 'enemy' at: 1.
					self assert: (encounter totalWeaponDamageBonusAt: 1) closeTo: bonus.
					encounter recordGadgetDamageToEnemy: 'another' at: duration.
					self
						assert: (encounter totalWeaponDamageBonusAt: duration + 0.99)
						closeTo: bonus.
					self assert: (encounter totalWeaponDamageBonusAt: duration + 1) equals: 0.
					encounter recordGadgetDamageToEnemy: 'another' at: duration + 1.
					self
						assert: (encounter totalWeaponDamageBonusAt: duration + 1)
						closeTo: bonus.
					encounter := service
							gearTalentEncounterFor: spec second
							forVerifiedUser: spec second
							mode: mode.
					self assert: (encounter totalWeaponDamageBonusAt: duration + 1) equals: 0 ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSpecializationConditionalPerksHonorRangeCooldownAndPvP [
	| catalog loadout field pve pvp demolitionist targets |
	catalog := CIGameItemTypes buildCatalog.
	loadout := catalog
			specializationLoadoutNamed: 'Technician'
			selected: #('technician.faradayfield').
	field := CISpecializationEncounter
			forLoadout: loadout
			mode: #pve
			startedAt: 0.
	self
		assert: (field
				faradayImmunitiesForPartyMember: true
				atDistance: 5
				deployed: true
				disrupted: false)
		equals: #(shock disrupt).
	self
		assertEmpty: (field
				faradayImmunitiesForPartyMember: true
				atDistance: 5
				deployed: true
				disrupted: true).
	self
		assertEmpty: (field
				faradayImmunitiesForPartyMember: true
				atDistance: 6
				deployed: true
				disrupted: false).
	self
		assertEmpty: (field
				faradayImmunitiesForPartyMember: false
				atDistance: 5
				deployed: true
				disrupted: false).
	loadout := catalog
			specializationLoadoutNamed: 'Firewall'
			selected: #('firewall.fieryresponse').
	pve := CISpecializationEncounter
			forLoadout: loadout
			mode: #pve
			startedAt: 0.
	pvp := CISpecializationEncounter
			forLoadout: loadout
			mode: #pvp
			startedAt: 0.
	targets := {'edge' -> 5.
			'out' -> 6} asDictionary.
	self
		assert: (pve fieryResponseBurnTargetsOnArmorBreak: targets at: 0)
		equals: #('edge').
	self assertEmpty: (pvp fieryResponseBurnTargetsOnArmorBreak: targets at: 0).
	loadout := catalog
			specializationLoadoutNamed: 'Demolitionist'
			selected: #('demolitionist.bracedforimpact').
	demolitionist := CISpecializationEncounter
			forLoadout: loadout
			mode: #pve
			startedAt: 0.
	self assert: (demolitionist blocksExplosionAt: 0).
	self deny: (demolitionist blocksExplosionAt: 59).
	self assert: (demolitionist blocksExplosionAt: 60)
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSpecializationEquipmentRewardsRetainWorkbookReferencesAndUnspecifiedStats [
	| catalog equipped firestarter diceros emp |
	catalog := CIGameItemTypes buildCatalog.
	equipped := catalog specializations
			flatCollect: [ :each | (each perks collect: #equipmentReward) reject: #isNil ].
	#(grenade sidearm signatureWeapon)
		do: [ :kind | self assert: (equipped count: [ :reward | reward kind = kind ]) equals: 6 ].
	(equipped select: [ :reward | reward kind = #signatureWeapon ])
		do: [ :reward | 
			self assert: reward weaponStatistics isNil.
			self assert: reward namedWeaponReference isNil ].
	firestarter := ((catalog specializationNamed: 'Firewall')
			perkAt: 'firewall.firestartersawedoffshotgun') equipmentReward.
	self assert: firestarter weaponStatistics name equals: 'Firestarter'.
	self assert: firestarter weaponStatistics id equals: 'Weapons!C164'.
	self
		assert: ((firestarter namedWeaponReference fieldAt: #talentOrAttribute)
				includesSubstring: 'Primer Rounds').
	diceros := ((catalog specializationNamed: 'Demolitionist')
			perkAt: 'demolitionist.dicerosspecial') equipmentReward.
	self
		assert: ((diceros namedWeaponReference fieldAt: #talentOrAttribute)
				includesSubstring: '4%').
	emp := (catalog specializationNamed: 'Technician')
			perkAt: 'technician.empgrenade'.
	self assert: emp equipmentReward appliedStatuses equals: #(disrupt).
	self assert: (emp description includesSubstring: 'electrical abilities')
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSpecializationGadgetBehaviorsUseWorkbookTargetRulesAndTierStats [
	| catalog variant banshee profile stats loadout result artificer striker |
	catalog := CIGameItemTypes buildCatalog.
	variant := [ :id | (catalog typeAt: 'gadget.workbook.' , id) workbookVariantDefinition ].
	self
		assert: (variant value: 'drone.tactician') behaviorProfile effects
		equals: #(markHostileTarget).
	self
		assert: (variant value: 'seeker.mender') behaviorProfile targetKind
		equals: #ally.
	self
		assert: (variant value: 'turret.artillery') behaviorProfile delivery
		equals: #indirectFire.
	banshee := variant value: 'pulse.banshee'.
	profile := banshee behaviorProfile.
	self assert: profile ignoresCover.
	self assert: profile evidence equals: 'Specializations!K31:L31'.
	loadout := catalog
			specializationLoadoutNamed: 'Gunner'
			selected: #('gunner.banshee' 'gunner.microwaveamplifier' 'gunner.directionaltransmitter').
	stats := banshee
			knownStatsAtTier: 1
			withSpecializationUpgrades: (loadout resolvedGadgetUpgradesForType: 'gadget.workbook.pulse.banshee').
	result := profile
			effectsForTargetKind: #enemy
			ownedByAgent: false
			holstered: false
			withinAffectedArea: true
			stats: stats.
	self assert: (result at: #effects) equals: #(disorient).
	self assert: ((result at: #stats) at: 'Disorient Duration') closeTo: 5.06.
	self assert: ((result at: #stats) at: 'Radius') closeTo: 34.5.
	self
		assertEmpty: (profile
				effectsForTargetKind: #ally
				ownedByAgent: false
				holstered: false
				withinAffectedArea: true
				stats: stats).
	self
		assertEmpty: (profile
				effectsForTargetKind: #enemy
				ownedByAgent: false
				holstered: false
				withinAffectedArea: false
				stats: stats).
	artificer := variant value: 'hive.artificer'.
	profile := artificer behaviorProfile.
	stats := artificer knownStatsAtTier: 0.
	self
		assertEmpty: (profile
				effectsForTargetKind: #friendlyGadget
				ownedByAgent: false
				holstered: true
				withinAffectedArea: true
				stats: stats).
	result := profile
			effectsForTargetKind: #friendlyGadget
			ownedByAgent: true
			holstered: true
			withinAffectedArea: true
			stats: stats.
	self
		assert: (result at: #effects)
		equals: #(boostGadget refreshGadget repairGadget).
	self assert: ((result at: #stats) at: 'Skill Refresh') equals: 3.
	self
		deny: (profile
				effectsForTargetKind: #friendlyGadget
				ownedByAgent: false
				holstered: false
				withinAffectedArea: true
				stats: stats) isEmpty.
	striker := variant value: 'shield.striker'.
	profile := striker behaviorProfile.
	self
		assert: (profile
				allowsSignatureWeapon: 'weapon.signature.firewall.k8jetstreamflamethrower').
	self deny: (profile allowsSignatureWeapon: 'weapon.signature.gunner.minigun').
	self
		assert: (profile
				damageBonusForEnemiesInFront: 3
				recipientIsOwner: false
				allyBehind: true
				stats: (striker knownStatsAtTier: 0))
		closeTo: 0.15.
	self
		assert: (profile
				damageBonusForEnemiesInFront: 3
				recipientIsOwner: false
				allyBehind: false
				stats: (striker knownStatsAtTier: 0))
		equals: 0.
	self
		assert: (profile
				damageBonusForEnemiesInFront: 3
				recipientIsOwner: true
				allyBehind: false
				stats: (striker knownStatsAtTier: 1)) isNil
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSpecializationGadgetUpgradesKeepUnspecifiedEffectsOutOfStats [
	| catalog upgrades conflicts mortar carbon magnetic |
	catalog := CIGameItemTypes buildCatalog.
	upgrades := catalog specializations
			flatCollect: [ :specialization | specialization perks select: [ :perk | perk gadgetUpgrade notNil ] ].
	self assert: upgrades size equals: 12.
	conflicts := upgrades reject: [ :perk | perk gadgetUpgrade isResolved ].
	self
		assert: (conflicts collect: #id) asSet
		equals: #('sharpshooter.carbonfiberframe' 'survivalist.magneticdisc') asSet.
	conflicts
		do: [ :perk | 
			| upgrade variant |
			upgrade := perk gadgetUpgrade.
			variant := (catalog typeAt: upgrade gadgetTypeIdentifier)
					workbookVariantDefinition.
			self deny: perk description isEmpty.
			self assert: upgrade resolvedTrack isNil.
			self assert: upgrade resolvedMagnitude isNil.
			self assert: upgrade reportedMagnitude > 0.
			self deny: upgrade reviewEvidence isEmpty.
			self
				assert: (variant knownStatsAtTier: 0 withSpecializationUpgrades: {upgrade})
				equals: (variant knownStatsAtTier: 0 withSpecializationUpgrades: #()) ].
	carbon := ((catalog specializationNamed: 'Sharpshooter')
			perkAt: 'sharpshooter.carbonfiberframe') gadgetUpgrade.
	magnetic := ((catalog specializationNamed: 'Survivalist')
			perkAt: 'survivalist.magneticdisc') gadgetUpgrade.
	self assert: carbon supportedTargetTrack label equals: 'Scan Range'.
	self assert: magnetic supportedTargetTrack label equals: 'Health'.
	mortar := ((catalog specializationNamed: 'Demolitionist')
			perkAt: 'demolitionist.cyclonemagazine') gadgetUpgrade.
	self assert: mortar reportedStatLabel equals: 'Extra Mortar Ammo'.
	self assert: mortar reportedMagnitude equals: 1.
	self assert: mortar unit equals: #count.
	self assert: mortar resolvedTrack label equals: 'Ammo'
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSpecializationGrenadeClaimsRequireSelectedPerkAndSurviveRestart [
	| owner perk item retry |
	self startInventory.
	owner := 'specialization-grenade-claim-owner'.
	perk := 'technician.empgrenade'.
	self
		should: [ service claimSpecializationGrenadeForPerk: perk forVerifiedUser: owner ]
		raise: Error.
	service
		selectSpecialization: 'Technician'
		perks: {perk.
				'technician.artificer'}
		forVerifiedUser: owner.
	self
		should: [ service
				claimSpecializationGrenadeForPerk: 'technician.artificer'
				forVerifiedUser: owner ]
		raise: Error.
	self
		should: [ service claimSpecializationGrenadeForPerk: perk forVerifiedUser: 'other-owner' ]
		raise: Error.
	item := service claimSpecializationGrenadeForPerk: perk forVerifiedUser: owner.
	self
		assert: item definitionIdentifier
		equals: 'grenade.specialization.technician.empgrenade'.
	retry := service claimSpecializationGrenadeForPerk: perk forVerifiedUser: owner.
	self assert: retry itemIdentifier equals: item itemIdentifier.
	service stop.
	service := nil.
	self startInventory.
	retry := service claimSpecializationGrenadeForPerk: perk forVerifiedUser: owner.
	self assert: retry itemIdentifier equals: item itemIdentifier.
	self
		assert: (service
				rowsForVerifiedUser: owner
				offset: 0
				limit: 32) size
		equals: 1
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSpecializationPassivesHonorCoverAimingAndStationaryConditions [
	| catalog encounter sharpshooter survivalist technician gunner firewall inactive |
	catalog := CIGameItemTypes buildCatalog.
	encounter := [ :name :selections | 
		CISpecializationEncounter
			forLoadout: (catalog specializationLoadoutNamed: name selected: selections)
			mode: #pve
			startedAt: 0 ].
	sharpshooter := encounter
			value: 'Sharpshooter'
			value: #('sharpshooter.myhomeismycastle').
	survivalist := encounter
			value: 'Survivalist'
			value: #('survivalist.crunchtime').
	technician := encounter value: 'Technician' value: #('technician.technomancy').
	gunner := encounter value: 'Gunner' value: #('gunner.emplacement').
	firewall := encounter value: 'Firewall' value: #('firewall.bullrush').
	inactive := encounter value: 'Gunner' value: #().
	self assert: (sharpshooter coverBonusArmorIsActiveWhileInCover: true).
	self deny: (sharpshooter coverBonusArmorIsActiveWhileInCover: false).
	self deny: (inactive coverBonusArmorIsActiveWhileInCover: true).
	self assert: (survivalist gadgetHasteBonusWhileInCover: true) equals: 0.10.
	self assert: (survivalist gadgetHasteBonusWhileInCover: false) equals: 0.
	self assert: (technician bonusArmorWhileAimingGadget: true) equals: 0.15.
	self assert: (technician bonusArmorWhileAimingGadget: false) equals: 0.
	self
		assert: (gunner emplacementWeaponHandlingAfterStationarySeconds: 0.99)
		equals: 0.
	self
		assert: (gunner emplacementWeaponHandlingAfterStationarySeconds: 1)
		equals: 0.10.
	self
		assert: (gunner emplacementWeaponHandlingAfterStationarySeconds: 0)
		equals: 0.
	self
		assert: (inactive emplacementWeaponHandlingAfterStationarySeconds: 1)
		equals: 0.
	self assert: (firewall bonusArmorDuringCoverToCoverMove: true) equals: 0.30.
	self assert: (firewall bonusArmorDuringCoverToCoverMove: false) equals: 0
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSpecializationPassivesHonorTargetKindKillAndArmorBreak [
	| catalog encounter technician demolitionist gunner inactive |
	catalog := CIGameItemTypes buildCatalog.
	encounter := [ :name :selections | 
		CISpecializationEncounter
			forLoadout: (catalog specializationLoadoutNamed: name selected: selections)
			mode: #pve
			startedAt: 0 ].
	technician := encounter value: 'Technician' value: #('technician.dismantling').
	demolitionist := encounter
			value: 'Demolitionist'
			value: #('demolitionist.crisisresponse').
	gunner := encounter value: 'Gunner' value: #('gunner.incessant').
	inactive := encounter value: 'Demolitionist' value: #().
	#(drone skillProxy robotics)
		do: [ :target | self assert: (technician dismantlingDamageBonusAgainst: target) equals: 0.12 ].
	self assert: (technician dismantlingDamageBonusAgainst: #human) equals: 0.
	self assert: gunner incessantArmorFractionOnEnemyKill equals: 0.10.
	self assert: inactive incessantArmorFractionOnEnemyKill equals: 0.
	self
		assert: (demolitionist crisisResponseRefillsMainWeaponMagazinesFromArmor: 1 to: 0).
	self
		deny: (demolitionist crisisResponseRefillsMainWeaponMagazinesFromArmor: 0 to: 0).
	self
		deny: (demolitionist crisisResponseRefillsMainWeaponMagazinesFromArmor: 5 to: 1).
	self
		deny: (inactive crisisResponseRefillsMainWeaponMagazinesFromArmor: 1 to: 0)
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSpecializationQualificationReplyShowsOnlyVerifiedOwnersRewardState [
	| owner other gadget request gateway binding previous response profile perks technician |
	self startInventory.
	owner := 'specialization-profile-owner'.
	other := 'another-profile-owner'.
	service
		selectSpecialization: 'Technician'
		perks: #('technician.artificer' 'technician.empgrenade' 'technician.amped')
		forVerifiedUser: owner.
	gadget := service
			claimSpecializationGadgetForPerk: 'technician.artificer'
			forVerifiedUser: owner.
	request := CCQuicRequest new
			operation: 109;
			body: #[];
			yourself.
	gateway := CIInventoryGatewayQualificationApplication new.
	binding := CIInventoryGatewayQualificationApplication classPool
			associationAt: #InventoryService.
	previous := binding value.
	[ binding value: service.
	response := (gateway
			execute: request
			asVerifiedUser: owner
			using: nil) response.
	self assert: response second equals: 0.
	profile := STONJSON fromString: response first utf8Decoded.
	self assert: (profile at: 'format') equals: 'inventory.specialization/1'.
	self assert: (profile at: 'name') equals: 'Technician'.
	perks := profile at: 'selectedPerks'.
	self assert: perks size equals: 3.
	technician := perks
			detect: [ :perk | (perk at: 'perkIdentifier') = 'technician.artificer' ].
	self
		assert: (technician at: 'ownedRewardItemIdentifier')
		equals: gadget itemIdentifier.
	self
		assert: (technician at: 'rewardDefinitionIdentifier')
		equals: gadget definitionIdentifier.
	self
		assert: ((technician at: 'description') includesSubstring: 'micro electro-booster').
	self assert: (technician at: 'evidence') equals: 'Specializations!G32:H32'.
	technician := perks
			detect: [ :perk | (perk at: 'perkIdentifier') = 'technician.empgrenade' ].
	self deny: (technician includesKey: 'ownedRewardItemIdentifier').
	response := (gateway
			execute: request
			asVerifiedUser: other
			using: nil) response.
	profile := STONJSON fromString: response first utf8Decoded.
	self assert: (profile at: 'name') isNil.
	self assertEmpty: (profile at: 'selectedPerks').
	request body: owner utf8Encoded.
	self
		assert: (gateway
				execute: request
				asVerifiedUser: other
				using: nil) response second
		equals: 403 ] ensure: [ binding value: previous ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSpecializationSidearmClaimsValidateRollAndSurviveRestart [
	| owner perk values item retry catalog talent encounter preservation repair |
	self startInventory.
	owner := 'specialization-sidearm-claim-owner'.
	perk := 'demolitionist.dicerosspecial'.
	values := {'weaponDamage' -> 0.10} asDictionary.
	self
		should: [ service
				claimSpecializationSidearmForPerk: perk
				values: values
				forVerifiedUser: owner ]
		raise: Error.
	service
		selectSpecialization: 'Demolitionist'
		perks: {perk}
		forVerifiedUser: owner.
	self
		should: [ service
				claimSpecializationSidearmForPerk: perk
				values: Dictionary new
				forVerifiedUser: owner ]
		raise: Error.
	self
		should: [ service
				claimSpecializationSidearmForPerk: perk
				values: {'weaponDamage' -> 0.16} asDictionary
				forVerifiedUser: owner ]
		raise: Error.
	item := service
			claimSpecializationSidearmForPerk: perk
			values: values
			forVerifiedUser: owner.
	self assert: item equippedSlotIdentifier isNil.
	service stop.
	service := nil.
	self startInventory.
	retry := service
			claimSpecializationSidearmForPerk: perk
			values: values
			forVerifiedUser: owner.
	self assert: retry itemIdentifier equals: item itemIdentifier.
	self assert: retry talentIdentifier equals: 'perfectOptimist.dicerosSpecial'.
	self
		assert: (service
				rowsForVerifiedUser: owner
				offset: 0
				limit: 32) size
		equals: 1.
	catalog := CIGameItemTypes buildCatalog.
	talent := catalog talentAt: retry talentIdentifier.
	encounter := CIWeaponTalentEncounter
			weapon: retry itemIdentifier
			talent: talent.
	self
		assert: (encounter weaponDamageBonusForMagazine: 10 remaining: 9)
		closeTo: 0.04.
	self assert: encounter evidence equals: 'Weapons Named + Exotics!E99'.
	preservation := CIWeaponTalentEncounter
			weapon: 'p320'
			talent: (catalog talentAt: 'perfectPreservation.p320XCompact').
	repair := preservation armorRepairOnKillFrom: 'p320' headshot: true.
	self assert: repair fraction closeTo: 0.24.
	self assert: repair durationSeconds equals: 5.
	self
		assert: ((catalog talentAt: 'perfectPreservation') parameters at: #armorRepairOnKill)
		equals: 0.15
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSpecializationSidearmsClaimWithTheirSourceSpecificFixedTalents [
	| catalog store owner cases values |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	owner := 'specialization-sidearm-types'.
	values := {'weaponDamage' -> 0.1} asDictionary.
	cases := #(#('Sharpshooter' 'sharpshooter.sharpshooters93r' 'perfectUnwavering.sharpshooter93r') #('Survivalist' 'survivalist.survivalistd50' 'perfectSadist.survivalistD50') #('Technician' 'technician.maxim9' 'perfectSpike.maxim9') #('Gunner' 'gunner.p320xcompact' 'perfectPreservation.p320XCompact') #('Demolitionist' 'demolitionist.dicerosspecial' 'perfectOptimist.dicerosSpecial') #('Firewall' 'firewall.firestartersawedoffshotgun' 'primerRounds.firestarter')).
	cases
		do: [ :row | 
			| item perk weapon |
			store
				specialization: (CISpecializationSelection specialization: row first perks: {row second})
				forOwner: owner.
			item := store
					claimSpecializationSidearmForPerk: row second
					values: values
					from: catalog
					forOwner: owner.
			perk := (catalog specializationNamed: row first) perkAt: row second.
			weapon := catalog typeAt: item definitionIdentifier.
			self assert: item definitionIdentifier equals: perk rewardIdentifier.
			self assert: item talentIdentifier equals: row third.
			self
				assert: (catalog talentPoolFor: item definitionIdentifier)
				equals: {row third}.
			self assert: (item permitsCapturedEquipmentSlot: 'LeftHandWeapon').
			self deny: (item permitsCapturedEquipmentSlot: 'RangedWeapon').
			self assert: weapon namedReference itemDefinitionIdentifier equals: weapon id.
			self
				assert: weapon statisticsReference itemDefinitionIdentifier
				equals: weapon id ].
	self assert: (store allRowsForOwner: owner) size equals: 6
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSpecializationWeaponModRewardsRetainExactWorkbookSocketInterfaces [
	| catalog rows |
	catalog := CIGameItemTypes buildCatalog.
	rows := #(#('attachment.workbook7' 'sharpshooter.digitalscope' #(longOpticsRail) shortOpticsRail) #('attachment.workbook43' 'survivalist.infantry556mag' #(magazine556) magazine762) #('attachment.workbook87' 'technician.linkedlaserpointer' #(longUnderbarrelRail) shortUnderbarrelRail) #('attachment.workbook27' 'gunner.largepouchlmgs' #(ammunitionBelt) integratedMagazine) #('attachment.workbook92' 'demolitionist.smalllaserpointer' #(longUnderbarrelRail shortUnderbarrelRail) sideMount) #('attachment.workbook86' 'firewall.tacticalshortgrip' #(longUnderbarrelRail) shortUnderbarrelRail)).
	rows
		do: [ :row | 
			| definition perk |
			definition := catalog modCatalogue definitionAt: row first.
			perk := catalog specializationPerkGrantingReward: row first.
			self assert: perk id equals: row second.
			row third
				do: [ :interface | 
					self
						assert: (definition
								fitsSocket: (CIItemSocket
										id: 'socket'
										interface: interface
										fixedMod: nil)
								on: 'test-weapon') ].
			self
				deny: (definition
						fitsSocket: (CIItemSocket
								id: 'socket'
								interface: row fourth
								fixedMod: nil)
						on: 'test-weapon') ].
	self
		assert: (catalog specializationPerkGrantingReward: 'attachment.workbook26') isNil
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSpecializationWeaponModUnlocksRequireSelectedPerkAndSurviveRespec [
	| owner modId unlock duplicate |
	self startInventory.
	owner := 'specialization-weapon-mod-owner'.
	modId := 'attachment.workbook7'.
	self
		should: [ service unlockWeaponMod: modId forVerifiedUser: owner ]
		raise: Error.
	self
		should: [ service
				selectSpecialization: 'Sharpshooter'
				perks: #('sharpshooter.digitalscope')
				forVerifiedUser: owner ]
		raise: Error.
	service
		selectSpecialization: 'Sharpshooter'
		perks: #('universal.thisismyrifle')
		forVerifiedUser: owner.
	self
		should: [ service unlockWeaponMod: modId forVerifiedUser: owner ]
		raise: Error.
	service
		selectSpecialization: 'Sharpshooter'
		perks: #('sharpshooter.digitalscope' 'universal.thisismyrifle')
		forVerifiedUser: owner.
	self
		should: [ service unlockWeaponMod: modId forVerifiedUser: 'another-owner' ]
		raise: Error.
	unlock := service unlockWeaponMod: modId forVerifiedUser: owner.
	self assert: unlock definitionIdentifier equals: modId.
	service
		selectSpecialization: 'Gunner'
		perks: #()
		forVerifiedUser: owner.
	service stop.
	service := nil.
	self startInventory.
	self
		assert: (service specializationLoadoutForVerifiedUser: owner) definition name
		equals: 'Gunner'.
	duplicate := service unlockWeaponMod: modId forVerifiedUser: owner.
	self assert: duplicate itemIdentifier equals: unlock itemIdentifier.
	self
		assert: ((service
				rowsForVerifiedUser: owner
				offset: 0
				limit: 32) count: [ :each | each definitionIdentifier = modId ])
		equals: 1
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSpecializationsPreserveWorkbookPerksAndValidateSelections [
	| catalog technician amped selected gear damage digital |
	catalog := CIGameItemTypes buildCatalog.
	self assert: catalog specializations size equals: 7.
	self
		assert: (catalog specializations sum: [ :specialization | specialization perks size ])
		equals: 100.
	technician := catalog specializationNamed: 'Technician'.
	amped := technician perkAt: 'technician.amped'.
	self assert: amped evidence equals: 'Specializations!G28:H28'.
	self assert: amped description equals: '+1 Skill Tier'.
	self
		should: [ catalog
				specializationLoadoutNamed: 'Technician'
				selected: #('technician.overclockedcpu' 'technician.enhanceddiagnostics') ]
		raise: Error.
	self
		should: [ catalog
				specializationLoadoutNamed: 'Technician'
				selected: #('sharpshooter.tactician') ]
		raise: Error.
	self
		should: [ catalog
				specializationLoadoutNamed: 'Technician'
				selected: #('technician.linkedlaserpointer') ]
		raise: Error.
	selected := catalog
			specializationLoadoutNamed: 'Technician'
			selected: #('technician.amped' 'technician.artificer' 'technician.linkedlaserpointer' 'universal.thisismyrifle' 'universal.emi').
	self
		assert: selected rewardIdentifiers asSet
		equals: #('attachment.workbook87' 'gadget.workbook.hive.artificer') asSet.
	gear := catalog typeAt: 'gadget.workbook.hive.artificer'.
	self assert: gear workbookVariantDefinition name equals: 'Artificer'.
	damage := (selected modifiersFor: #rifle)
			select: [ :each | each stat = #weaponDamage ].
	self assert: damage size equals: 1.
	self assert: damage first magnitude equals: 0.15.
	self
		assert: ((selected modifiersFor: #pistol) select: [ :each | each stat = #weaponDamage ])
				isEmpty.
	self
		assert: ((selected modifiersFor: #pistol) detect: [ :each | each stat = #skillTier ])
				unit
		equals: #skillTier.
	digital := (catalog specializationNamed: 'Sharpshooter')
			perkAt: 'sharpshooter.digitalscope'.
	self
		assert: (catalog modCatalogue definitionAt: digital rewardIdentifier) name
		equals: 'Digital Scope'
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSpikeHeadshotsAndPrimerRoundsUseWorkbookMagnitudesAndDurations [
	| catalog spike primer reduction |
	catalog := CIGameItemTypes buildCatalog.
	spike := CIWeaponTalentEncounter
			weapon: 'maxim'
			talent: (catalog talentAt: 'perfectSpike.maxim9').
	spike
		recordEnemyHitFrom: 'maxim'
		critical: true
		at: 0.
	spike
		recordEnemyHitFrom: 'other'
		critical: false
		headshot: true
		at: 1.
	self assert: ((spike damageBonusesAt: 1) at: #skillDamage) equals: 0.
	spike
		recordEnemyHitFrom: 'maxim'
		critical: false
		headshot: true
		at: 3.
	self assert: ((spike damageBonusesAt: 17.9) at: #skillDamage) equals: 0.25.
	self assert: ((spike damageBonusesAt: 18) at: #skillDamage) equals: 0.
	primer := CIWeaponTalentEncounter
			weapon: 'firestarter'
			talent: (catalog talentAt: 'primerRounds.firestarter').
	self assert: (primer burnResistanceReductionOnEnemyDamageFrom: 'other') isNil.
	reduction := primer burnResistanceReductionOnEnemyDamageFrom: 'firestarter'.
	self assert: reduction stat equals: #burnResistance.
	self assert: reduction fraction equals: 0.50.
	self assert: reduction durationSeconds equals: 5
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSportModeCombatEvents [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.pistol.named.Quickstep' 'weapon.pistol.named.Quickstep.talent')).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: (catalog typeAt: id) slotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			self
				assert: (encounter
						sportModeMovementBonusFrom: 'other'
						otherMovementBonusActive: false
						at: 0)
				equals: 0.
			self
				assert: (encounter
						sportModeMovementBonusFrom: id
						otherMovementBonusActive: false
						at: 1)
				equals: 0.20.
			self
				assert: (encounter
						sportModeMovementBonusFrom: id
						otherMovementBonusActive: true
						at: 2) isNil.
			self
				assert: (encounter
						sportModeMovementBonusFrom: id
						otherMovementBonusActive: nil
						at: 3) isNil.
			self
				assert: (encounter
						sportModeMovementBonusFrom: id
						otherMovementBonusActive: false
						at: 4)
				equals: 0.20 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testStandardWeaponClassGenerationUsesOnlyDocumentedCaps [
	| catalog generator ar lmg rifle mmr pistol exotic item create |
	catalog := CIGameItemTypes buildCatalog.
	generator := CIItemGenerator new.
	create := [ :id :key :value | 
		generator
			generate: 'weapon'
			type: id
			values: {'weaponDamage' -> 0.10.
					key -> value} asDictionary
			from: catalog
			using: [ 0 ] ].
	ar := catalog typeAt: 'weapon.launch.akM'.
	lmg := catalog typeAt: 'weapon.launch.mg5'.
	rifle := catalog typeAt: 'weapon.launch.classicM1a'.
	mmr := catalog typeAt: 'weapon.launch.model700'.
	pistol := catalog typeAt: 'weapon.launch.d50'.
	exotic := catalog typeAt: 'weapon.launch.capacitor'.
	self assert: (ar classGenerationRule maximumFor: #standardMaximum) equals: 0.21.
	self
		assert: (ar classGenerationRule maximumFor: #prototypeMaximum)
		equals: 0.315.
	self assert: ar classGenerationRule innateHeadshotDamage equals: 0.55.
	self
		assert: (lmg classGenerationRule maximumFor: #standardMaximum)
		equals: 0.12.
	self
		assert: (rifle classGenerationRule maximumFor: #standardMaximum)
		equals: 0.34.
	self
		assert: (rifle classGenerationRule maximumFor: #prototypeMaximum)
		equals: 0.51.
	self assert: rifle classGenerationRule innateHeadshotDamage equals: 0.80.
	self
		assert: (mmr classGenerationRule maximumFor: #standardMaximum)
		equals: 1.11.
	self assert: (mmr classGenerationRule maximumFor: #prototypeMaximum) isNil.
	self assert: mmr classGenerationRule innateHeadshotDamage equals: 0.
	self assert: pistol classGenerationRule statIdentifier isNil.
	self assert: exotic classGenerationRule statIdentifier equals: 'damageToArmor'.
	item := create
			value: ar id
			value: 'healthDamage'
			value: 0.21.
	self assert: item comparisonStats last statIdentifier equals: 'healthDamage'.
	self assert: item comparisonStats last value equals: 0.21.
	self
		should: [ create
				value: ar id
				value: 'healthDamage'
				value: 0.211 ]
		raise: Error.
	self
		should: [ create
				value: ar id
				value: 'criticalHitChance'
				value: 0.10 ]
		raise: Error.
	item := create
			value: rifle id
			value: 'criticalHitDamage'
			value: 0.34.
	self
		assert: item comparisonStats last statIdentifier
		equals: 'criticalHitDamage'.
	self assert: item comparisonStats last value equals: 0.34.
	self
		should: [ create
				value: rifle id
				value: 'criticalHitDamage'
				value: 0.341 ]
		raise: Error.
	self
		should: [ create
				value: exotic id
				value: 'healthDamage'
				value: 0.21 ]
		raise: Error
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testStandardWorkbookWeaponTalentCombatEvents [
	| catalog store encounter checks |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	self startInventory.
	CIWorkbookWeaponData standardCombatTalentRows
		do: [ :spec | 
			| talentId typeId pool roll item |
			talentId := spec first.
			typeId := #('weapon.assaultRifle.AUGA3CQC' 'weapon.lmg.StonerLAMG' 'weapon.rifle.ACRSS' 'weapon.marksmanRifle.ClassicM44Carbine' 'weapon.smg.ConvertedSMG9' 'weapon.shotgun.DoubleBarrelShotgun' 'weapon.pistol.M1911')
					detect: [ :candidate | (catalog talentPoolFor: candidate) includes: talentId ].
			pool := catalog talentPoolFor: typeId.
			roll := ((pool indexOf: talentId) - 0.5) / pool size.
			item := store
					grantItem: talentId
					type: typeId
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: talentId
					using: [ roll ].
			self assert: item talentIdentifier equals: talentId.
			item equippedSlotIdentifier: 'RangedWeapon'.
			service replaceReadRows: {item} forOwner: talentId ].
	self
		deny: ((catalog talentPoolFor: 'weapon.assaultRifle.AUGA3CQC') includes: 'frenzy').
	service stop.
	service := nil.
	self startInventory.
	encounter := [ :talentId | service weaponTalentEncounterFor: talentId forVerifiedUser: talentId ].
	checks := {'killer'
				-> [ :e | 
					e
						recordEnemyKillFrom: 'killer'
						critical: true
						at: 0.
					self
						assert: ((e damageBonusesAt: 9.99) at: #criticalHitDamage)
						closeTo: 0.70.
					self assert: ((e damageBonusesAt: 10) at: #criticalHitDamage) equals: 0 ].
			'strained'
				-> [ :e | 
					e recordWeaponStartedShootingFrom: 'strained' at: 0.
					self assert: ((e damageBonusesAt: 4) at: #criticalHitDamage) closeTo: 0.50.
					e recordWeaponStoppedShootingFrom: 'strained' at: 5.
					self assert: ((e damageBonusesAt: 5) at: #criticalHitDamage) equals: 0 ].
			'sadist'
				-> [ :e | self assert: (e weaponDamageBonusAgainstBleeding: true) closeTo: 0.30 ].
			'spike'
				-> [ :e | 
					e
						recordEnemyHitFrom: 'spike'
						critical: false
						headshot: true
						at: 0.
					self assert: ((e damageBonusesAt: 14.99) at: #skillDamage) closeTo: 0.20.
					self assert: ((e damageBonusesAt: 15) at: #skillDamage) equals: 0 ].
			'flatline'
				-> [ :e | 
					self
						assert: (e
								weaponDamageMultiplierOnHitFrom: 'flatline'
								targetPulsed: true
								at: 0)
						closeTo: 1.15 ].
			'sledgehammer'
				-> [ :e | 
					| mark |
					mark := e
							recordGrenadeDamage: 10
							toEnemy: 'enemy'
							from: 'sledgehammer'
							at: 0.
					self assert: (mark at: #damageToArmorTakenMultiplier) closeTo: 1.15.
					self assert: (mark at: #movementSpeedMultiplier) closeTo: 0.80.
					self assert: (mark at: #durationSeconds) equals: 10 ].
			'thunderStrike'
				-> [ :e | 
					self
						assert: (e
								weaponDamageMultiplierOnHitFrom: 'thunderStrike'
								targetShocked: true
								at: 0)
						closeTo: 1.30 ].
			'pressurePoint'
				-> [ :e | 
					self
						assert: (e
								weaponDamageMultiplierOnHitFrom: 'pressurePoint'
								targetStatusAffected: true
								at: 0)
						closeTo: 1.15.
					self
						assert: (e
								weaponDamageMultiplierOnHitFrom: 'pressurePoint'
								targetStatusAffected: false
								at: 1)
						equals: 1 ].
			'precisionStrike'
				-> [ :e | 
					4
						timesRepeat: [ e
								recordEnemyKillFrom: 'precisionStrike'
								distanceMetres: 21
								at: 0 ].
					self
						assert: (e
								recordEnemyHitFrom: 'precisionStrike'
								distanceMetres: 20
								at: 1)
						equals: 3.
					self
						assert: (e precisionStrikeDamageMultiplierAgainstEnemyAtMetres: 20 at: 2)
						closeTo: 1.20.
					self
						assert: (e precisionStrikeDamageMultiplierAgainstEnemyAtMetres: 20 at: 6)
						equals: 1 ].
			'backAndForth'
				-> [ :e | 
					| buffs |
					buffs := e
							recordWeaponSwapFrom: 'other'
							to: 'backAndForth'
							at: 0.
					self assert: (buffs at: #rateOfFire) closeTo: 0.10.
					self assert: (buffs at: #weaponDamage) closeTo: 0.09.
					buffs := e
							recordWeaponSwapFrom: 'backAndForth'
							to: 'other'
							at: 1.
					self assert: (buffs at: #rateOfFire) closeTo: 0.05.
					self assert: (buffs at: #weaponDamage) closeTo: 0.045.
					self assert: ((e damageBonusesAt: 11) at: #weaponDamage) equals: 0 ].
			'measured'
				-> [ :e | 
					self
						assert: (e
								recordWeaponShotFrom: 'measured'
								magazineCapacity: 30
								roundsBeforeShot: 16
								at: 0)
						equals: {#rateOfFire -> 0.25.
								#weaponDamage -> -0.25} asDictionary.
					self
						assert: (e
								recordWeaponShotFrom: 'measured'
								magazineCapacity: 30
								roundsBeforeShot: 15
								at: 1)
						equals: {#rateOfFire -> -0.18.
								#totalWeaponDamage -> 0.30} asDictionary ].
			'stabilize'
				-> [ :e | 
					61 timesRepeat: [ e recordWeaponShotFrom: 'stabilize' at: 0 ].
					e recordWeaponStoppedShootingFrom: 'stabilize' at: 1.
					self assert: ((e stabilizeBonusesAt: 4.99) at: #accuracy) closeTo: 0.60.
					self assert: ((e stabilizeBonusesAt: 5) at: #stability) equals: 0 ].
			'frenzy'
				-> [ :e | 
					e
						recordReloadFrom: 'frenzy'
						magazineCapacity: 28
						roundsBeforeReload: 0
						at: 0.
					self assert: ((e damageBonusesAt: 8.99) at: #rateOfFire) closeTo: 0.06.
					self assert: ((e damageBonusesAt: 9) at: #weaponDamage) equals: 0 ]}.
	checks do: [ :check | check value value: (encounter value: check key) ].
	{'sadist' -> #bleed.
		'flatline' -> #pulse.
		'thunderStrike' -> #shock}
		do: [ :spec | 
			| e |
			e := encounter value: spec key.
			3 timesRepeat: [ e recordEnemyKillFrom: spec key at: 0 ].
			self assert: (e consumeStatusOnEnemyHitFrom: spec key at: 1) isNil.
			e recordEnemyKillFrom: spec key at: 2.
			self
				assert: (e consumeStatusOnEnemyHitFrom: spec key at: 3)
				equals: spec value.
			self assert: (e consumeStatusOnEnemyHitFrom: spec key at: 4) isNil ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSteadyHandedCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.lmg.StonerLAMG' 'steadyHanded' 100) #('weapon.lmg.named.TabulaRasa' 'weapon.lmg.named.TabulaRasa.talent' 75)).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: 'RangedWeapon'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id hit check |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			hit := [ :seconds | 
				encounter
					recordEnemyHitFrom: id
					critical: false
					at: seconds ].
			check := [ :expected | 
				| bonuses |
				bonuses := encounter steadyHandedBonuses.
				self assert: (bonuses at: #accuracy) closeTo: expected.
				self assert: (bonuses at: #stability) closeTo: expected ].
			encounter
				recordEnemyHitFrom: 'other'
				critical: true
				at: 0.
			check value: 0.
			self assert: (hit value: 1) isNil.
			check value: 0.01.
			spec third - 2 timesRepeat: [ self assert: (hit value: 2) isNil ].
			check value: (spec third - 1) * 0.01.
			self assert: ((hit value: 3) at: #refillMagazine).
			check value: 0.
			self assert: (hit value: 4) isNil.
			check value: 0.01 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testStreamlineGadgetAvailabilityEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.assaultRifle.AUGA3CQC' 'streamline' 0.42 0.32) #('weapon.assaultRifle.named.Lud' 'weapon.assaultRifle.named.Lud.talent' 0.47 0.37) #('weapon.smg.named.Purist' 'weapon.smg.named.Purist.talent' 0.47 0.37)).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: 'RangedWeapon'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter check |
			encounter := service
					weaponTalentEncounterFor: spec first
					forVerifiedUser: spec first.
			self assert: (encounter streamlineWeaponDamageBonusAt: 0 mode: #pve) isNil.
			check := [ :deployed :coolingDown :seconds | 
				| blocked |
				encounter
					recordGadgetAvailabilityWithAnyDeployed: deployed
					anyCoolingDown: coolingDown
					at: seconds.
				blocked := deployed or: [ coolingDown ].
				self
					assert: (encounter streamlineWeaponDamageBonusAt: seconds mode: #pve)
					closeTo: (blocked ifTrue: [ 0 ] ifFalse: [ spec third ]).
				self
					assert: (encounter streamlineWeaponDamageBonusAt: seconds mode: #pvp)
					closeTo: (blocked ifTrue: [ 0 ] ifFalse: [ spec fourth ]) ].
			check
				value: false
				value: false
				value: 1.
			check
				value: true
				value: false
				value: 2.
			check
				value: true
				value: true
				value: 3.
			check
				value: false
				value: true
				value: 4.
			check
				value: false
				value: false
				value: 5 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testStrikerShieldResolvesActiveRegenerationFromWorkbookTiers [
	| catalog striker track stats |
	catalog := CIGameItemTypes buildCatalog.
	striker := (catalog gadgetFamilyNamed: 'Shield') variantNamed: 'Striker'.
	track := striker trackNamed: 'Active / Regeneration'.
	self assert: track evidence equals: 'Skill List!C283:M283'.
	self assert: (track magnitudeAtTier: 0) equals: 39817.
	#(43798.7 47780.4 51762.1 55743.8 59725.5 63707.2)
		withIndexDo: [ :expected :tier | 
			stats := striker knownStatsAtTier: tier.
			self assert: (stats at: track label) closeTo: expected ].
	stats := striker knownStatsAtTier: #overcharge.
	self assert: (stats at: track label) closeTo: 63707.2.
	self assert: (striker expertiseRule contributionAtGrade: 20) closeTo: 0.20.
	self assert: striker expertiseRule operation isNil
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testStrikerShieldUsesWorkbookBuffRangeForAllies [
	| catalog striker profile bonus tierZero tierOne overcharge track |
	catalog := CIGameItemTypes buildCatalog.
	striker := (catalog gadgetFamilyNamed: 'Shield') variantNamed: 'Striker'.
	profile := striker behaviorProfile.
	bonus := [ :count :owner :behind :distance :stats | 
		profile
			damageBonusForEnemiesInFront: count
			recipientIsOwner: owner
			allyBehind: behind
			allyDistanceInMetres: distance
			stats: stats ].
	tierZero := striker knownStatsAtTier: 0.
	tierOne := striker knownStatsAtTier: 1.
	overcharge := striker knownStatsAtTier: #overcharge.
	self assert: (tierZero at: 'Buff Range') equals: 10.
	self assert: (tierOne at: 'Buff Range') equals: 10.
	self assert: (overcharge at: 'Buff Range') equals: 10.
	self
		assert: (bonus
				valueWithArguments: {3.
						false.
						true.
						10.
						tierZero})
		closeTo: 0.15.
	self
		assert: (bonus
				valueWithArguments: {3.
						false.
						true.
						10.01.
						tierZero})
		equals: 0.
	self
		assert: (bonus
				valueWithArguments: {3.
						false.
						false.
						1.
						tierZero})
		equals: 0.
	self
		assert: (bonus
				valueWithArguments: {3.
						true.
						false.
						nil.
						tierZero})
		closeTo: 0.15.
	self
		assert: (bonus
				valueWithArguments: {3.
						false.
						true.
						nil.
						tierZero}) isNil.
	self
		assert: (bonus
				valueWithArguments: {3.
						false.
						true.
						5.
						tierOne}) isNil.
	self
		assert: (bonus
				valueWithArguments: {3.
						false.
						true.
						5.
						overcharge}) isNil.
	self
		assert: (bonus
				valueWithArguments: {3.
						false.
						true.
						11.
						overcharge})
		equals: 0.
	track := striker trackNamed: 'Damage bonus / (per enemy)'.
	self assert: (track rawValueAtTier: #overcharge) equals: '+2.5 Buff strength'
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSurvivalistPerksAndSignatureDamageAfterReload [
	| owner catalog store sticky mender weapon pool crossbow perks encounter covered exposed |
	owner := 'workbook-survivalist-reload'.
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	sticky := store
			grantItem: 'sticky'
			type: 'gadget.workbook.stickybomb.burn'
			values: Dictionary new
			from: catalog
			forOwner: owner.
	sticky equippedSlotIdentifier: 'GadgetLeft'.
	mender := store
			grantItem: 'mender'
			type: 'gadget.workbook.seeker.mender'
			values: Dictionary new
			from: catalog
			forOwner: owner.
	mender equippedSlotIdentifier: 'GadgetRight'.
	pool := catalog talentPoolFor: 'weapon.assaultRifle.ACR'.
	weapon := store
			grantItem: 'weapon'
			type: 'weapon.assaultRifle.ACR'
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			forOwner: owner
			using: [ ((pool indexOf: 'futurePerfect') - 0.5) / pool size ].
	weapon equippedSlotIdentifier: 'RangedWeapon'.
	self startInventory.
	service
		replaceReadRows: {sticky.
				mender.
				weapon}
		forOwner: owner.
	perks := #('survivalist.mender' 'survivalist.magneticdisc' 'survivalist.larreatridentatainfusion' 'survivalist.crossbow' 'survivalist.crunchtime' 'universal.signatureweapondamage').
	service
		selectSpecialization: 'Survivalist'
		perks: perks
		forVerifiedUser: owner.
	crossbow := service
			claimSpecializationSignatureWeaponForPerk: 'survivalist.crossbow'
			forVerifiedUser: owner.
	service stop.
	service := nil.
	self startInventory.
	self
		assert: (service
				signatureWeaponDamageMultiplierFor: crossbow itemIdentifier
				forVerifiedUser: owner)
		closeTo: 1.40.
	self
		assert: (service signatureWeaponDamageMultiplierFor: 'weapon' forVerifiedUser: owner)
		equals: 1.
	self
		should: [ service
				signatureWeaponDamageMultiplierFor: crossbow itemIdentifier
				forVerifiedUser: 'other' ]
		raise: Error.
	encounter := service
			gadgetEncounterFor: 'sticky'
			weapon: 'weapon'
			forVerifiedUser: owner.
	self assert: ((encounter statsAt: 0 inCover: false) at: 'Cooldown') equals: 60.
	self
		assert: ((encounter statsAt: 0 inCover: true) at: 'Cooldown')
		closeTo: 60 / 1.10.
	self assert: (encounter recordWeaponKillFrom: 'weapon' at: 1).
	covered := encounter statsAt: 1 inCover: true.
	exposed := encounter statsAt: 1 inCover: false.
	self assert: (covered at: 'Cooldown') equals: 48.
	self assert: (exposed at: 'Cooldown') closeTo: 60 / 1.15.
	self
		assert: (covered at: 'Burn duration')
		equals: (exposed at: 'Burn duration').
	encounter := service
			gadgetEncounterFor: 'mender'
			weapon: 'weapon'
			forVerifiedUser: owner.
	self assert: ((encounter statsAt: 0) at: 'Healing') closeTo: 17918 * 1.15.
	service
		selectSpecialization: 'Survivalist'
		perks: #('survivalist.crossbow')
		forVerifiedUser: owner.
	self
		assert: (service
				signatureWeaponDamageMultiplierFor: crossbow itemIdentifier
				forVerifiedUser: owner)
		equals: 1.
	encounter := service
			gadgetEncounterFor: 'sticky'
			weapon: 'weapon'
			forVerifiedUser: owner.
	self assert: ((encounter statsAt: 0 inCover: true) at: 'Cooldown') equals: 60.
	service
		selectSpecialization: 'Gunner'
		perks: #('gunner.minigun' 'universal.signatureweapondamage')
		forVerifiedUser: owner.
	self
		assert: (service
				signatureWeaponDamageMultiplierFor: crossbow itemIdentifier
				forVerifiedUser: owner)
		equals: 1
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSwapChainGeneratesWithPerfectUnwaveringAndSharesLockout [
	| catalog weapon item swapChain standard state |
	catalog := CIGameItemTypes buildCatalog.
	weapon := catalog typeAt: 'weapon.workbook.swapChain'.
	self assert: weapon statisticsReference weaponClass equals: #smg.
	item := CIItemGenerator new
			generate: 'swapChain'
			type: weapon id
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			using: [ 0 ].
	self assert: item talentIdentifier equals: 'perfectUnwavering.swapChain'.
	swapChain := CIWeaponTalentEncounter
			weapon: item itemIdentifier
			talent: (catalog talentAt: item talentIdentifier).
	standard := CIWeaponTalentEncounter
			weapon: 'standard'
			talent: (catalog talentAt: 'unwavering').
	state := CIUnwaveringSwapState new.
	swapChain useUnwaveringSwapState: state.
	standard useUnwaveringSwapState: state.
	standard
		recordWeaponSwapFrom: 'other'
		to: 'standard'
		at: 0.
	self assert: (standard weaponHandlingBonusAt: 0) equals: 3.
	self assert: (standard weaponHandlingBonusAt: 5) equals: 0.
	standard
		recordWeaponSwapFrom: 'standard'
		to: 'other'
		at: 5.
	swapChain
		recordWeaponSwapFrom: 'other'
		to: 'swapChain'
		at: 10.
	self assert: (swapChain weaponHandlingBonusAt: 10) equals: 4.
	swapChain recordEnemyKillFrom: 'swapChain' at: 14.
	self assert: (swapChain weaponHandlingBonusAt: 18) equals: 4.
	swapChain
		recordWeaponSwapFrom: 'swapChain'
		to: 'standard'
		at: 18.
	self assert: (standard weaponHandlingBonusAt: 18) equals: 0
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testSwiftCoverToCoverCombatEvents [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.lmg.named.TheStinger' 'weapon.lmg.named.TheStinger.talent')).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: 'RangedWeapon'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id bonus |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			bonus := [ :seconds | (encounter damageBonusesAt: seconds) at: #weaponDamage ].
			encounter
				recordReloadFrom: id
				magazineCapacity: 50
				roundsBeforeReload: 0
				at: 0.
			encounter recordCoverToCoverMoveWithWeapon: 'other' at: 1.
			self assert: (bonus value: 1) equals: 0.
			encounter recordCoverToCoverMoveWithWeapon: id at: 2.
			self assert: (bonus value: 2) closeTo: 0.20.
			self assert: (bonus value: 21.99) closeTo: 0.20.
			self assert: (bonus value: 22) equals: 0.
			encounter recordCoverToCoverMoveWithWeapon: id at: 23.
			self assert: (bonus value: 23) closeTo: 0.20 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testTacticalAndTippingScalesThresholdsAndUpgrades [
	| catalog runner loadout activate tactical tippingScales variant |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	tactical := CIWorkbookFamilyData brandIdentifierFor: '5.11 Tactical'.
	tippingScales := 'tippingScales'.
	loadout := [ :family :slots | 
		slots
			collect: [ :slot | 
				| type row |
				type := catalog activeDefinitions
						detect: [ :definition | 
							(definition isKindOf: CIWorkbookFamilyGearType)
								and: [ definition gearFamilyIdentifier = family
										and: [ definition gearSlotIdentifier = slot ] ] ].
				row := CIInventoryReadStore new
						grantItem: type id
						type: type id
						values: (runner
								generationValuesFor: type generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'families'
						using: [ 0 ].
				row equippedSlotIdentifier: slot.
				row ] ].
	activate := [ :family :slots :mode | 
		(CILoadoutFamilyEvaluator new
			evaluateRows: (loadout value: family value: slots)
			catalogue: catalog
			mode: mode) detect: [ :activation | activation family id = family ] ].
	#(pve pvp)
		do: [ :mode | 
			(0 to: 3)
				do: [ :count | 
					| activation expected |
					activation := activate
							value: tactical
							value: (#('Mask' 'Gloves' 'KneePads') first: count)
							value: mode.
					expected := mode = #pve
							ifTrue: [ #(0.12 1 0.30) ]
							ifFalse: [ #(0.10 1 0.40) ].
					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: (expected first: count) ] ].
	variant := catalog
			typeAt: (catalog namedGearReferenceAt: 'Deathgrips') itemDefinitionIdentifier.
	self assert: variant gearFamily identicalTo: (catalog gearFamilyAt: tactical).
	(1 to: 3)
		do: [ :count | 
			| activation |
			activation := activate
					value: tippingScales
					value: (#('Mask' 'Chest' 'Backpack') first: count)
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: (2 to: count) asArray.
			self assertEmpty: (activation throttleControlBonusesAtStacks: 10) ].
	#(#('Mask' 'Gloves' 'KneePads' 'Chest') #('Mask' 'Gloves' 'KneePads' 'Backpack') #('Mask' 'Gloves' 'Chest' 'Backpack'))
		withIndexDo: [ :slots :index | 
			| activation limit bonuses |
			activation := activate
					value: tippingScales
					value: slots
					value: #pve.
			limit := #(75 50 75) at: index.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: #(2 3 4).
			self
				assert: (activation modifiers collect: #magnitude) asArray
				equals: #(0.30 0.30).
			self
				assert: (activation
						throttleControlStacksFrom: 40
						gainedWhileShooting: 60
						idleTicks: 0
						enemySuppressed: false)
				equals: limit.
			self
				assert: (activation
						throttleControlStacksFrom: limit
						gainedWhileShooting: 0
						idleTicks: 2
						enemySuppressed: false)
				equals: limit - 12.
			self
				assert: (activation
						throttleControlStacksFrom: 2
						gainedWhileShooting: 0
						idleTicks: 1
						enemySuppressed: false)
				equals: 0.
			self
				assert: (activation
						throttleControlStacksFrom: limit
						gainedWhileShooting: 0
						idleTicks: 2
						enemySuppressed: true)
				equals: limit.
			bonuses := activation throttleControlBonusesAtStacks: 10.
			self assert: (bonuses at: #weaponHandling) equals: 0.05.
			self
				assert: ((bonuses at: #criticalHitDamage) - (#(0.50 0.80 0.80) at: index)) abs < 0.00001 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testTacticalLinksUseSelectedPerksAndTargetConditions [
	| catalog encounter sharpshooter survivalist demolitionist firewall inactive |
	catalog := CIGameItemTypes buildCatalog.
	encounter := [ :name :selected | 
		CISpecializationEncounter
			forLoadout: (catalog specializationLoadoutNamed: name selected: selected)
			mode: #pve
			startedAt: 0 ].
	sharpshooter := encounter
			value: 'Sharpshooter'
			value: #('sharpshooter.sharpshootertacticallink').
	survivalist := encounter
			value: 'Survivalist'
			value: #('survivalist.survivalisttacticallink').
	demolitionist := encounter
			value: 'Demolitionist'
			value: #('demolitionist.demolitionisttacticallink').
	firewall := encounter
			value: 'Firewall'
			value: #('firewall.firewalltacticallink').
	inactive := encounter value: 'Firewall' value: #().
	self
		assert: (sharpshooter
				headshotDamageBonusForGroupMember: true
				attackerDistance: 9
				ownerDistance: 10)
		equals: 0.10.
	self
		assert: (sharpshooter
				headshotDamageBonusForGroupMember: true
				attackerDistance: 10
				ownerDistance: 10)
		equals: 0.
	self
		assert: (sharpshooter
				headshotDamageBonusForGroupMember: false
				attackerDistance: 9
				ownerDistance: 10)
		equals: 0.
	self
		assert: (survivalist damageBonusForGroupMember: true targetHasStatusEffect: true)
		equals: 0.10.
	self
		assert: (survivalist damageBonusForGroupMember: true targetHasStatusEffect: false)
		equals: 0.
	self
		assert: (survivalist damageBonusForGroupMember: false targetHasStatusEffect: true)
		equals: 0.
	self
		assert: (demolitionist damageBonusForGroupMember: true targetOutOfCover: true)
		equals: 0.05.
	self
		assert: (demolitionist damageBonusForGroupMember: true targetOutOfCover: false)
		equals: 0.
	self
		assert: (demolitionist damageBonusForGroupMember: false targetOutOfCover: true)
		equals: 0.
	self
		assert: (firewall damageBonusForAlly: true targetDistanceFromOwner: 10)
		equals: 0.10.
	self
		assert: (firewall damageBonusForAlly: true targetDistanceFromOwner: 10.01)
		equals: 0.
	self
		assert: (firewall damageBonusForAlly: false targetDistanceFromOwner: 10)
		equals: 0.
	self
		assert: (inactive damageBonusForAlly: true targetDistanceFromOwner: 10)
		equals: 0.
	self
		should: [ firewall damageBonusForAlly: true targetDistanceFromOwner: -1 ]
		raise: Error
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testTagTeamConsumesLatestMarkOnlyToReduceActiveCooldowns [
	| catalog store runner standard reference pool item |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'tagTeam' ].
	reference := catalog talentReferenceAt: 'Gear Talents!D22'.
	self assert: reference talentIdentifier equals: 'tagTeam'.
	self assert: reference perfectTalentIdentifier isNil.
	pool := catalog talentPoolFor: standard id.
	item := store
			grantItem: 'tag-team-chest'
			type: standard id
			values: (runner
					generationValuesFor: standard generationLayout
					layoutBoundary: #maximum)
			from: catalog
			forOwner: 'tag-team-owner'
			using: [ ((pool indexOf: 'tagTeam') - 0.5) / pool size ].
	self assert: item talentIdentifier equals: 'tagTeam'.
	item equippedSlotIdentifier: 'Chest'.
	self startInventory.
	service replaceReadRows: {item} forOwner: 'tag-team-owner'.
	service stop.
	service := nil.
	self startInventory.
	#(pve pvp)
		do: [ :mode | 
			| encounter remaining result |
			encounter := service
					gearTalentEncounterFor: 'tag-team-chest'
					forVerifiedUser: 'tag-team-owner'
					mode: mode.
			self
				assert: encounter evidence
				equals: (mode = #pve ifTrue: [ 'Gear Talents!D22:F22' ] ifFalse: [ 'Gear Talents!K22' ]).
			encounter recordGadgetDamageToEnemy: 'first' at: 0.
			encounter recordGadgetDamageToEnemy: 'last' at: 1.
			self assert: encounter markedEnemyIdentifier equals: 'last'.
			self
				assertEmpty: (encounter
						recordWeaponDamageToEnemy: 'last'
						at: 1
						remainingGadgetCooldowns: Dictionary new).
			self assert: encounter markedEnemyIdentifier equals: 'last'.
			remaining := {#hive -> 9.
					#pulse -> 2.
					#shield -> 0} asDictionary.
			self
				assert: (encounter
						recordWeaponDamageToEnemy: 'first'
						at: 2
						remainingGadgetCooldowns: remaining)
				equals: remaining.
			result := encounter
					recordWeaponDamageToEnemy: 'last'
					at: 2
					remainingGadgetCooldowns: remaining.
			self
				assert: result
				equals: {#hive -> 3.
						#pulse -> 0.
						#shield -> 0} asDictionary.
			self assert: (remaining at: #hive) equals: 9.
			self assert: encounter markedEnemyIdentifier isNil.
			encounter recordGadgetDamageToEnemy: 'first' at: 5.99.
			self assert: encounter markedEnemyIdentifier isNil.
			encounter recordGadgetDamageToEnemy: 'first' at: 6.
			self assert: encounter markedEnemyIdentifier equals: 'first' ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testTamperProofArmsAndCoolsDownPerDeployment [
	| catalog store runner standard specs reference pulse remote hive turret decoy scanner |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'tamperProof' ].
	specs := {{standard id.
				'tamperProof'.
				'Chest'}.
			#('gear.backpack.named.Proxy' 'perfectlyTamperProof' 'Backpack')}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: spec third.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	reference := catalog talentReferenceAt: 'Gear Talents!D24'.
	pulse := catalog gadgetFamilyNamed: 'Pulse'.
	remote := pulse variantNamed: 'Remote'.
	scanner := pulse variantNamed: 'Scanner'.
	hive := (catalog gadgetFamilyNamed: 'Hive') variants first.
	turret := (catalog gadgetFamilyNamed: 'Turret') variantNamed: 'Assault'.
	decoy := (catalog gadgetFamilyNamed: 'Decoy') variants first.
	{{reference talentIdentifier.
			#pve.
			3.
			10.
			false}.
		{reference perfectTalentIdentifier.
			#pve.
			3.
			8.
			true}.
		{reference talentIdentifier.
			#pvp.
			4.
			15.
			false}.
		{reference perfectTalentIdentifier.
			#pvp.
			4.
			10.
			true}}
		do: [ :row | 
			| encounter radius readyAt shockOn |
			encounter := service
					gearTalentEncounterFor: row first
					forVerifiedUser: row first
					mode: row second.
			radius := row third.
			readyAt := 2 + row fourth.
			shockOn := [ :deployment :seconds :distance | 
				encounter
					statusOnEnemyEnteringRangeOfGadget: deployment
					at: seconds
					distanceMetres: distance ].
			encounter
				recordGadgetDeployment: #hive
				variant: hive
				at: 0.
			encounter
				recordGadgetDeployment: #turret
				variant: turret
				at: 0.
			encounter
				recordGadgetDeployment: #remote
				variant: remote
				at: 0.
			encounter
				recordGadgetDeployment: #scanner
				variant: scanner
				at: 0.
			encounter
				recordGadgetDeployment: #decoy
				variant: decoy
				at: 0.
			self
				assert: (shockOn
						value: #hive
						value: 1.99
						value: radius) isNil.
			self
				assert: (shockOn
						value: #hive
						value: 2
						value: radius + 0.01) isNil.
			self
				assert: (shockOn
						value: #hive
						value: 2
						value: radius)
				equals: #shock.
			self
				assert: (shockOn
						value: #turret
						value: 2
						value: radius)
				equals: #shock.
			self
				assert: (shockOn
						value: #remote
						value: 2
						value: radius)
				equals: #shock.
			self
				assert: (shockOn
						value: #scanner
						value: 2
						value: radius) isNil.
			self
				assert: (shockOn
						value: #decoy
						value: 2
						value: radius)
				equals: (row fifth ifTrue: [ #shock ]).
			self
				assert: (shockOn
						value: #hive
						value: readyAt - 0.01
						value: radius) isNil.
			self
				assert: (shockOn
						value: #hive
						value: readyAt
						value: radius)
				equals: #shock.
			encounter recordGadgetDeploymentEnded: #hive at: readyAt.
			self
				assert: (shockOn
						value: #hive
						value: readyAt + 20
						value: radius) isNil ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testTardigradeArmorSystemGeneratesAndReloads [
	| catalog type layout talent path store item |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'gear.chest.exotic.TardigradeArmorSystem'.
	layout := type generationLayout.
	talent := (type magritteDescription children
			detect: [ :description | description label = 'Fixed talent' ]) read: type.
	self assert: talent identicalTo: (catalog talentAt: 'ablativeNanoPlating').
	self assert: (talent parameters at: #cooldownPerAllySeconds) equals: 45.
	self
		assert: (talent parameters at: #bonusArmorFractionOfWearerArmor)
		equals: 0.80.
	self assert: (layout slots collect: #role) equals: #(core minor minor).
	self assert: (layout slots collect: #minimum) equals: #(16594 1689 0.01).
	self assert: (layout slots collect: #maximum) equals: #(170000 4925 0.10).
	self assert: (layout modSockets collect: #id) equals: #('gearMod1').
	path := (directory / 'tardigradeArmorSystem.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	store
		grantItem: 'tardigradeArmorSystem'
		type: type id
		values: {'core' -> 50000.
				'minor1' -> 1689.
				'minor2' -> 0.10} asDictionary
		from: catalog
		forOwner: 'tardigradeArmorSystem-owner'.
	item := ((CIInventorySnapshotStore at: path)
			allRowsForOwner: 'tardigradeArmorSystem-owner') first.
	self assert: item talentIdentifier equals: talent id.
	self assert: (item rolledAttributes collect: #value) equals: #(1689 0.10).
	self assert: item modSlots size equals: 1
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testTechSupportAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'techSupport' ].
	specs := {{standard id.
				'techSupport'.
				#(25 0.25).
				#(8 0.12)}.
			#('gear.backpack.named.PercussiveMaintenance' 'perfectTechSupport' #(27 0.25) #(12 0.16))}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Backpack'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			#(pve pvp)
				do: [ :mode | 
					| encounter profile duration bonus |
					encounter := service
							gearTalentEncounterFor: spec second
							forVerifiedUser: spec second
							mode: mode.
					profile := mode = #pve ifTrue: [ spec third ] ifFalse: [ spec fourth ].
					duration := profile first.
					bonus := profile second.
					self assert: (encounter totalSkillDamageBonusAt: 0) equals: 0.
					encounter recordEnemyShotCritical: true at: 0.
					self assert: (encounter totalSkillDamageBonusAt: 0) equals: 0.
					encounter recordGadgetKillAt: 1.
					self assert: (encounter totalSkillDamageBonusAt: 1) closeTo: bonus.
					self
						assert: (encounter totalSkillDamageBonusAt: duration + 0.99)
						closeTo: bonus.
					self assert: (encounter totalSkillDamageBonusAt: duration + 1) equals: 0.
					encounter recordGadgetKillAt: duration + 1.
					encounter recordGadgetKillAt: duration + 2.
					self
						assert: (encounter totalSkillDamageBonusAt: duration * 2 + 1)
						closeTo: bonus.
					self
						assert: (encounter totalSkillDamageBonusAt: duration * 2 + 2)
						equals: 0 ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testTechSupportUsesWorkbookDamageDurationsAndFixedNamedTalent [
	| catalog reference named values item |
	catalog := CIGameItemTypes buildCatalog.
	reference := catalog talentReferenceAt: 'Gear Talents!D27'.
	{{reference talentIdentifier.
			25}.
		{reference perfectTalentIdentifier.
			27}}
		do: [ :row | 
			| talent encounter |
			talent := catalog talentAt: row first.
			encounter := CIGearTalentEncounter talent: talent.
			self assert: (encounter totalSkillDamageBonusAt: 0) equals: 0.
			encounter recordGadgetKillAt: 1.
			self assert: (encounter totalSkillDamageBonusAt: row second) equals: 0.25.
			self assert: (encounter totalSkillDamageBonusAt: row second + 1) equals: 0.
			encounter recordGadgetKillAt: 40.
			encounter recordGadgetKillAt: 41.
			self
				assert: (encounter totalSkillDamageBonusAt: 40 + row second)
				equals: 0.25.
			self assert: (encounter totalSkillDamageBonusAt: 41 + row second) equals: 0.
			self
				assert: ((talent modeProfileFor: #pvp) sources
						includesKey: 'Ubisoft TUY8S3.1 PvP breakdown p. 4') ].
	named := catalog namedGearReferenceAt: 'Percussive Maintenance'.
	values := {'minor1'
				-> (CIGearAttributeRoll attribute: 'gear.minor.criticalHitChance' value: 0.05).
			'minor2'
				-> (CIGearAttributeRoll attribute: 'gear.minor.criticalHitDamage' value: 0.10)}
			asDictionary.
	item := CIInventoryReadStore new
			grantItem: 'percussive'
			type: named itemDefinitionIdentifier
			values: values
			from: catalog
			forOwner: 'owner'
			using: [ self error: 'Fixed talent must not draw' ].
	self assert: item talentIdentifier equals: reference perfectTalentIdentifier.
	self assert: item gearSlotIdentifier equals: 'Backpack'.
	self assert: item modSlots size equals: 1
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testTempestRestrainedAfterReload [
	| catalog type store id item encounter shot |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'weapon.pistol.exotic.Tempest'.
	store := CIInventoryReadStore new.
	id := 'generated-tempest'.
	self startInventory.
	item := store
			grantItem: id
			type: type id
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			forOwner: id
			using: [ 0.5 ].
	self assert: item talentIdentifier equals: type id , '.talent'.
	service replaceReadRows: {item} forOwner: id.
	service
		equipWeapon: id
		inSlot: type slotIdentifier
		forVerifiedUser: id.
	service stop.
	service := nil.
	self startInventory.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: encounter evidence equals: 'Weapons Named + Exotics!E181'.
	shot := [ :time :multiplier | 
		| profile |
		profile := encounter restrainedShotFrom: id at: time.
		self assert: (profile at: #fireMode) equals: #fullyAutomatic.
		self assert: (profile at: #damageMultiplier) equals: multiplier ].
	shot value: 0 value: 1.
	encounter recordRestrainedOwnerShieldBreakAt: 1.
	self
		assert: (encounter restrainedBonusUntilDescription read: encounter)
		equals: 21.
	self assert: (encounter restrainedShotFrom: 'other' at: 1) isNil.
	shot value: 1 value: 5 / 4.
	shot value: 20.99 value: 5 / 4.
	shot value: 21 value: 1.
	encounter recordRestrainedOwnerShieldBreakAt: 22.
	encounter recordRestrainedOwnerShieldBreakAt: 30.
	shot value: 42 value: 5 / 4.
	shot value: 49.99 value: 5 / 4.
	shot value: 50 value: 1.
	encounter recordRestrainedOwnerShieldBreakAt: 51.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	shot value: 0 value: 1
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testTinkererAppliesSecondaryTalentToPrimaryAfterReload [
	| owner catalog store runner maskType mask make primary secondary shotgun named swapping rows grant own |
	owner := 'abridged-loadout'.
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	maskType := catalog typeAt: 'gear.mask.exotic.Tinkerer'.
	mask := store
			grantItem: 'mask'
			type: maskType id
			values: (runner
					generationValuesFor: maskType generationLayout
					layoutBoundary: #maximum)
			from: catalog
			forOwner: owner.
	mask equippedSlotIdentifier: 'Mask'.
	make := [ :id :typeId :sample | 
		| row |
		row := store
				grantItem: id
				type: typeId
				values: {'weaponDamage' -> 0.10} asDictionary
				from: catalog
				forOwner: owner
				using: [ sample ].
		row equippedSlotIdentifier: 'RangedWeapon'.
		row ].
	primary := make
			value: 'primary'
			value: 'weapon.rifle.M16A2'
			value: 0.
	secondary := make
			value: 'secondary'
			value: 'weapon.rifle.PoliceMK17'
			value: 0.04.
	shotgun := make
			value: 'shotgun'
			value: 'weapon.shotgun.SPAS12Replica'
			value: 0.
	named := make
			value: 'named'
			value: (catalog weaponReferenceAt: 'Weapons Named + Exotics!C3')
					itemDefinitionIdentifier
			value: 0.
	swapping := make
			value: 'swap'
			value: 'weapon.rifle.PoliceMK17'
			value: 0.99.
	self assert: primary talentIdentifier equals: 'optimist'.
	self assert: secondary talentIdentifier equals: 'ranger'.
	self assert: swapping talentIdentifier equals: 'backAndForth'.
	rows := {mask.
			primary.
			secondary.
			shotgun.
			named.
			swapping}.
	self startInventory.
	service replaceReadRows: rows forOwner: owner.
	service stop.
	service := nil.
	self startInventory.
	grant := [ :primaryId :secondaryId :swap | 
		service
			abridgedWeaponTalentEncounterForPrimary: primaryId
			secondary: secondaryId
			tinkerer: 'mask'
			secondaryTalentRequiresSwap: swap
			forVerifiedUser: owner ].
	own := service weaponTalentEncounterFor: 'primary' forVerifiedUser: owner.
	self assert: (own weaponDamageMultiplierAtDistance: 8) equals: 1.
	self
		assert: ((grant
				value: 'primary'
				value: 'secondary'
				value: false) weaponDamageMultiplierAtDistance: 3.99)
		equals: 1.
	self
		assert: ((grant
				value: 'primary'
				value: 'secondary'
				value: false) weaponDamageMultiplierAtDistance: 8)
		closeTo: 1.04.
	self
		deny: ((grant
				value: 'secondary'
				value: 'primary'
				value: false) weaponDamageMultiplierAtDistance: 8) = 1.04.
	self
		assert: (grant
				value: 'primary'
				value: 'primary'
				value: false) isNil.
	self
		assert: (grant
				value: 'shotgun'
				value: 'secondary'
				value: false) isNil.
	self
		assert: (grant
				value: 'primary'
				value: 'named'
				value: false) isNil.
	self
		assert: (grant
				value: 'primary'
				value: 'secondary'
				value: true) isNil.
	self
		assert: (grant
				value: 'primary'
				value: 'swap'
				value: false) isNil.
	secondary equippedSlotIdentifier: nil.
	service replaceReadRows: rows forOwner: owner.
	self
		assert: (grant
				value: 'primary'
				value: 'secondary'
				value: false) isNil
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testTransferenceOverclockUsesRecipientLockout [
	| reference rule effects |
	reference := CIGameItemTypes buildCatalog
			namedGearReferenceAt: 'BTSU Datagloves'.
	rule := reference gadgetTalentRule.
	self assert: rule evidence equals: 'Gear Named + Exotics!F101:G101'.
	self assert: (rule hiveHasteAtGadgetTier: 0) equals: 0.
	self assert: (rule hiveHasteAtGadgetTier: 3) closeTo: 0.45.
	self assert: (rule hiveHasteAtGadgetTier: #overcharge) isNil.
	effects := rule
			effectsOnHiveDetonationFor: #self
			detonatorGadgetTier: 3
			secondsSinceLastTransfer: 0.
	self assert: (effects at: #refreshGadgetCooldowns).
	self assert: (effects at: #overchargeSeconds) equals: 15.
	self
		assert: (rule
				effectsOnHiveDetonationFor: #ally
				detonatorGadgetTier: 6
				secondsSinceLastTransfer: nil)
		equals: effects.
	self
		assertEmpty: (rule
				effectsOnHiveDetonationFor: #ally
				detonatorGadgetTier: 5
				secondsSinceLastTransfer: nil).
	self
		assertEmpty: (rule
				effectsOnHiveDetonationFor: #enemy
				detonatorGadgetTier: 6
				secondsSinceLastTransfer: nil).
	self
		assertEmpty: (rule
				effectsOnHiveDetonationFor: #ally
				detonatorGadgetTier: 6
				secondsSinceLastTransfer: 119.99).
	self
		assert: (rule
				effectsOnHiveDetonationFor: #ally
				detonatorGadgetTier: 6
				secondsSinceLastTransfer: 120)
		equals: effects
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testTransfusionCombatEventsAfterReload [
	| catalog type store id item encounter headshot repair outcome |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'weapon.rifle.exotic.Bittersweet'.
	store := CIInventoryReadStore new.
	id := 'generated-bittersweet'.
	self startInventory.
	item := store
			grantItem: id
			type: type id
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			forOwner: id
			using: [ 0.5 ].
	self assert: item talentIdentifier equals: type id , '.talent'.
	service replaceReadRows: {item} forOwner: id.
	service
		equipWeapon: id
		inSlot: type slotIdentifier
		forVerifiedUser: id.
	service stop.
	service := nil.
	self startInventory.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: encounter evidence equals: 'Weapons Named + Exotics!E158'.
	headshot := [ :time | encounter recordTransfusionHeadshotFrom: id at: time ].
	repair := [ :kind :time | 
		encounter
			transfusionRepairFrom: id
			targetKind: kind
			shotDamage: 100
			repairBonus: 1 / 10
			at: time ].
	self assert: (repair value: #ally value: 0) isNil.
	self deny: (encounter recordTransfusionHeadshotFrom: 'other' at: 0).
	self assert: (headshot value: 1).
	outcome := repair value: #ally value: 1.
	self assert: outcome repairAmount equals: 50.
	self assert: outcome bonusArmorFraction equals: 1 / 5.
	self assert: outcome bonusArmorDurationSeconds equals: 10.
	6 timesRepeat: [ headshot value: 2 ].
	self assert: (repair value: #gadget value: 2) repairAmount equals: 350.
	self deny: (encounter transfusionGuaranteesHeadshotsFrom: id at: 2).
	headshot value: 3.
	headshot value: 3.
	self assert: (encounter transfusionStacksDescription read: encounter) equals: 8.
	self assert: (repair value: #enemy value: 3) isNil.
	self
		assert: (encounter
				transfusionRepairFrom: 'other'
				targetKind: #ally
				shotDamage: 100
				repairBonus: 1 / 10
				at: 3) isNil.
	self
		assert: (encounter
				transfusionRepairFrom: id
				targetKind: #gadget
				shotDamage: 0
				repairBonus: nil
				at: 3) isNil.
	self deny: (encounter transfusionGuaranteesHeadshotsFrom: id at: 3).
	outcome := repair value: #gadget value: 4.
	self assert: outcome repairAmount equals: 400.
	self assert: outcome bonusArmorFraction isNil.
	self assert: outcome bonusArmorDurationSeconds isNil.
	self assert: (encounter transfusionGuaranteesHeadshotsFrom: id at: 11.99).
	self deny: (encounter transfusionGuaranteesHeadshotsFrom: id at: 12).
	outcome := repair value: #ally value: 13.
	self assert: outcome repairAmount equals: 400.
	self
		assert: (outcome bonusArmorFractionDescription read: outcome)
		equals: 8 / 5.
	self
		assert: (encounter transfusionHeadshotsUntilDescription read: encounter)
		equals: 21.
	self deny: (encounter transfusionGuaranteesHeadshotsFrom: 'other' at: 13).
	self assert: (encounter transfusionGuaranteesHeadshotsFrom: id at: 13).
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: encounter transfusionStacks equals: 0.
	self deny: (encounter transfusionGuaranteesHeadshotsFrom: id at: 0)
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testTraumaAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'trauma' ].
	specs := {{standard id.
				'trauma'.
				30.
				35}.
			#('gear.chest.named.Cherished' 'perfectTrauma' 20 25)}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Chest'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			#(pve pvp)
				do: [ :mode | 
					| encounter cooldown application |
					encounter := service
							gearTalentEncounterFor: spec second
							forVerifiedUser: spec second
							mode: mode.
					cooldown := mode = #pve ifTrue: [ spec third ] ifFalse: [ spec fourth ].
					self
						assert: (encounter
								traumaStatusOnEnemyWeaponHit: 'enemy'
								region: #arm
								at: 0) isNil.
					self
						assert: (encounter
								traumaStatusOnEnemyWeaponHit: nil
								region: #head
								at: 0) isNil.
					application := encounter
							traumaStatusOnEnemyWeaponHit: 'first'
							region: #head
							at: 1.
					self assert: application statusIdentifier equals: #blind.
					self assert: application targetIdentifier equals: 'first'.
					self assert: application durationSeconds isNil.
					application := encounter
							traumaStatusOnEnemyWeaponHit: 'second'
							region: #chest
							at: 2.
					self assert: application statusIdentifier equals: #bleed.
					self assert: application targetIdentifier equals: 'second'.
					self assert: application durationSeconds isNil.
					self
						assert: (encounter
								traumaStatusOnEnemyWeaponHit: 'third'
								region: #head
								at: cooldown + 0.99) isNil.
					application := encounter
							traumaStatusOnEnemyWeaponHit: 'third'
							region: #head
							at: cooldown + 1.
					self assert: application statusIdentifier equals: #blind.
					self
						assert: (encounter
								traumaStatusOnEnemyWeaponHit: 'third'
								region: #head
								at: cooldown + 1) isNil.
					self
						assert: (encounter
								traumaStatusOnEnemyWeaponHit: 'third'
								region: #chest
								at: cooldown + 1.99) isNil.
					application := encounter
							traumaStatusOnEnemyWeaponHit: 'third'
							region: #chest
							at: cooldown + 2.
					self assert: application statusIdentifier equals: #bleed ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testUnbreakableAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'unbreakable' ].
	specs := {{standard id.
				'unbreakable'.
				#(60 0.95).
				#(30 0.20)}.
			#('gear.chest.named.ZeroFs' 'perfectUnbreakable' #(55 1.0) #(30 0.35))}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Chest'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			#(pve pvp)
				do: [ :mode | 
					| encounter profile cooldown repair |
					encounter := service
							gearTalentEncounterFor: spec second
							forVerifiedUser: spec second
							mode: mode.
					profile := mode = #pve ifTrue: [ spec third ] ifFalse: [ spec fourth ].
					cooldown := profile first.
					repair := profile second.
					self
						assert: (encounter armorRepairFractionOnDepletionAt: 1)
						closeTo: repair.
					self assert: (encounter armorRepairFractionOnDepletionAt: 1) equals: 0.
					self
						assert: (encounter armorRepairFractionOnDepletionAt: cooldown + 0.99)
						equals: 0.
					self
						assert: (encounter armorRepairFractionOnDepletionAt: cooldown + 1)
						closeTo: repair.
					self
						assert: (encounter armorRepairFractionOnDepletionAt: cooldown + 1)
						equals: 0.
					self
						assert: (encounter armorRepairFractionOnDepletionAt: cooldown * 2 + 1)
						closeTo: repair ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testUnderbossGanglandHitAfterReload [
	| catalog type store agents encounters marks hit mark |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'weapon.smg.exotic.UnderbossPTS'.
	store := CIInventoryReadStore new.
	agents := #('one' 'two' 'three' 'four' 'five').
	self startInventory.
	agents
		do: [ :agent | 
			| item |
			item := store
					grantItem: agent
					type: type id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: agent
					using: [ 0.5 ].
			self assert: item talentIdentifier equals: type id , '.talent'.
			service replaceReadRows: {item} forOwner: agent.
			service
				equipWeapon: agent
				inSlot: type slotIdentifier
				forVerifiedUser: agent ].
	service stop.
	service := nil.
	self startInventory.
	encounters := (agents
			collect: [ :agent | agent -> (service exoticWeaponEncounterFor: agent forVerifiedUser: agent) ])
			asDictionary.
	self
		assert: (encounters at: 'one') evidence
		equals: 'Weapons Named + Exotics!E136'.
	marks := CIGanglandHitMarks new.
	hit := [ :agent :enemy | 
		(encounters at: agent)
			ganglandHitFrom: agent
			agent: agent
			target: enemy
			marks: marks
			at: 0 ].
	self
		assert: ((encounters at: 'one')
				ganglandHitFrom: 'other'
				agent: 'one'
				target: 'target'
				marks: marks
				at: 0)
		equals: 1.
	self assert: (hit value: 'one' value: nil) equals: 1.
	self assertEmpty: marks marks.
	self assert: (hit value: 'one' value: 'target') equals: 6 / 5.
	self assert: (hit value: 'one' value: 'target') equals: 6 / 5.
	mark := (marks marksDescription read: marks) first.
	self assert: (mark agentIdentifierDescription read: mark) equals: 'one'.
	self assert: (mark targetIdentifierDescription read: mark) equals: 'target'.
	self assert: (hit value: 'two' value: 'target') equals: 5 / 4.
	self assert: (hit value: 'three' value: 'target') equals: 13 / 10.
	self assert: (hit value: 'four' value: 'target') equals: 27 / 20.
	self assert: (hit value: 'five' value: 'second') equals: 6 / 5.
	self assert: (hit value: 'five' value: 'target') equals: 7 / 5.
	self assert: (marks marksOn: 'target') size equals: 4.
	self assert: (marks marksOn: 'second') first agentIdentifier equals: 'five'.
	self assert: (hit value: 'one' value: 'second') equals: 5 / 4.
	self assert: (marks marksOn: 'target') size equals: 3.
	self assert: (hit value: 'five' value: 'target') equals: 27 / 20.
	self assert: (marks marksOn: 'target') size equals: 4.
	self assert: (marks marksOn: 'second') first agentIdentifier equals: 'one'.
	self assert: marks marks size equals: 5.
	marks := CIGanglandHitMarks new.
	self assert: (hit value: 'one' value: 'target') equals: 6 / 5
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testUnhingedCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.lmg.StonerLAMG' 'unhinged' 0.18) #('weapon.lmg.named.BlackFriday' 'weapon.lmg.named.BlackFriday.talent' 0.22)).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: (catalog typeAt: id) slotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id modifiers |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			self
				assert: (encounter
						recordWeaponShotFrom: 'other'
						magazineCapacity: 50
						roundsBeforeShot: 50
						at: 0) isNil.
			modifiers := encounter
					recordWeaponShotFrom: id
					magazineCapacity: 50
					roundsBeforeShot: 50
					at: 1.
			self assert: (modifiers at: #weaponDamage) closeTo: spec third.
			self assert: (modifiers at: #stability) equals: -0.25.
			self assert: (modifiers at: #accuracy) equals: -0.25.
			self
				assert: (encounter
						recordWeaponShotFrom: id
						magazineCapacity: 50
						roundsBeforeShot: 1
						at: 10)
				equals: modifiers.
			self
				assert: (encounter
						recordWeaponShotFrom: id
						magazineCapacity: 50
						roundsBeforeShot: 0
						at: 11) isNil ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testUnitAlloysAndTruePatriotThresholdsAndUpgrades [
	| catalog runner loadout activate unitAlloys truePatriot variant |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	unitAlloys := 'brand.workbook.unitalloys'.
	truePatriot := 'truePatriot'.
	loadout := [ :family :slots | 
		slots
			collect: [ :slot | 
				| type row |
				type := catalog activeDefinitions
						detect: [ :definition | 
							(definition isKindOf: CIWorkbookFamilyGearType)
								and: [ definition gearFamilyIdentifier = family
										and: [ definition gearSlotIdentifier = slot ] ] ].
				row := CIInventoryReadStore new
						grantItem: type id
						type: type id
						values: (runner
								generationValuesFor: type generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'families'
						using: [ 0 ].
				row equippedSlotIdentifier: slot.
				row ] ].
	activate := [ :family :slots :mode | 
		(CILoadoutFamilyEvaluator new
			evaluateRows: (loadout value: family value: slots)
			catalogue: catalog
			mode: mode) detect: [ :activation | activation family id = family ] ].
	#(0 1 2 3)
		do: [ :count | 
			#(pve pvp)
				do: [ :mode | 
					| activation |
					activation := activate
							value: unitAlloys
							value: (#('Mask' 'Gloves' 'KneePads') first: count)
							value: mode.
					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: ((mode = #pve
								ifTrue: [ mode = #pvp ifTrue: [ #(0.05 0.24 0.50) ] ifFalse: [ #(0.05 0.24 0.50) ] ]
								ifFalse: [ mode = #pvp ifTrue: [ #(0.05 0.24 0.50) ] ifFalse: [ #(0.05 0.24 0.50) ] ])
								first: count) ] ].
	variant := catalog
			typeAt: (catalog namedGearReferenceAt: 'Equalizer') itemDefinitionIdentifier.
	self assert: variant gearFamily identicalTo: (catalog gearFamilyAt: unitAlloys).
	#(1 2 3)
		do: [ :count | 
			| activation |
			activation := activate
					value: truePatriot
					value: (#('Mask' 'Chest' 'Backpack') first: count)
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: (2 to: count) asArray.
			self assert: (activation truePatriotFlagAtSecondsSinceRedPhase: 0) isNil.
			self
				assertEmpty: (activation fullFlagEffectsOnDeathWithFlags: #(red white blue)) ].
	#(#('Mask' 'Gloves' 'KneePads' 'Chest') #('Mask' 'Gloves' 'KneePads' 'Backpack') #('Mask' 'Gloves' 'Chest' 'Backpack'))
		withIndexDo: [ :slots :index | 
			| activation interval effects |
			activation := activate
					value: truePatriot
					value: slots
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: #(2 3 4).
			self
				assert: (activation modifiers collect: #magnitude) asArray
				equals: #(0.15 0.30).
			interval := #(1 2 1) at: index.
			self
				assert: (activation truePatriotFlagAtSecondsSinceRedPhase: interval - 0.01)
				equals: #red.
			self
				assert: (activation truePatriotFlagAtSecondsSinceRedPhase: interval)
				equals: #white.
			self
				assert: (activation truePatriotFlagAtSecondsSinceRedPhase: interval * 2)
				equals: #blue.
			self
				assert: (activation truePatriotFlagAtSecondsSinceRedPhase: interval * 3)
				equals: #red.
			effects := activation
					truePatriotEffectsForFlags: #(red white blue)
					secondsSinceLastWhiteRepair: 1.
			self
				assert: effects
				equals: {#damageTakenAmplification -> (#(0.15 0.30 0.30) at: index).
						#wearerAndAllyArmorRepair -> (#(0.02 0.05 0.05) at: index).
						#damageDealtReduction -> (#(0.10 0.20 0.20) at: index)} asDictionary.
			self
				assertEmpty: (activation
						truePatriotEffectsForFlags: #(white)
						secondsSinceLastWhiteRepair: 0.99).
			self assertEmpty: (activation fullFlagEffectsOnDeathWithFlags: #(red white)).
			self
				assert: (activation fullFlagEffectsOnDeathWithFlags: #(red white blue))
				equals: {#explosionRadiusMetres -> 5.
						#reducedOnNamedDeath -> true} asDictionary ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testUnnerveCombatEvents [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.assaultRifle.exotic.Strega' 'weapon.assaultRifle.exotic.Strega.talent')).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: (catalog typeAt: id) slotIdentifier.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id distances check |
			id := spec first.
			encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
			distances := {'fallen' -> 0.
					'edge' -> 20.
					'near' -> 5.
					'far' -> 20.01} asDictionary.
			check := [ :enemy :seconds :marks | 
				| shot |
				shot := encounter
						unnerveHitFrom: id
						target: enemy
						at: seconds.
				self assert: (shot at: #marks) equals: marks.
				self assert: (shot at: #weaponDamageMultiplier) closeTo: 1 + (marks * 0.15) ].
			encounter
				recordUnnerveKillFrom: 'other'
				defeated: 'fallen'
				enemyDistances: distances
				at: 0.
			check
				value: 'edge'
				value: 0
				value: 0.
			encounter
				recordUnnerveKillFrom: id
				defeated: 'fallen'
				enemyDistances: distances
				at: 1.
			check
				value: 'edge'
				value: 1
				value: 1.
			check
				value: 'near'
				value: 1
				value: 1.
			check
				value: 'far'
				value: 1
				value: 0.
			check
				value: 'fallen'
				value: 1
				value: 0.
			self
				assert: ((encounter
						unnerveHitFrom: 'other'
						target: 'edge'
						at: 1) at: #weaponDamageMultiplier)
				equals: 1.
			4
				timesRepeat: [ encounter
						recordUnnerveKillFrom: id
						defeated: 'fallen'
						enemyDistances: {'edge' -> 20} asDictionary
						at: 2 ].
			encounter
				recordUnnerveKillFrom: id
				defeated: 'fallen'
				enemyDistances: {'edge' -> 20} asDictionary
				at: 3.
			check
				value: 'edge'
				value: 10.99
				value: 5.
			check
				value: 'near'
				value: 11
				value: 0.
			check
				value: 'edge'
				value: 11.99
				value: 5.
			check
				value: 'edge'
				value: 12
				value: 0 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testUnstoppableForceAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'unstoppableForce' ].
	specs := {{standard id.
				'unstoppableForce'.
				#(15 5 0.05 2).
				#(6 2 0.14 1)}.
			#('gear.backpack.named.Backbone' 'perfectlyUnstoppableForce' #(15 5 0.07 2) #(10 2 0.18 2))}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Backpack'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			#(pve pvp)
				do: [ :mode | 
					| encounter profile duration cap bonus grenadeStacks |
					encounter := service
							gearTalentEncounterFor: spec second
							forVerifiedUser: spec second
							mode: mode.
					profile := mode = #pve ifTrue: [ spec third ] ifFalse: [ spec fourth ].
					duration := profile first.
					cap := profile second.
					bonus := profile third.
					grenadeStacks := profile fourth.
					self assert: (encounter totalWeaponDamageBonusAt: 0) equals: 0.
					encounter recordEnemyShotCritical: true at: 0.
					self assert: (encounter totalWeaponDamageBonusAt: 0) equals: 0.
					encounter recordUnstoppableForceEnemyKillWithGrenade: true at: 1.
					self
						assert: (encounter totalWeaponDamageBonusAt: 1)
						closeTo: grenadeStacks * bonus.
					encounter recordUnstoppableForceEnemyKillWithGrenade: false at: 2.
					self
						assert: (encounter totalWeaponDamageBonusAt: 2)
						closeTo: (grenadeStacks + 1 min: cap) * bonus.
					cap
						timesRepeat: [ encounter recordUnstoppableForceEnemyKillWithGrenade: false at: 3 ].
					self
						assert: (encounter totalWeaponDamageBonusAt: duration + 2.99)
						closeTo: cap * bonus.
					self assert: (encounter totalWeaponDamageBonusAt: duration + 3) equals: 0.
					encounter
						recordUnstoppableForceEnemyKillWithGrenade: false
						at: duration + 3.
					self
						assert: (encounter totalWeaponDamageBonusAt: duration + 3)
						closeTo: bonus ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testUnwaveringRefreshAndSwapLockoutApplyAcrossWeapons [
	| catalog talent shared first second |
	catalog := CIGameItemTypes buildCatalog.
	talent := catalog talentAt: 'perfectUnwavering.sharpshooter93r'.
	first := CIWeaponTalentEncounter weapon: 'first93r' talent: talent.
	second := CIWeaponTalentEncounter weapon: 'second93r' talent: talent.
	shared := CIUnwaveringSwapState new.
	first useUnwaveringSwapState: shared.
	second useUnwaveringSwapState: shared.
	first
		recordWeaponSwapFrom: 'ordinary'
		to: 'first93r'
		at: 0.
	self assert: (first weaponHandlingBonusAt: 0) equals: 4.
	first recordEnemyKillFrom: 'second93r' at: 3.
	first recordEnemyKillFrom: 'first93r' at: 4.
	self assert: (first weaponHandlingBonusAt: 5) equals: 4.
	self assert: (first weaponHandlingBonusAt: 9) equals: 0.
	first
		recordWeaponSwapFrom: 'first93r'
		to: 'second93r'
		at: 10.
	self assert: (first weaponHandlingBonusAt: 10) equals: 0.
	self assert: (second weaponHandlingBonusAt: 10) equals: 0.
	second
		recordWeaponSwapFrom: 'second93r'
		to: 'ordinary'
		at: 11.
	second
		recordWeaponSwapFrom: 'ordinary'
		to: 'second93r'
		at: 16.
	self assert: (second weaponHandlingBonusAt: 16) equals: 4.
	self assert: (first weaponHandlingBonusAt: 16) equals: 0
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testUrbanLookoutThresholdsAndNamedLinks [
	| catalog family runner store evaluator rows |
	catalog := CIGameItemTypes buildCatalog.
	family := catalog
			gearFamilyAt: (CIWorkbookFamilyData brandIdentifierFor: 'Urban Lookout').
	runner := CIGearCatalogRunner new.
	store := CIInventoryReadStore new.
	evaluator := CILoadoutFamilyEvaluator new.
	rows := #('Mask' 'Gloves' 'KneePads')
			collect: [ :slot | 
				| definition row |
				definition := catalog activeDefinitions
						detect: [ :each | 
							(each isKindOf: CIWorkbookFamilyGearType)
								and: [ each gearFamily == family and: [ each gearSlotIdentifier = slot ] ] ].
				row := store
						grantItem: definition id
						type: definition id
						values: (runner
								generationValuesFor: definition generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'urban-lookout'.
				row equippedSlotIdentifier: slot.
				row ].
	#(pve pvp)
		do: [ :mode | 
			(0 to: 3)
				do: [ :count | 
					| activation |
					activation := (evaluator
							evaluateRows: (rows first: count)
							catalogue: catalog
							mode: mode) detect: [ :each | each family == family ].

					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #stat) asArray
						equals: (#(weaponHandling marksmanRifleDamage skillDuration) first: count).
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: ((mode = #pve ifTrue: [ #(0.05 0.24 0.45) ] ifFalse: [ #(0.10 0.10 0.30) ])
								first: count) ] ].
	#('Sleight')
		do: [ :name | 
			| variant description |
			variant := catalog
					typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier.
			description := variant magritteDescription children
					detect: [ :each | each label = 'Gear family' ].
			self assert: (description read: variant) identicalTo: family ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testUzinaAndHeartbreakerThresholdsAndUpgrades [
	| catalog runner loadout activate uzina heartbreaker |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	uzina := 'brand.workbook.uzinagetica'.
	heartbreaker := 'heartbreaker'.
	loadout := [ :family :slots | 
		slots
			collect: [ :slot | 
				| type row |
				type := catalog activeDefinitions
						detect: [ :definition | 
							(definition isKindOf: CIWorkbookFamilyGearType)
								and: [ definition gearFamilyIdentifier = family
										and: [ definition gearSlotIdentifier = slot ] ] ].
				row := CIInventoryReadStore new
						grantItem: type id
						type: type id
						values: (runner
								generationValuesFor: type generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'families'
						using: [ 0 ].
				row equippedSlotIdentifier: slot.
				row ] ].
	activate := [ :family :slots :mode | 
		(CILoadoutFamilyEvaluator new
			evaluateRows: (loadout value: family value: slots)
			catalogue: catalog
			mode: mode) detect: [ :activation | activation family id = family ] ].
	#('The Setup' 'Closer')
		do: [ :name | 
			| type |
			type := catalog
					typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier.
			self assert: type gearFamily identicalTo: (catalog gearFamilyAt: uzina) ].
	#(0 1 2 3)
		do: [ :count | 
			#(pve pvp)
				do: [ :mode | 
					| activation |
					activation := activate
							value: uzina
							value: (#('Mask' 'Gloves' 'KneePads') first: count)
							value: mode.
					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: ((mode = #pve ifTrue: [ #(0.05 0.10 0.30) ] ifFalse: [ #(0.07 0.12 0.40) ])
								first: count) ] ].
	#(1 2 3)
		do: [ :count | 
			| activation state |
			activation := activate
					value: heartbreaker
					value: (#('Mask' 'Chest' 'Backpack') first: count)
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: (2 to: count) asArray.
			state := CIHeartbreakerEncounterState forActivation: activation.
			self assert: state pulseDurationOnHeadshot equals: 0.
			self assert: (state recordWeaponHitAgainstPulsed: true at: 0) equals: 0 ].
	#(#('Mask' 'Gloves' 'KneePads' 'Chest') #('Mask' 'Gloves' 'KneePads' 'Backpack') #('Mask' 'Gloves' 'Chest' 'Backpack'))
		withIndexDo: [ :slots :index | 
			| activation state cap armorPerStack |
			activation := activate
					value: heartbreaker
					value: slots
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: #(2 3 4).
			self
				assert: (activation modifiers collect: #magnitude) asArray
				equals: #(0.15 0.15 0.15).
			state := CIHeartbreakerEncounterState forActivation: activation.
			cap := #(100 50 100) at: index.
			armorPerStack := #(0.01 0.02 0.02) at: index.
			self assert: state pulseDurationOnHeadshot equals: 5.
			self assert: (state recordWeaponHitAgainstPulsed: false at: 0) equals: 0.
			101 timesRepeat: [ state recordWeaponHitAgainstPulsed: true at: 0 ].
			self assert: state stacks equals: cap.
			self assert: state bonusArmorFraction closeTo: cap * armorPerStack.
			self
				assert: (state weaponDamageMultiplierAgainstPulsed: true)
				closeTo: 1 + (0.011 * cap).
			self assert: (state weaponDamageMultiplierAgainstPulsed: false) equals: 1.
			self assert: (state recordDecayTickAt: 1) equals: cap - 2.
			self assert: (state recordWeaponHitAgainstPulsed: true at: 2) equals: cap - 1.
			self assert: state expiresAt equals: 7.
			state advanceTo: 6.99.
			self assert: state stacks equals: cap - 1.
			state advanceTo: 7.
			self assert: state stacks equals: 0.
			self assert: state bonusArmorFraction equals: 0 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testVanguardAfterReload [
	| catalog store runner standard specs shield turret |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	shield := (catalog gadgetFamilyNamed: 'Shield') variantNamed: 'Striker'.
	turret := (catalog gadgetFamilyNamed: 'Turret') variants first.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'vanguard' ].
	specs := {{standard id.
				'vanguard'.
				#(25 5 45 20).
				#(30 3 30 5)}.
			#('gear.chest.named.Pointman' 'perfectVanguard' #(25 5 50 20) #(30 3 40 5))}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Chest'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			#(pve pvp)
				do: [ :mode | 
					| encounter profile cooldown effect |
					encounter := service
							gearTalentEncounterFor: spec second
							forVerifiedUser: spec second
							mode: mode.
					profile := mode = #pve ifTrue: [ spec third ] ifFalse: [ spec fourth ].
					cooldown := profile first.
					self
						assertEmpty: (encounter
								recordVanguardDeploymentOf: turret
								wearerArmor: 100
								at: 0).
					effect := encounter
							recordVanguardDeploymentOf: shield
							wearerArmor: 100
							at: 1.
					self
						assert: (effect at: #shieldInvulnerabilitySeconds)
						equals: profile second.
					self assert: (effect at: #bonusArmor) closeTo: profile third.
					self assert: (effect at: #bonusArmorDurationSeconds) equals: profile fourth.
					self assert: (effect at: #recipients) equals: #allOtherAllies.
					self
						assertEmpty: (encounter
								recordVanguardDeploymentOf: shield
								wearerArmor: 100
								at: 1).
					self
						assertEmpty: (encounter
								recordVanguardDeploymentOf: shield
								wearerArmor: 100
								at: cooldown + 0.99).
					effect := encounter
							recordVanguardDeploymentOf: shield
							wearerArmor: 200
							at: cooldown + 1.
					self assert: (effect at: #bonusArmor) closeTo: profile third * 2.
					self
						assertEmpty: (encounter
								recordVanguardDeploymentOf: shield
								wearerArmor: 200
								at: cooldown + 1) ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testVerifiedSpecializationReturnsOnlySelectedUpgradesForMatchingGadget [
	| owner tactician perks graphene carbon |
	self startInventory.
	owner := 'gadget-upgrade-owner'.
	tactician := 'gadget.workbook.drone.tactician'.
	self
		should: [ service
				selectSpecialization: 'Sharpshooter'
				perks: #('sharpshooter.tactician' 'sharpshooter.carbonfiberframe')
				forVerifiedUser: owner ]
		raise: Error.
	service
		selectSpecialization: 'Sharpshooter'
		perks: #('sharpshooter.tactician' 'sharpshooter.graphenebattery')
		forVerifiedUser: owner.
	perks := service
			specializationGadgetUpgradePerksForType: tactician
			forVerifiedUser: owner.
	self assert: (perks collect: #id) equals: #('sharpshooter.graphenebattery').
	graphene := perks first gadgetUpgrade.
	self assert: graphene reportedMagnitude equals: 0.15.
	self assert: graphene resolvedTrack label equals: 'Duration'.
	service
		selectSpecialization: 'Sharpshooter'
		perks: #('sharpshooter.tactician' 'sharpshooter.graphenebattery' 'sharpshooter.carbonfiberframe')
		forVerifiedUser: owner.
	perks := service
			specializationGadgetUpgradePerksForType: tactician
			forVerifiedUser: owner.
	self assert: perks size equals: 2.
	carbon := (perks detect: [ :perk | perk id = 'sharpshooter.carbonfiberframe' ])
			gadgetUpgrade.
	self assert: carbon reportedStatLabel equals: 'Scan Range'.
	self assert: carbon reportedMagnitude equals: 0.20.
	self deny: carbon isResolved.
	self
		assertEmpty: (service
				specializationGadgetUpgradePerksForType: 'gadget.workbook.shield.striker'
				forVerifiedUser: owner).
	self
		assertEmpty: (service
				specializationGadgetUpgradePerksForType: tactician
				forVerifiedUser: 'other-owner')
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testVerifiedWeaponEquipPersistsPathfinderAndRejectsInvalidRequests [
	| owner first rifle accepted rows restored |
	owner := 'pathfinder-owner'.
	self startInventory.
	first := service
			grantItem: 'previous-rifle'
			type: 'weapon.ranged.pathfinder'
			values: {'weaponDamage' -> 0.01} asDictionary
			forVerifiedUser: owner.
	rifle := service
			grantItem: 'pathfinder'
			type: 'weapon.ranged.pathfinder'
			values: {'weaponDamage' -> 0.05} asDictionary
			forVerifiedUser: owner.
	service
		equipWeapon: first itemIdentifier
		inSlot: 'RangedWeapon'
		forVerifiedUser: owner.
	self
		should: [ service
				equipWeapon: rifle itemIdentifier
				inSlot: 'RangedWeapon'
				forVerifiedUser: 'other-owner' ]
		raise: Error.
	self
		should: [ service
				equipWeapon: rifle itemIdentifier
				inSlot: 'LeftHandWeapon'
				forVerifiedUser: owner ]
		raise: Error.
	rows := service
			rowsForVerifiedUser: owner
			offset: 0
			limit: 10.
	self
		assert: (rows detect: [ :row | row itemIdentifier = first itemIdentifier ])
				equippedSlotIdentifier
		equals: 'RangedWeapon'.
	self
		assert: (rows detect: [ :row | row itemIdentifier = rifle itemIdentifier ])
				equippedSlotIdentifier isNil.
	accepted := service
			equipWeapon: rifle itemIdentifier
			inSlot: 'RangedWeapon'
			forVerifiedUser: owner.
	self assert: accepted itemIdentifier equals: rifle itemIdentifier.
	self assert: accepted equippedSlotIdentifier equals: 'RangedWeapon'.
	self assert: accepted weaponDefinitionRevision revision equals: 1.
	self assert: accepted talentIdentifier equals: rifle talentIdentifier.
	self
		assert: (service
				equipWeapon: rifle itemIdentifier
				inSlot: 'RangedWeapon'
				forVerifiedUser: owner) talentIdentifier
		equals: accepted talentIdentifier.
	service stop.
	self startInventory.
	rows := service
			rowsForVerifiedUser: owner
			offset: 0
			limit: 10.
	self
		assert: (rows detect: [ :row | row itemIdentifier = first itemIdentifier ])
				equippedSlotIdentifier isNil.
	restored := rows detect: [ :row | row itemIdentifier = rifle itemIdentifier ].
	self assert: restored equippedSlotIdentifier equals: 'RangedWeapon'.
	self assert: restored weaponDefinitionRevision revision equals: 1.
	self assert: restored talentIdentifier equals: accepted talentIdentifier
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testVersatileAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'versatile' ].
	specs := {{standard id.
				'versatile'.
				0.35.
				0.10}.
			#('gear.backpack.named.Vigil' 'perfectVersatile' 0.45 0.20)}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Backpack'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter multiplier longRangeBonus midRangeBonus |
			self assert: ((catalog talentAt: spec second) parametersForMode: #pvp) isNil.
			encounter := service
					pveGearTalentEncounterFor: spec second
					forVerifiedUser: spec second.
			multiplier := [ :weapon :distance :time | 
				encounter
					versatileWeaponDamageMultiplierFor: weapon
					distanceMetres: distance
					at: time ].
			longRangeBonus := 1 + spec third.
			midRangeBonus := 1 + spec fourth.
			self
				deny: (encounter
						recordVersatileSwapFrom: 'smg'
						slot: #primary
						to: 'smg'
						slot: #secondary
						weaponClass: #smg
						at: 0).
			self
				deny: (encounter
						recordVersatileSwapFrom: 'pistol'
						slot: #sidearm
						to: 'smg'
						slot: #primary
						weaponClass: #smg
						at: 0).
			self
				assert: (encounter
						recordVersatileSwapFrom: 'rifle'
						slot: #secondary
						to: 'smg'
						slot: #primary
						weaponClass: #smg
						at: 1).
			self
				assert: (multiplier
						value: 'smg'
						value: 15
						value: 1)
				closeTo: longRangeBonus.
			self
				assert: (multiplier
						value: 'smg'
						value: 15.01
						value: 1)
				equals: 1.
			self
				assert: (multiplier
						value: 'rifle'
						value: 30
						value: 1)
				equals: 1.
			self
				assert: (encounter
						recordVersatileSwapFrom: 'smg'
						slot: #primary
						to: 'rifle'
						slot: #secondary
						weaponClass: #rifle
						at: 2).
			self
				assert: (multiplier
						value: 'rifle'
						value: 25
						value: 2)
				equals: 1.
			self
				assert: (multiplier
						value: 'rifle'
						value: 25.01
						value: 2)
				closeTo: longRangeBonus.
			self
				deny: (encounter
						recordVersatileSwapFrom: 'rifle'
						slot: #secondary
						to: 'smg'
						slot: #primary
						weaponClass: #smg
						at: 5.99).
			self
				assert: (multiplier
						value: 'smg'
						value: 15
						value: 5.99)
				equals: 1.
			self
				assert: (encounter
						recordVersatileSwapFrom: 'smg'
						slot: #primary
						to: 'ar'
						slot: #secondary
						weaponClass: #assaultRifle
						at: 5.99).
			self
				assert: (multiplier
						value: 'ar'
						value: 15
						value: 5.99)
				closeTo: midRangeBonus.
			self
				assert: (multiplier
						value: 'ar'
						value: 25
						value: 5.99)
				closeTo: midRangeBonus.
			self
				assert: (multiplier
						value: 'ar'
						value: 25.01
						value: 5.99)
				equals: 1.
			self
				assert: (encounter
						recordVersatileSwapFrom: 'ar'
						slot: #secondary
						to: 'smg'
						slot: #primary
						weaponClass: #smg
						at: 6).
			self
				assert: (multiplier
						value: 'smg'
						value: 5
						value: 15.99)
				closeTo: longRangeBonus.
			self
				assert: (multiplier
						value: 'smg'
						value: 5
						value: 16)
				equals: 1 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testVersionOneInventorySnapshotCanStoreSpecialization [
	| path owner item old new selection |
	path := (directory / 'legacy-selection.ston') fullName.
	owner := 'legacy-owner'.
	item := CIInventoryItemSummary
			item: 'item'
			definition: 'legacy.definition'
			name: 'Legacy item'.
	path asFileReference
		writeStreamDo: [ :stream | 
			STON
				put: {1.
						Dictionary new
							at: owner put: {item};
							yourself.
						nil}
				onStream: stream ].
	old := CIInventorySnapshotStore at: path.
	self assert: (old specializationForOwner: owner) isNil.
	self assert: (old allRowsForOwner: owner) first itemIdentifier equals: 'item'.
	selection := CISpecializationSelection
			specialization: 'Technician'
			perks: #('technician.amped').
	old specialization: selection forOwner: owner.
	new := CIInventorySnapshotStore at: path.
	self assert: (new allRowsForOwner: owner) first itemIdentifier equals: 'item'.
	self
		assert: (new specializationForOwner: owner) perkIdentifiers
		equals: #('technician.amped')
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testVigilanceAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'vigilance' ].
	specs := {{standard id.
				'vigilance'.
				4}.
			#('gear.backpack.named.TheGift' 'perfectVigilance' 3)}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Backpack'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter suppression |
			self assert: ((catalog talentAt: spec second) parametersForMode: #pvp) isNil.
			encounter := service
					pveGearTalentEncounterFor: spec second
					forVerifiedUser: spec second.
			suppression := spec third.
			self assert: (encounter totalWeaponDamageBonusAt: 0) closeTo: 0.25.
			encounter recordVigilanceDamageTaken: 0 at: 0.
			self assert: (encounter totalWeaponDamageBonusAt: 0) closeTo: 0.25.
			encounter recordVigilanceDamageTaken: 1 at: 1.
			self assert: (encounter totalWeaponDamageBonusAt: 1) equals: 0.
			self
				assert: (encounter totalWeaponDamageBonusAt: suppression + 0.99)
				equals: 0.
			self
				assert: (encounter totalWeaponDamageBonusAt: suppression + 1)
				closeTo: 0.25.
			encounter recordVigilanceDamageTaken: 1 at: suppression + 1.
			encounter recordVigilanceDamageTaken: 1 at: suppression + 2.
			self
				assert: (encounter totalWeaponDamageBonusAt: suppression * 2 + 1)
				equals: 0.
			self
				assert: (encounter totalWeaponDamageBonusAt: suppression * 2 + 2)
				closeTo: 0.25 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testVindicatorCombatEventsAfterReload [
	| catalog type store id item encounter highlight shot choice |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'weapon.rifle.exotic.Vindicator'.
	store := CIInventoryReadStore new.
	id := 'generated-vindicator'.
	self startInventory.
	item := store
			grantItem: id
			type: type id
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			forOwner: id
			using: [ 0.5 ].
	self assert: item talentIdentifier equals: type id , '.talent'.
	service replaceReadRows: {item} forOwner: id.
	service
		equipWeapon: id
		inSlot: type slotIdentifier
		forVerifiedUser: id.
	service stop.
	service := nil.
	self startInventory.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: encounter evidence equals: 'Weapons Named + Exotics!E161'.
	highlight := [ :target :scoped :choose | 
		encounter
			vindicatorHighlightFrom: id
			enemy: target
			sections: #(head torso)
			scoped: scoped
			choose: choose
			at: 0 ].
	shot := [ :target :section :scoped | 
		encounter
			vindicatorShotFrom: id
			enemy: target
			section: section
			scoped: scoped
			at: 0 ].
	choice := [ :sections | 
		self assert: sections equals: #(head torso).
		sections last ].
	self
		assert: (highlight
				value: 'a'
				value: false
				value: [ :ignored | self fail ]) isNil.
	self
		assert: (shot
				value: 'a'
				value: #torso
				value: true)
		equals: 1.
	self
		assert: (highlight
				value: 'a'
				value: true
				value: choice)
		equals: #torso.
	self
		assert: (highlight
				value: 'a'
				value: true
				value: [ :ignored | self fail ])
		equals: #torso.
	self
		assert: (highlight
				value: 'b'
				value: true
				value: [ :sections | sections first ])
		equals: #head.
	self
		assert: (shot
				value: 'a'
				value: #torso
				value: true)
		equals: 8 / 5.
	self
		assert: (shot
				value: 'a'
				value: #head
				value: true)
		equals: 1.
	self
		assert: (shot
				value: 'b'
				value: #torso
				value: true)
		equals: 1.
	self
		assert: (shot
				value: 'b'
				value: #head
				value: true)
		equals: 8 / 5.
	self
		assert: (encounter
				vindicatorShotFrom: 'other'
				enemy: 'a'
				section: #torso
				scoped: true
				at: 0)
		equals: 1.
	self
		assert: (shot
				value: 'a'
				value: #torso
				value: false)
		equals: 1.
	self
		assert: (shot
				value: 'a'
				value: #torso
				value: true)
		equals: 1.
	self
		assert: (shot
				value: 'b'
				value: #head
				value: true)
		equals: 1.
	self
		assert: (highlight
				value: 'a'
				value: true
				value: [ :sections | sections first ])
		equals: #head.
	self
		assert: (shot
				value: 'a'
				value: #head
				value: true)
		equals: 8 / 5.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self
		assert: (shot
				value: 'a'
				value: #head
				value: true)
		equals: 1
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testVindictiveCombatEventsForBothVariants [
	| catalog store specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	specs := #(#('weapon.assaultRifle.AUGA3CQC' 'vindictive' 15 0.16) #('weapon.smg.named.TheGrudge' 'weapon.smg.named.TheGrudge.talent' 20 0.21)).
	self startInventory.
	specs
		do: [ :spec | 
			| id pool roll item |
			id := spec first.
			pool := catalog talentPoolFor: id.
			roll := ((pool indexOf: spec second) - 0.5) / pool size.
			item := store
					grantItem: id
					type: id
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: id
					using: [ roll ].
			self assert: item talentIdentifier equals: spec second.
			item equippedSlotIdentifier: 'RangedWeapon'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter id distances bonuses |
			id := spec first.
			encounter := service weaponTalentEncounterFor: id forVerifiedUser: id.
			distances := {'near' -> 5.
					'edge' -> spec third.
					'far' -> (spec third + 0.01)} asDictionary.
			encounter
				recordVindictiveKillFrom: id
				targetStatusAffected: false
				allyDistances: distances
				at: 0.
			encounter
				recordVindictiveKillFrom: 'other'
				targetStatusAffected: true
				allyDistances: distances
				at: 1.
			self assertEmpty: (encounter vindictiveBonusesAt: 1).
			encounter
				recordVindictiveKillFrom: id
				targetStatusAffected: true
				allyDistances: distances
				at: 2.
			bonuses := encounter vindictiveBonusesAt: 2.
			self assert: (bonuses at: #criticalHitChance) closeTo: spec fourth.
			self assert: (bonuses at: #criticalHitDamage) closeTo: spec fourth.
			self assert: (bonuses at: #allyIdentifiers) equals: #('near' 'edge') asSet.
			self assert: (encounter vindictiveBonusesAt: 21.99) equals: bonuses.
			self assertEmpty: (encounter vindictiveBonusesAt: 22).
			encounter
				recordVindictiveKillFrom: id
				targetStatusAffected: true
				allyDistances: Dictionary new
				at: 23.
			bonuses := encounter vindictiveBonusesAt: 23.
			self assert: (bonuses at: #criticalHitChance) closeTo: spec fourth.
			self assertEmpty: (bonuses at: #allyIdentifiers) ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testWalkerHarrisThresholdsAndNamedLinks [
	| catalog family runner store evaluator rows |
	catalog := CIGameItemTypes buildCatalog.
	family := catalog
			gearFamilyAt: (CIWorkbookFamilyData brandIdentifierFor: 'Walker, Harris & Co.').
	runner := CIGearCatalogRunner new.
	store := CIInventoryReadStore new.
	evaluator := CILoadoutFamilyEvaluator new.
	rows := #('Mask' 'Gloves' 'KneePads')
			collect: [ :slot | 
				| definition row |
				definition := catalog activeDefinitions
						detect: [ :each | 
							(each isKindOf: CIWorkbookFamilyGearType)
								and: [ each gearFamily == family and: [ each gearSlotIdentifier = slot ] ] ].
				row := store
						grantItem: definition id
						type: definition id
						values: (runner
								generationValuesFor: definition generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'walker-harris'.
				row equippedSlotIdentifier: slot.
				row ].
	#(pve pvp)
		do: [ :mode | 
			(0 to: 3)
				do: [ :count | 
					| activation |
					activation := (evaluator
							evaluateRows: (rows first: count)
							catalogue: catalog
							mode: mode) detect: [ :each | each family == family ].

					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #stat) asArray
						equals: (#(weaponDamage damageToArmor healthDamage) first: count).
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: (#(0.06 0.05 0.10) first: count) ] ].
	#('Matador' 'Chainkiller')
		do: [ :name | 
			| variant description |
			variant := catalog
					typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier.
			description := variant magritteDescription children
					detect: [ :each | each label = 'Gear family' ].
			self assert: (description read: variant) identicalTo: family ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testWeaponAttachmentUnlocksAndOwnedGearModsPersist [
	| catalogue mods owner path store vest gloves mod unlock reloaded rows values |
	catalogue := self catalogWithPrototypeGearFixtures.
	mods := catalogue modCatalogue.
	owner := 'mod-test-owner'.
	path := (directory / 'mods.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	vest := 'gear.launch.vossAndVale.chest'.
	gloves := 'gear.launch.vossAndVale.gloves'.
	values := Dictionary new
			at: 'weaponDamage' put: 0.1;
			yourself.
	store
		grantItem: 'vest'
		type: vest
		values: values
		from: catalogue
		forOwner: owner.
	store
		grantItem: 'gloves'
		type: gloves
		values: values
		from: catalogue
		forOwner: owner.
	self
		assert: (mods definitionAt: 'gearMod.criticalHitChance') maximum
		equals: 0.06.
	self
		assert: ((mods definitionAt: 'gearMod.criticalHitChance') maximumAtTier: 2) isNil.
	self
		should: [ store
				grantGearMod: 'bad'
				definition: 'gearMod.criticalHitChance'
				tier: 2
				value: 0.07
				from: catalogue
				forOwner: owner ]
		raise: Error.
	mod := store
			grantGearMod: 'rolled'
			definition: 'gearMod.criticalHitChance'
			tier: 2
			value: 0.04
			from: catalogue
			forOwner: owner.
	store
		installMod: mod itemIdentifier
		on: 'vest'
		socket: 'gearMod'
		from: catalogue
		forOwner: owner.
	self
		should: [ store
				installMod: mod itemIdentifier
				on: 'gloves'
				socket: 'gearMod'
				from: catalogue
				forOwner: owner ]
		raise: Error.
	self
		should: [ store
				installMod: mod itemIdentifier
				on: 'vest'
				socket: 'gearMod'
				from: catalogue
				forOwner: 'other' ]
		raise: Error.
	mods
		registerSocket: (CIItemSocket id: 'optic' interface: #shortOpticsRail)
		forItem: 'weapon.launch.akM'.
	mods
		registerSocket: (CIItemSocket id: 'optic' interface: #longOpticsRail)
		forItem: 'weapon.launch.tacticalMk16'.
	store
		grantItem: 'weapon-a'
		type: 'weapon.launch.akM'
		values: values
		from: catalogue
		forOwner: owner.
	store
		grantItem: 'weapon-b'
		type: 'weapon.launch.akM'
		values: values
		from: catalogue
		forOwner: owner.
	store
		grantItem: 'weapon-c'
		type: 'weapon.launch.tacticalMk16'
		values: values
		from: catalogue
		forOwner: owner.
	unlock := store
			unlockWeaponMod: 'attachment.lowReflexSight'
			from: catalogue
			forOwner: owner.
	self
		assert: (store
				unlockWeaponMod: unlock definitionIdentifier
				from: catalogue
				forOwner: owner) itemIdentifier
		equals: unlock itemIdentifier.
	#('weapon-a' 'weapon-b')
		do: [ :id | 
			store
				installMod: unlock itemIdentifier
				on: id
				socket: 'optic'
				from: catalogue
				forOwner: owner ].
	self
		should: [ store
				installMod: unlock itemIdentifier
				on: 'weapon-c'
				socket: 'optic'
				from: catalogue
				forOwner: owner ]
		raise: Error.
	reloaded := CIInventorySnapshotStore at: path.
	rows := reloaded allRowsForOwner: owner.
	self assert: (rows count: [ :row | row isKindOf: CIWeaponModUnlock ]) equals: 1.
	self
		assert: (rows detect: [ :row | row itemIdentifier = 'rolled' ]) rolledValue
		equals: 0.04.
	self
		assert: (rows detect: [ :row | row itemIdentifier = 'rolled' ]) tierId
		equals: 2.
	self
		assert: (rows detect: [ :row | row itemIdentifier = 'vest' ]) modSlots first
				equippedModIdentifier
		equals: 'rolled'.
	#('weapon-a' 'weapon-b')
		do: [ :id | 
			self
				assert: (rows detect: [ :row | row itemIdentifier = id ]) modSlots first
						equippedModIdentifier
				equals: unlock itemIdentifier ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testWeaponMountLayoutsPreserveReportedCountsMissingKindsAndEvidence [
	| catalog ak pp m870 p90 zero blank |
	catalog := CIGameItemTypes buildCatalog.
	ak := catalog weaponMountLayoutForType: 'weapon.launch.akM'.
	self assert: ak reportedSlotCount equals: 3.
	self assert: ak rawNotation equals: '3!'.
	self assert: ak evidence equals: 'Weapons!N4'.
	self assert: ak missingSlotKinds equals: #(muzzle).
	self assert: (ak statusOfSlotKind: #muzzle) equals: #absent.
	self assert: (ak statusOfSlotKind: #optics) equals: #unspecified.
	pp := catalog weaponMountLayoutForType: 'weapon.launch.pp19'.
	self assert: pp reportedSlotCount equals: 2.
	self assert: pp missingSlotKinds asSet equals: #(magazine underbarrel) asSet.
	m870 := catalog weaponMountLayoutForType: 'weapon.launch.m870Express'.
	self assert: m870 longRailReported.
	self assert: (m870 statusOfSlotKind: #optics) equals: #unspecified.
	self assert: (m870 statusOfSlotKind: #underbarrel) equals: #unspecified.
	p90 := catalog weaponMountLayoutForType: 'weapon.launch.chatterbox'.
	self assert: p90 status equals: #notApplicable.
	self assert: p90 reportedSlotCount isNil.
	self assert: (p90 statusOfSlotKind: #magazine) equals: #notApplicable.
	zero := (catalog weaponReferenceAt: 'Weapons!C144') mountLayout.
	self assert: zero reportedSlotCount equals: 0.
	self assert: (zero statusOfSlotKind: #magazine) equals: #absent.
	blank := CIWeaponMountLayout fromNotation: nil evidence: nil.
	self assert: blank reportedSlotCount isNil.
	self assert: (blank statusOfSlotKind: #magazine) equals: #unspecified
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testWeaponMountLayoutsRetainUnknownMarkersAndKeepFactorySocketsDistinct [
	| catalog rpk stoner chatterbox magazine |
	catalog := CIGameItemTypes buildCatalog.
	rpk := catalog weaponMountLayoutForType: 'weapon.launch.classicRpk74'.
	self assert: rpk reportedSlotCount equals: 4.
	self assert: rpk unresolvedMarkers equals: '/'.
	self deny: rpk longRailReported.
	stoner := (catalog weaponReferenceAt: 'Weapons!C63') mountLayout.
	self assert: stoner rawNotation equals: '4*'.
	self assert: stoner unresolvedMarkers equals: '*'.
	self assert: stoner evidence equals: 'Weapons!N63'.
	chatterbox := 'weapon.launch.chatterbox'.
	magazine := catalog modCatalogue socketAt: 'magazine' forItem: chatterbox.
	self assert: magazine fixedModIdentifier notNil.
	self
		assertEmpty: (catalog modCatalogue compatibleModsFor: chatterbox socket: 'magazine').
	self
		assertEmpty: (catalog modCatalogue socketsFor: 'weapon.launch.classicRpk74')
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testWeaponReferencesAndNamedTalentsKeepWorkbookLinks [
	| catalog references splash type store award source archivist |
	catalog := CIGameItemTypes buildCatalog.
	references := catalog weaponReferences.
	self
		assert: (references count: [ :entry | entry kind = #statistics ])
		equals: 316.
	self
		assert: (references count: [ :entry | entry kind ~= #statistics ])
		equals: 141.
	splash := catalog weaponReferenceAt: 'Weapons Named + Exotics!C131'.
	self assert: splash name equals: 'The Chatterbox'.
	self
		assert: (splash evidenceForField: #talentOrAttribute)
		equals: 'Weapons Named + Exotics!E130'.
	self assert: splash itemDefinitionIdentifier equals: 'weapon.launch.chatterbox'.
	self
		assert: (catalog weaponReferencesNamed: 'Shield Splinterer') size
		equals: 2.
	archivist := (catalog weaponReferencesNamed: 'The Archivist') first.
	self
		assert: (catalog typeAt: archivist itemDefinitionIdentifier) statisticsReference isNil.
	type := catalog typeAt: 'weapon.workbook.shieldSplinterer'.
	self assert: type baseMagazineCapacity equals: 30.
	self assert: (type statisticsReference fieldAt: #socketNotation) equals: '3#'.
	self
		assert: (type namedReference evidenceForField: #acquisition)
		equals: 'Weapons Named + Exotics!I8'.
	store := CIInventoryReadStore new.
	award := store
			grantItem: 'named-weapon'
			type: type id
			values: (Dictionary new
					at: 'weaponDamage' put: 0.15;
					yourself)
			from: catalog
			forOwner: 'named-owner'
			using: [ self error: 'Fixed talent must not draw' ].
	self assert: award talentIdentifier equals: 'perfectOptimist'.
	self assertEmpty: award modSlots.
	source := (catalog lootCatalogue poolsForItem: type id) first.
	self assert: source source name equals: 'Ivory Cache / then Cassie Mendoza'.
	self deny: source isComplete.
	self assert: source entries first weight isNil
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testWeaponTalentBoundariesAndPerfectVariants [
	| catalog make optimist perfect ranger repair reload |
	catalog := CIGameItemTypes buildCatalog.
	make := [ :id | CIWeaponTalentEncounter weapon: 'weapon' talent: (catalog talentAt: id) ].
	optimist := make value: 'optimist'.
	perfect := make value: 'perfectOptimist'.
	self
		assert: (optimist weaponDamageBonusForMagazine: 30 remaining: 28)
		equals: 0.
	self
		assert: (optimist weaponDamageBonusForMagazine: 30 remaining: 21)
		closeTo: 0.105.
	self
		assert: (perfect weaponDamageBonusForMagazine: 30 remaining: 21)
		closeTo: 0.135.
	self
		assert: (optimist weaponDamageBonusForMagazine: 30 remaining: 0)
		closeTo: 0.35.
	ranger := make value: 'ranger'.
	self assert: (ranger weaponDamageMultiplierAtDistance: 3.9) equals: 1.
	self assert: (ranger weaponDamageMultiplierAtDistance: 4) equals: 1.02.
	self
		assert: ((make value: 'perfectRanger') weaponDamageMultiplierAtDistance: 6)
		equals: 1.04.
	repair := (make value: 'perfectPreservation')
			armorRepairOnKillFrom: 'weapon'
			headshot: true.
	self assert: repair fraction closeTo: 0.30.
	self assert: repair durationSeconds equals: 5.
	self
		assert: ((make value: 'preservation') armorRepairOnKillFrom: 'another' headshot: true)
				isNil.
	reload := make value: 'perfectFastHands'.
	reload
		recordEnemyHitFrom: 'weapon'
		critical: false
		at: 0.
	reload
		recordEnemyHitFrom: 'another'
		critical: true
		at: 0.
	self assert: reload reloadSpeedBonus equals: 0.
	45
		timesRepeat: [ reload
				recordEnemyHitFrom: 'weapon'
				critical: true
				at: 1 ].
	self assert: reload reloadSpeedBonus equals: 2
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testWhiplashCombatEventsAfterReload [
	| catalog type store id item encounter swap bonuses |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'weapon.pistol.exotic.Whiplash'.
	store := CIInventoryReadStore new.
	id := 'generated-whiplash'.
	self startInventory.
	item := store
			grantItem: id
			type: type id
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			forOwner: id
			using: [ 0.5 ].
	self assert: item talentIdentifier equals: type id , '.talent'.
	service replaceReadRows: {item} forOwner: id.
	service
		equipWeapon: id
		inSlot: type slotIdentifier
		forVerifiedUser: id.
	service stop.
	service := nil.
	self startInventory.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self assert: encounter evidence equals: 'Weapons Named + Exotics!E175'.
	swap := [ :from :to :time | 
		encounter
			recordWhiplashSwapFrom: from
			to: to
			at: time ].
	bonuses := [ encounter whiplashBonusesFrom: id ].
	self deny: (encounter whiplashHolsterReloadAt: 0).
	self
		assertEmpty: (swap
				value: id
				value: 'first'
				value: 1).
	self deny: (encounter whiplashHolsterReloadAt: 5.99).
	self
		assertEmpty: (swap
				value: 'first'
				value: 'second'
				value: 5.99).
	self assert: (encounter whiplashHolsterReloadAt: 6).
	self deny: (encounter whiplashHolsterReloadAt: 6).
	self
		assert: (swap
				value: 'second'
				value: id
				value: 6)
		equals: #(primary secondary).
	self assert: (encounter whiplashBonusActiveDescription read: encounter).
	self assert: (bonuses value at: #rateOfFire) equals: 1 / 5.
	self assert: (bonuses value at: #weaponDamage) equals: 1 / 2.
	self
		assert: ((encounter whiplashBonusesFrom: 'first') at: #weaponDamage)
		equals: 0.
	encounter recordMagazineEndedFrom: 'first'.
	encounter recordWhiplashReloadFrom: 'first' at: 7.
	self assert: encounter whiplashBonusActive.
	encounter recordMagazineEndedFrom: id.
	self assert: (bonuses value at: #rateOfFire) equals: 0.
	self
		assertEmpty: (swap
				value: id
				value: 'first'
				value: 8).
	self
		assertEmpty: (swap
				value: 'first'
				value: id
				value: 12.99).
	self deny: encounter whiplashBonusActive.
	self
		assertEmpty: (swap
				value: id
				value: 'first'
				value: 13).
	self
		assert: (swap
				value: 'first'
				value: id
				value: 18)
		equals: #(sidearm primary secondary).
	self assert: encounter whiplashBonusActive.
	encounter recordWhiplashReloadFrom: id at: 19.
	self deny: encounter whiplashBonusActive.
	swap
		value: id
		value: 'first'
		value: 20.
	self
		assert: (swap
				value: 'first'
				value: id
				value: 25)
		equals: #(sidearm primary secondary).
	self
		assertEmpty: (swap
				value: id
				value: id
				value: 25).
	self assert: encounter whiplashBonusActive.
	swap
		value: id
		value: 'first'
		value: 26.
	self deny: encounter whiplashBonusActive.
	encounter := service exoticWeaponEncounterFor: id forVerifiedUser: id.
	self deny: (encounter whiplashHolsterReloadAt: 30)
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testWhiteDeathGeneratesFixedHeadshotDamageAndRollsItsMarksmanTalent [
	| catalog type policy fixed field store path item restored stats |
	catalog := CIGameItemTypes buildCatalog.
	type := catalog typeAt: 'weapon.workbook.theWhiteDeath'.
	field := type magritteDescription children
			detect: [ :description | description label = 'Generation policy' ].
	policy := field read: type.
	self
		assert: (policy talents collect: #id)
		equals: #('ranger' 'preservation' 'inSync').
	field := policy magritteDescription children
			detect: [ :description | description label = 'Fixed attributes' ].
	fixed := (field read: policy) first.
	self assert: fixed statIdentifier equals: 'headshotDamage'.
	self assert: fixed magnitude equals: 1.37.
	self assert: fixed evidence equals: 'Weapons Named + Exotics!E76'.
	self
		assert: (fixed magritteDescription children
				anySatisfy: [ :description | description label = 'Magnitude' ]).
	path := (directory / 'white-death-policy.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	item := store
			grantItem: 'white-death'
			type: type id
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			forOwner: 'white-death-owner'
			using: [ 0.5 ].
	self assert: item talentIdentifier equals: 'preservation'.
	restored := ((CIInventorySnapshotStore at: path)
			allRowsForOwner: 'white-death-owner') first.
	self assert: restored weaponGeneration talent id equals: 'preservation'.
	self
		assert: restored namedWeaponGenerationPolicy fixedAttributes first magnitude
		equals: 1.37.
	self
		assert: (catalog
				talentForEquipment: restored
				ifAbsent: [ self error: 'Missing rolled talent' ]) id
		equals: 'preservation'.
	stats := restored comparisonStats
			select: [ :stat | stat statIdentifier = 'headshotDamage' ].
	self assert: stats size equals: 1.
	self assert: stats first value equals: 1.37
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testWickedAfterReload [
	| catalog store runner standard specs |
	catalog := CIGameItemTypes buildCatalog.
	store := CIInventoryReadStore new.
	runner := CIGearCatalogRunner new.
	standard := catalog activeDefinitions
			detect: [ :type | (catalog talentPoolFor: type id) includes: 'wicked' ].
	specs := {{standard id.
				'wicked'.
				20}.
			#('gear.backpack.named.AnarchistsCookbook' 'perfectlyWicked' 27)}.
	self startInventory.
	specs
		do: [ :spec | 
			| id type pool item |
			id := spec second.
			type := catalog typeAt: spec first.
			pool := catalog talentPoolFor: type id.
			item := store
					grantItem: id
					type: type id
					values: (runner
							generationValuesFor: type generationLayout
							layoutBoundary: #maximum)
					from: catalog
					forOwner: id
					using: [ ((pool indexOf: id) - 0.5) / pool size ].
			self assert: item talentIdentifier equals: id.
			item equippedSlotIdentifier: 'Backpack'.
			service replaceReadRows: {item} forOwner: id ].
	service stop.
	service := nil.
	self startInventory.
	specs
		do: [ :spec | 
			| encounter duration |
			self assert: ((catalog talentAt: spec second) parametersForMode: #pvp) isNil.
			encounter := service
					pveGearTalentEncounterFor: spec second
					forVerifiedUser: spec second.
			duration := spec third.
			encounter recordEnemyShotCritical: true at: 0.
			self assert: (encounter totalWeaponDamageBonusAt: 0) equals: 0.
			encounter recordWickedStatusAppliedAt: 1.
			self assert: (encounter totalWeaponDamageBonusAt: 1) closeTo: 0.18.
			self
				assert: (encounter totalWeaponDamageBonusAt: duration + 0.99)
				closeTo: 0.18.
			self assert: (encounter totalWeaponDamageBonusAt: duration + 1) equals: 0.
			encounter recordWickedStatusAppliedAt: duration + 1.
			encounter recordWickedStatusAppliedAt: duration + 2.
			self
				assert: (encounter totalWeaponDamageBonusAt: duration * 2 + 1)
				closeTo: 0.18.
			self assert: (encounter totalWeaponDamageBonusAt: duration * 2 + 2) equals: 0 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testWorkbookBaseWeaponFixedMountsSurviveReload [
	| catalog mods store owner path specs rows report sight |
	catalog := CIGameItemTypes buildCatalog.
	mods := catalog modCatalogue.
	owner := 'base-fixed-mounts'.
	path := (directory / 'base-fixed-mounts.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	specs := #(#('weapon.lmg.StonerLAMG' 'muzzle' stability 0.30 'Weapons!P63' 'attachment.workbook66') #('weapon.lmg.HKGR9' 'optics' criticalHitChance 0.05 'Weapons!P70' 'attachment.lowReflexSight')).
	specs
		do: [ :spec | 
			| item unlock |
			item := store
					grantItem: spec first
					type: spec first
					values: {'weaponDamage' -> 0.10} asDictionary
					from: catalog
					forOwner: owner
					using: [ 0 ].
			self assert: item modSlots size equals: 1.
			unlock := store
					unlockWeaponMod: spec sixth
					from: catalog
					forOwner: owner.
			self
				should: [ store
						installMod: unlock itemIdentifier
						on: spec first
						socket: spec second
						from: catalog
						forOwner: owner ]
				raise: Error ].
	store := CIInventorySnapshotStore at: path.
	rows := store allRowsForOwner: owner.
	report := CIEquipmentModEvaluator new
			evaluateEquipment: (rows
					select: [ :row | row isKindOf: CIInventoryWeaponToolSummary ])
			owned: rows
			catalogue: mods.
	self assertEmpty: report unresolved.
	specs
		do: [ :spec | 
			| item slot effects attachedMod |
			item := rows detect: [ :row | row itemIdentifier = spec first ].
			slot := item modSlots first.
			self assert: slot slotIdentifier equals: spec second.
			self assert: slot isLocked.
			self assertEmpty: (mods compatibleModsFor: spec first socket: spec second).
			attachedMod := mods definitionAt: slot equippedModIdentifier.
			self assert: attachedMod evidence equals: spec fifth.
			effects := report contributionsFor: spec third on: item itemIdentifier.
			self assert: effects size equals: 1.
			self assert: effects first operation equals: #percent.
			self assert: effects first value equals: spec fourth ].
	sight := mods definitionAt: 'attachment.lowReflexSight'.
	self
		assert: (sight
				fitsSocket: (CIItemSocket id: 'optic' interface: #shortOpticsRail)
				on: 'test').
	self
		deny: (sight
				fitsSocket: (CIItemSocket id: 'optic' interface: #longOpticsRail)
				on: 'test').
	self
		deny: (sight
				fitsSocket: (CIItemSocket
						id: 'optic'
						interface: #shortOpticsRail
						fixedMod: 'factory')
				on: 'test')
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testWorkbookBrandThresholdsInBothModesAfterReload [
	| catalog runner store path references slots revisedPvP |
	self timeLimit: 60 seconds.
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	store := CIInventoryReadStore new.
	path := (directory / 'workbook-brands.ston') fullName.
	references := catalog gearFamilyReferences
			select: [ :reference | reference kind = #brand ].
	self assert: references size equals: 37.
	slots := #('Mask' 'Gloves' 'KneePads').
	revisedPvP := (#(#('5.11 Tactical' #(0.1 1 0.4)) #('Badger Tuff' #(0.1 0.12 0.14)) #('Gila Guard' #(0.07 0.3 0.01)) #('Golan Gear Ltd' #(0.3 0.005 1.5)) #('Habsburg Guard' #(0.06 0.1 0.12)) #('Uzina Getica' #(0.07 0.12 0.4)) #('Yaahl Gear' #(0.2 0.08 0.5)) #('Electrique' #(0.06 0.3 0.06)) #('Airaldi Holdings' #(0.06 0.1 0.06)) #('Česká Výroba s.r.o.' #(0.06 0.12 0.4)) #('Grupo Sombra S.A.' #(0.1 0.15 0.14)) #('Overlord Armaments' #(0.08 0.3 0.3)) #('Providence Defense' #(0.06 0.08 0.2)) #('Urban Lookout' #(0.1 0.1 0.3)) #('Zwiadowka Sp. z o.o.' #(0.1 0.14 0.3)))
			collect: [ :spec | spec first -> spec second ]) asDictionary.
	references
		do: [ :reference | 
			| familyId rows |
			familyId := reference runtimeFamilyIdentifier.
			rows := slots
					collect: [ :slot | 
						| type row |
						type := catalog activeDefinitions
								detect: [ :definition | 
									(definition isKindOf: CIWorkbookFamilyGearType)
										and: [ definition gearFamilyIdentifier = familyId
												and: [ definition gearSlotIdentifier = slot ] ] ].
						row := store
								grantItem: type id
								type: type id
								values: (runner
										generationValuesFor: type generationLayout
										layoutBoundary: #maximum)
								from: catalog
								forOwner: familyId
								using: [ 0 ].
						row equippedSlotIdentifier: slot.
						row ].
			(CIInventorySnapshotStore at: path) replaceRows: rows forOwner: familyId ].
	references
		do: [ :reference | 
			| familyId family rows |
			familyId := reference runtimeFamilyIdentifier.
			family := catalog gearFamilyAt: familyId.
			rows := (CIInventorySnapshotStore at: path) allRowsForOwner: familyId.
			self
				assert: (rows collect: #equippedSlotIdentifier) asSet
				equals: slots asSet.
			#(pve pvp)
				do: [ :mode | 
					| keys amounts |
					keys := mode = #pve
							ifTrue: [ #(pveOnePiece pveTwoPiece pveThreePiece) ]
							ifFalse: [ #(pvpOnePiece pvpTwoPiece pvpThreePiece) ].
					amounts := keys
							collect: [ :key | 
								| label value |
								label := (reference valuesFor: key) first.
								value := (label substrings first copyWithoutAll: '%+') asNumber.
								(label includes: $%) ifTrue: [ value / 100.0 ] ifFalse: [ value ] ].
					mode = #pvp
						ifTrue: [ amounts := revisedPvP at: reference name ifAbsent: [ amounts ] ].
					0
						to: 3
						do: [ :count | 
							| activation modifiers |
							activation := (CILoadoutFamilyEvaluator new
									evaluateRows: (rows first: count)
									catalogue: catalog
									mode: mode) detect: [ :each | each family id = familyId ].
							self assert: activation equippedCount equals: count.
							modifiers := activation modifiers.
							self assert: modifiers size equals: count.
							modifiers
								withIndexDo: [ :modifier :i | 
									| expected |
									expected := ((family tiers at: i) modifiersForMode: mode) first.
									self assert: modifier stat equals: expected stat.
									self assert: modifier unit equals: expected unit.
									self assert: modifier magnitude closeTo: (amounts at: i) ].
							(mode = #pvp and: [ count >= 2 and: [ reference name = 'Electrique' ] ])
								ifTrue: [ self assert: modifiers second stat equals: #hazardProtection ] ] ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testWorkbookExpertiseScalesByGradeAndPreservesUnresolvedMappings [
	| catalog variants rules pulse scanner achilles striker artificer assault |
	catalog := CIGameItemTypes buildCatalog.
	variants := catalog gadgetFamilies flatCollect: #variants.
	rules := variants collect: #expertiseRule.
	self assert: rules size equals: 43.
	self deny: (rules includes: nil).
	self assert: (rules count: [ :rule | rule targetTrackLabel isNil ]) equals: 1.
	rules do: [ :rule | self assert: (rule contributionAtGrade: 3) closeTo: 0.03 ].
	pulse := catalog gadgetFamilyNamed: 'Pulse'.
	scanner := (pulse variantNamed: 'Scanner') expertiseRule.
	self assert: scanner targetTrackLabel equals: 'Duration'.
	self assert: scanner evidence equals: 'Skill List!M65'.
	self assert: scanner operation isNil.
	self assert: (scanner contributionAtGrade: 0) equals: 0.
	self should: [ scanner contributionAtGrade: -1 ] raise: Error.
	self should: [ scanner contributionAtGrade: 0.5 ] raise: Error.
	achilles := (pulse variantNamed: 'Achilles') expertiseRule.
	self assert: achilles operation equals: #amplifier.
	self assert: achilles targetTrackLabel isNil.
	assault := ((catalog gadgetFamilyNamed: 'Turret') variantNamed: 'Assault')
			expertiseRule.
	self assert: assault operation equals: #additive.
	self assert: assault targetTrackLabel equals: 'Damage'.
	striker := ((catalog gadgetFamilyNamed: 'Shield') variantNamed: 'Striker')
			expertiseRule.
	self assert: striker targetTrackLabel equals: 'Active / Regeneration'.
	self assert: striker reportedStat equals: 'Regeneration'.
	self assert: striker evidence equals: 'Skill List!M277'.
	self assert: striker operation isNil.
	self assert: (striker contributionAtGrade: 20) closeTo: 0.20.
	artificer := ((catalog gadgetFamilyNamed: 'Hive') variantNamed: 'Artificer')
			expertiseRule.
	self assert: artificer targetTrackLabel equals: 'Buff Amount'
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testWorkbookFactoryAttachmentsAreLockedAndPersist [
	| catalog mods owner path store item reloaded attachment magazine |
	catalog := CIGameItemTypes buildCatalog.
	mods := catalog modCatalogue.
	owner := 'factory-attachment-owner'.
	path := (directory / 'factory.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	self assert: CIWorkbookModData weaponAttachments size equals: 94.
	self assert: CIWorkbookModData gearMods size equals: 11.
	self assert: CIWorkbookModData factoryAttachments size equals: 6.
	self
		assert: (mods definitionAt: 'attachment.workbook72') modelRestriction
		equals: 'Stoner only and Dare Only'.
	item := store
			grantItem: 'chatterbox'
			type: 'weapon.launch.chatterbox'
			values: (Dictionary new
					at: 'weaponDamage' put: 0.1;
					yourself)
			from: catalog
			forOwner: owner.
	self assert: item modSlots size equals: 4.
	self assert: (item modSlots allSatisfy: #isLocked).
	magazine := item modSlots detect: [ :slot | slot slotIdentifier = 'magazine' ].
	attachment := mods definitionAt: magazine equippedModIdentifier.
	self assert: attachment effects first equals: #(magazineCapacity flat 10).
	self assert: attachment evidence equals: 'Weapons Named + Exotics!F130'.
	self
		assertEmpty: (mods compatibleModsFor: 'weapon.launch.chatterbox' socket: 'magazine').
	self
		should: [ store
				unlockWeaponMod: attachment id
				from: catalog
				forOwner: owner ]
		raise: Error.
	self
		should: [ store
				removeModFrom: 'chatterbox'
				socket: 'magazine'
				forOwner: owner ]
		raise: Error.
	reloaded := ((CIInventorySnapshotStore at: path) allRowsForOwner: owner) first.
	self assert: (reloaded modSlots allSatisfy: #isLocked).
	self
		assert: (reloaded modSlots collect: #equippedModIdentifier)
		equals: (item modSlots collect: #equippedModIdentifier).
	store
		replaceRows: {(catalog typeAt: 'weapon.launch.chatterbox')
					inventoryItem: 'legacy'
					values: (Dictionary new
							at: 'weaponDamage' put: 0.1;
							yourself)}
		forOwner: owner.
	store restoreFactoryAttachmentsFrom: catalog.
	reloaded := ((CIInventorySnapshotStore at: path) allRowsForOwner: owner) first.
	self assert: reloaded itemIdentifier equals: 'legacy'.
	self assert: reloaded modSlots size equals: 4.
	self assert: (reloaded modSlots allSatisfy: #isLocked)
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testWorkbookFamiliesRetainModeColumnsMultiCoreAndNamedMembership [
	| catalog references core eclipse gila brand store row values evaluated |
	catalog := CIGameItemTypes buildCatalog.
	references := catalog gearFamilyReferences.
	self
		assert: (references count: [ :reference | reference kind = #brand ])
		equals: 37.
	self
		assert: (references count: [ :reference | reference kind = #gearSet ])
		equals: 28.
	core := catalog gearFamilyReferenceAt: 'Core Strength'.
	self
		assert: (core valuesFor: #coreOrSlotRule)
		equals: #('Weapon Damage' 'Skill Tier' 'Armor').
	self
		assert: (core referencesFor: #coreOrSlotRule)
		equals: #('Gearsets!B12' 'Gearsets!B13' 'Gearsets!B14').
	self assert: core runtimeFamilyIdentifier equals: 'coreStrength'.
	eclipse := catalog gearFamilyReferenceAt: 'Eclipse Protocol'.
	self assert: eclipse runtimeFamilyIdentifier equals: 'eclipseProtocol'.
	self assert: (eclipse referencesFor: #vestTalent) equals: #('Gearsets!F15').
	gila := catalog gearFamilyReferenceAt: 'Gila Guard'.
	self assert: (gila valuesFor: #pveTwoPiece) equals: #('20% Hazard Protection').
	self assert: (gila valuesFor: #pvpTwoPiece) equals: #('15% Hazard Protection').
	brand := catalog gearFamilyAt: gila runtimeFamilyIdentifier.
	self
		assert: (brand tiers second modifiersForMode: #pvp) first magnitude
		equals: 0.30.
	self
		assert: (brand tiers second modifiersForMode: #pvp) first unit
		equals: #fraction.
	store := CIInventoryReadStore new.
	values := Dictionary new
			at: 'core' put: 50000;
			at: 'minor1'
				put: (CIGearAttributeRoll attribute: 'gear.minor.criticalHitChance' value: 0.05);
			at: 'minor2'
				put: (CIGearAttributeRoll attribute: 'gear.minor.criticalHitDamage' value: 0.10);
			yourself.
	row := store
			grantItem: 'courier'
			type: 'gear.backpack.named.TheCourier'
			values: values
			from: catalog
			forOwner: 'owner'.
	row equippedSlotIdentifier: 'Backpack'.
	evaluated := (CILoadoutFamilyEvaluator new
			evaluateRows: {row}
			catalogue: catalog
			mode: #pve)
			detect: [ :activation | activation family manufacturer = 'Habsburg Guard' ].
	self assert: evaluated equippedCount equals: 1.
	self assert: evaluated modifiers first stat equals: #headshotDamage.
	self assert: evaluated modifiers first magnitude equals: 0.13
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testWorkbookFixedMuzzlesPreserveReportedValueAndCarryForwardEvidence [
	| catalog stoner quietRoar qdc bluescreen |
	catalog := CIGameItemTypes buildCatalog.
	stoner := (catalog weaponReferenceAt: 'Weapons!C63') mountLayout.
	quietRoar := (catalog weaponReferenceAt: 'Weapons!C64') mountLayout.
	{stoner.
		quietRoar}
		do: [ :layout | 
			| mount |
			self assert: layout fixedMounts size equals: 1.
			self assert: (layout statusOfSlotKind: #muzzle) equals: #fixed.
			self assert: (layout statusOfSlotKind: #magazine) equals: #unspecified.
			mount := layout fixedMounts first.
			self assert: mount effects equals: #(#(stability percent 0.30)).
			self assert: mount evidence equals: 'Weapons!P63'.
			self assert: mount attachment isNil ].
	self assert: stoner fixedMounts first inheritedEvidence isNil.
	self
		assert: quietRoar fixedMounts first inheritedEvidence
		equals: 'Weapons!P64'.
	qdc := catalog modCatalogue definitionAt: 'attachment.workbook72'.
	self assert: qdc effects equals: #(#(stability percent 0.20)).
	bluescreen := catalog weaponMountLayoutForType: 'weapon.launch.bluescreen'.
	self assertEmpty: bluescreen fixedMounts
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testWorkbookFixedOpticsRetainCatalogLinkAndInheritedRows [
	| catalog gr9 dare cricket scope |
	catalog := CIGameItemTypes buildCatalog.
	gr9 := (catalog weaponReferenceAt: 'Weapons!C70') mountLayout.
	dare := (catalog weaponReferenceAt: 'Weapons!C71') mountLayout.
	cricket := (catalog weaponReferenceAt: 'Weapons!C72') mountLayout.
	{gr9.
		dare.
		cricket}
		do: [ :layout | 
			| mount |
			self assert: (layout statusOfSlotKind: #optics) equals: #fixed.
			mount := layout fixedMounts first.
			self assert: mount effects equals: #(#(criticalHitChance percent 0.05)).
			self assert: mount evidence equals: 'Weapons!P70' ].
	scope := gr9 fixedMounts first attachment.
	self assert: scope id equals: 'attachment.workbook8'.
	self assert: scope kind equals: #factoryAttachment.
	self assert: scope effects equals: gr9 fixedMounts first effects.
	self assert: dare fixedMounts first inheritedEvidence equals: 'Weapons!P71'.
	self assert: cricket fixedMounts first inheritedEvidence equals: 'Weapons!P72'.
	self
		assertEmpty: (catalog weaponReferenceAt: 'Weapons!C158') mountLayout fixedMounts
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testWorkbookGadgetInventoryKeepsIdentityAndUsesEquippedSkillTier [
	| catalog type store path owner gadget gear equipped restored rows graph |
	catalog := self catalogWithPrototypeGearFixtures.
	catalog gadgetFamilies
		do: [ :family | 
			family variants
				do: [ :variant | 
					type := catalog typeAt: (CIWorkbookGadgetData identifierFor: variant).
					self assert: type workbookVariantDefinition identicalTo: variant ] ].
	type := catalog typeAt: 'gadget.workbook.pulse.scanner'.
	self assert: (type baseStats at: 'Effect Radius') equals: 100.
	self
		assert: ((catalog typeAt: 'gadget.pulse.scanner') baseStats at: #scanRadiusMetres)
		equals: 20.
	path := (directory / 'gadget.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	owner := 'workbook-gadget-owner'.
	gadget := store
			grantItem: 'scanner'
			type: type id
			values: Dictionary new
			from: catalog
			forOwner: owner.
	gear := store
			grantItem: 'vest'
			type: 'gear.launch.morrowWorks.chest'
			values: (Dictionary new
					at: 'skillTier' put: 1;
					yourself)
			from: catalog
			forOwner: owner.
	self
		assert: (CIInventoryProfileGraph
				workbookGadgetTierForRows: {gadget.
						gear})
		equals: 0.
	equipped := store
			rowsAfterEquipping: #(#('GadgetLeft' 'scanner') #('Chest' 'vest'))
			forOwner: owner
			outfit: false.
	store replaceRows: equipped forOwner: owner.
	restored := CIInventorySnapshotStore at: path.
	rows := restored allRowsForOwner: owner.
	self assert: rows first definitionIdentifier equals: type id.
	self assert: rows first equippedSlotIdentifier equals: 'GadgetLeft'.
	self
		assert: (CIInventoryProfileGraph workbookGadgetTierForRows: rows)
		equals: 1.
	graph := CIInventoryProfileGraph
			forVerifiedUser: owner
			rows: rows
			savedSets: Dictionary new
			catalog: catalog.
	self assert: ((STON toString: graph) includesSubstring: '9.200 s').
	self assert: ((STON toString: graph) includesSubstring: '100 m')
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testWorkbookGadgetTiersKeepMissingAndOverchargeSeparate [
	| catalog pulse scanner tactician track repair cooldown |
	catalog := CIGameItemTypes buildCatalog.
	self assert: catalog gadgetFamilies size equals: 12.
	self
		assert: (catalog gadgetFamilies sum: [ :family | family variants size ])
		equals: 43.
	self
		assert: (catalog gadgetFamilies
				sum: [ :family | family variants sum: [ :variant | variant tracks size ] ])
		equals: 270.
	pulse := catalog gadgetFamilyNamed: 'Pulse'.
	scanner := pulse variantNamed: 'Scanner'.
	self assert: ((scanner knownStatsAtTier: 0) at: 'Effect Radius') equals: 100.
	self
		assert: (((scanner knownStatsAtTier: 6) at: 'Duration') - 15.2) abs < 0.001.
	self
		assert: ((scanner knownStatsAtTier: #overcharge) at: 'Duration')
		equals: 24.
	self assert: (scanner overchargeEffects first includesSubstring: '15%').
	self assert: (scanner expertiseScaling first includesSubstring: '+1% Duration').
	cooldown := scanner trackNamed: 'Cooldown'.
	self assert: (cooldown rawValueAtTier: 1) equals: '-'.
	self assert: (cooldown magnitudeAtTier: 1) equals: 20.
	tactician := (catalog gadgetFamilyNamed: 'Drone') variantNamed: 'Tactician'.
	track := tactician trackNamed: 'Scan Range'.
	self assert: track unit equals: #metres.
	self assert: track evidence equals: 'Skill List!C260:M260'.
	self assert: (track magnitudeAtTier: 6) equals: 80.
	self assert: (track magnitudeAtTier: #overcharge) equals: 90.
	repair := ((catalog gadgetFamilyNamed: 'Chem Launcher')
			variantNamed: 'Reinforcer') trackNamed: 'Repair Over Time'.
	self assert: (repair rawValueAtTier: 1) isNil.
	self assert: (repair magnitudeAtTier: 1) isNil.
	self should: [ scanner knownStatsAtTier: 7 ] raise: Error
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testWorkbookGadgetUtilityAndOverchargeAfterReload [
	| catalog variants owner path store gadgets gear weapon pool restored tier specs ruleCount |
	self timeLimit: 60 seconds.
	catalog := self catalogWithPrototypeGearFixtures.
	variants := catalog gadgetFamilies flatCollect: #variants.
	self assert: variants size equals: 43.
	owner := 'gadget-tier-sweep'.
	path := (directory / 'gadget-tier-sweep.ston') fullName.
	store := CIInventorySnapshotStore at: path.
	gadgets := variants
			collect: [ :variant | 
				| id |
				id := CIWorkbookGadgetData identifierFor: variant.
				store
					grantItem: id
					type: id
					values: Dictionary new
					from: catalog
					forOwner: owner ].
	gear := self
			gearRowsForFamily: 'morrowWorks'
			slots: #('Mask' 'Chest' 'Backpack' 'Gloves' 'KneePads')
			catalogue: catalog.
	pool := catalog talentPoolFor: 'weapon.assaultRifle.ACR'.
	weapon := store
			grantItem: 'weapon'
			type: 'weapon.assaultRifle.ACR'
			values: {'weaponDamage' -> 0.10} asDictionary
			from: catalog
			forOwner: owner
			using: [ ((pool indexOf: 'futurePerfect') - 0.5) / pool size ].
	weapon equippedSlotIdentifier: 'RangedWeapon'.
	store replaceRows: gadgets , gear , {weapon} forOwner: owner.
	restored := (CIInventorySnapshotStore at: path) allRowsForOwner: owner.
	tier := CIInventoryProfileGraph workbookGadgetTierForRows: restored.
	self assert: tier equals: 5.
	weapon := restored detect: [ :row | row itemIdentifier = 'weapon' ].
	self assert: weapon talentIdentifier equals: 'futurePerfect'.
	specs := #(#('Smart Cover' 'Precision' 'Radius' 6 9 9.6 12) #('Sticky Bomb' 'Burn' 'Burn duration' 4.5 9 9.9 13.5) #('Trap' 'Shock' 'Traps' 6 14 16 18) #('Trap' 'Shrapnel' 'Damage' 663623 995434.5 1061796.8 1327246) #('Decoy' 'Holographic Distraction' 'Duration' 15 26.25 28.5 28.5) #('Turret' 'Sniper' 'Ammo' 3 13 15 18) #('Hive' 'Artificer' 'Skill Refresh' 3 13 15 25) #('Chem Launcher' 'Reinforcer' 'Cloud Duration' 5 5 5 10) #('Firefly' 'Blinder' 'Max Targets' 3 8 9 13) #('Seeker' 'Mender' 'Healing' 17918 35836 39419.6 46586.8) #('Shield' 'Bulwark' 'Active / Regeneration' 79635 159270 175197 477810)).
	ruleCount := 0.
	variants
		do: [ :definition | 
			| id gadget variant encounter snapshots |
			id := CIWorkbookGadgetData identifierFor: definition.
			gadget := restored detect: [ :row | row itemIdentifier = id ].
			variant := (catalog typeAt: gadget definitionIdentifier)
					workbookVariantDefinition.
			self assert: variant identicalTo: definition.
			encounter := CIGadgetEncounter
					variant: variant
					baseTier: tier
					weapon: weapon itemIdentifier
					talent: (catalog talentAt: weapon talentIdentifier).
			self assert: (encounter activeOverchargeRuleAt: 0) isNil.
			snapshots := OrderedCollection with: (encounter statsAt: 0).
			self assert: (encounter recordWeaponKillFrom: 'weapon' at: 0).
			self assert: (encounter effectiveTierAt: 0) equals: 6.
			self assert: (encounter activeOverchargeRuleAt: 0) isNil.
			snapshots add: (encounter statsAt: 0).
			self assert: (encounter recordWeaponKillFrom: 'weapon' at: 1).
			self assert: (encounter effectiveTierAt: 1) equals: #overcharge.
			(encounter activeOverchargeRuleAt: 1)
				ifNotNil: [ ruleCount := ruleCount + 1 ].
			snapshots add: (encounter statsAt: 1).
			self assert: (encounter effectiveTierAt: 16) equals: tier.
			self assert: (encounter activeOverchargeRuleAt: 16) isNil.
			(specs
				select: [ :spec | spec first = variant familyName and: [ spec second = variant name ] ])
				do: [ :spec | 
					self
						assert: ((variant trackNamed: spec third) magnitudeAtTier: 0)
						closeTo: spec fourth.
					snapshots
						withIndexDo: [ :stats :index | self assert: (stats at: spec third) closeTo: (spec at: index + 4) ] ] ].
	self assert: ruleCount equals: 9
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testWorkbookGearsetsActivateAfterReload [
	| catalog runner store path references slots |
	self timeLimit: 60 seconds.
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	store := CIInventoryReadStore new.
	path := (directory / 'workbook-sets.ston') fullName.
	references := catalog gearFamilyReferences
			select: [ :reference | reference kind = #gearSet ].
	self assert: references size equals: 28.
	slots := #('Mask' 'Gloves' 'KneePads' 'Chest' 'Backpack').
	references
		do: [ :reference | 
			| familyId rows |
			familyId := reference runtimeFamilyIdentifier.
			rows := slots
					collect: [ :slot | 
						| type row |
						type := catalog activeDefinitions
								detect: [ :definition | 
									(definition isKindOf: CIWorkbookFamilyGearType)
										and: [ definition gearFamilyIdentifier = familyId
												and: [ definition gearSlotIdentifier = slot ] ] ].
						row := store
								grantItem: type id
								type: type id
								values: (runner
										generationValuesFor: type generationLayout
										layoutBoundary: #maximum)
								from: catalog
								forOwner: familyId
								using: [ 0 ].
						row equippedSlotIdentifier: slot.
						row ].
			(CIInventorySnapshotStore at: path) replaceRows: rows forOwner: familyId ].
	references
		do: [ :reference | 
			| familyId family rows inSlots |
			familyId := reference runtimeFamilyIdentifier.
			family := catalog gearFamilyAt: familyId.
			rows := (CIInventorySnapshotStore at: path) allRowsForOwner: familyId.
			self
				assert: (rows collect: #equippedSlotIdentifier) asSet
				equals: slots asSet.
			inSlots := [ :selectedSlots | 
				(CILoadoutFamilyEvaluator new
					evaluateRows: (rows
							select: [ :row | selectedSlots includes: row equippedSlotIdentifier ])
					catalogue: catalog
					mode: #pve) detect: [ :each | each family id = familyId ] ].
			self assertEmpty: (inSlots value: #('Mask' 'Chest' 'Backpack')) activeTalents.
			#(#('Mask' 'Gloves' 'KneePads' 'Chest') #('Mask' 'Gloves' 'KneePads' 'Backpack') #('Mask' 'Gloves' 'Chest' 'Backpack'))
				withIndexDo: [ :selectedSlots :index | 
					| activation expected |
					activation := inSlots value: selectedSlots.
					expected := OrderedCollection with: family setTalent.
					#('Chest' 'Backpack')
						do: [ :slot | 
							(selectedSlots includes: slot)
								ifTrue: [ expected add: (family upgradeAtSlot: slot) ] ].
					self assert: activation equippedCount equals: 4.
					self assert: activation activeTalents asSet equals: expected asSet.
					activation activeTalents
						do: [ :talent | self assert: (talent parameters at: #requiredPieces) equals: 4 ].
					familyId = 'acesAndEights'
						ifTrue: [ | progress bonus |
							progress := activation
									deadMansHandCardProgressFrom: 3
									onHitWith: #marksmanRifle
									headshot: true.
							self assert: (progress at: #handReady).
							bonus := activation deadMansHandBonusesForRevealedHand: #other.
							self
								assert: (bonus at: #damageAmplification)
								equals: (#(1.0 0.75 1.0) at: index).
							self assert: (bonus at: #amplifiedShots) equals: (#(1 2 2) at: index) ] ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testWorkbookGrenadeProfilesResolveEffectsOnlyForEligibleTargets [
	| catalog effect emp riot fragment cluster |
	catalog := CIGameItemTypes buildCatalog.
	effect := [ :key | (catalog typeAt: 'grenade.specialization.' , key) effectProfile ].
	self
		assert: ((effect value: 'sharpshooter.flashbanggrenade')
				statusesForTargetKind: #ally
				withinAffectedArea: true)
		equals: #(blind).
	self
		assert: ((effect value: 'survivalist.incendiarygrenade')
				statusesForTargetKind: #enemy
				withinAffectedArea: true)
		equals: #(burn).
	emp := effect value: 'technician.empgrenade'.
	self
		assert: (emp statusesForTargetKind: #electricalAbility withinAffectedArea: true)
		equals: #(disrupt).
	self assertEmpty: (emp statusesForTargetKind: #enemy withinAffectedArea: true).
	self
		assertEmpty: (emp statusesForTargetKind: #electricalAbility withinAffectedArea: false).
	self
		assert: (emp statusesForTargetKind: #electricalAbility atDistance: 2) isNil.
	riot := effect value: 'gunner.riotfoamgrenade'.
	self
		assert: (riot statusesForTargetKind: #enemy atDistance: 3)
		equals: #(ensnare).
	self assertEmpty: (riot statusesForTargetKind: #enemy atDistance: 3.01).
	self assertEmpty: (riot statusesForTargetKind: #ally atDistance: 2).
	self assert: (riot radiusEvidence includesSubstring: 'episode-1-patch-notes').
	fragment := effect value: 'demolitionist.fragmentationgrenade'.
	self assert: fragment dealsDamage.
	self
		assert: (fragment statusesForTargetKind: #enemy withinAffectedArea: true)
		equals: #(bleed).
	cluster := effect value: 'firewall.clustergrenade'.
	self assert: cluster delivery equals: #secondaryDetonations.
	self assert: cluster radiusMetres isNil
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testWorkbookLootSourcesKeepUnknownOdds [
	| catalog loot pools entry |
	catalog := CIGameItemTypes buildCatalog.
	loot := catalog lootCatalogue.
	pools := loot poolsForItem: 'weapon.launch.chatterbox'.
	self
		assert: (pools collect: #id)
		equals: #('chatterbox' 'exoticCaches' 'targetedLoot').
	entry := ((loot poolAt: 'exoticCaches')
			entriesForItem: 'weapon.launch.chatterbox') first.
	self assert: entry requirement equals: #blueprintAcquired.
	self assert: entry evidence equals: 'Weapons Named + Exotics!I130'.
	self assert: entry weight isNil.
	self
		should: [ (loot poolAt: 'exoticCaches') selectUsing: 0.5 satisfying: [ :each | true ] ]
		raise: Error
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testWorkbookOverchargeRulesResolveOnlyForDocumentedVariantsAndTier [
	| catalog variants scanner serum |
	catalog := CIGameItemTypes buildCatalog.
	variants := catalog gadgetFamilies flatCollect: #variants.
	self
		assert: (variants
				count: [ :variant | (variant overchargeRuleAtTier: #overcharge) notNil ])
		equals: 9.
	variants
		do: [ :variant | self assert: (variant overchargeRuleAtTier: 6) isNil ].
	scanner := ((catalog gadgetFamilyNamed: 'Pulse') variantNamed: 'Scanner')
			overchargeRuleAtTier: #overcharge.
	self assert: scanner evidence equals: 'Skill List!L65'.
	self
		assert: (scanner damageAmplificationForPulsedTarget: true recipientIsAgentOrAlly: true)
		equals: 0.15.
	self
		assert: (scanner damageAmplificationForPulsedTarget: false recipientIsAgentOrAlly: true)
		equals: 0.
	self
		assert: (scanner damageAmplificationForPulsedTarget: true recipientIsAgentOrAlly: false)
		equals: 0.
	(catalog gadgetFamilyNamed: 'Shield') variants
		do: [ :variant | self assert: (variant overchargeRuleAtTier: #overcharge) shieldIsInvulnerable ].
	serum := ((catalog gadgetFamilyNamed: 'Trap') variantNamed: 'Healing')
			overchargeRuleAtTier: #overcharge.
	self assert: serum statusImmunitySecondsOnTrapContact equals: 10.
	self assert: serum evidence equals: 'Skill List!L49'
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testWorkbookTalentReferencesPreserveScopesAndExecutableLinks [
	| catalog reference repeated |
	catalog := CIGameItemTypes buildCatalog.
	self
		assert: (catalog talentReferences
				count: [ :each | each id beginsWith: 'Weapon Talents!' ])
		equals: 67.
	self
		assert: (catalog talentReferences count: [ :each | each id beginsWith: 'Gear Talents!' ])
		equals: 46.
	reference := (catalog talentReferencesNamed: 'Perfect Optimist') first.
	self assert: reference scope equals: #weapon.
	self assert: reference talentIdentifier equals: 'optimist'.
	self assert: reference perfectTalentIdentifier equals: 'perfectOptimist'.
	self
		assert: ((catalog talentAt: reference perfectTalentIdentifier) parameters
				at: #damagePerStep)
		equals: 0.045.
	self
		assert: (reference evidenceForField: #description)
		equals: 'Weapon Talents!D5'.
	repeated := catalog talentReferencesNamed: 'Back and Forth'.
	self assert: repeated size equals: 6.
	self
		assert: (repeated collect: #scope) asSet
		equals: #(rifle assaultRifle marksmanRifle smg lmg shotgun) asSet.
	reference := catalog talentReferenceAt: 'Gear Talents!D14'.
	self assert: (reference fieldAt: #pvpModifier) notNil.
	self assert: (reference fieldAt: #dzPvpDescription) notNil.
	self
		assert: (reference evidenceForField: #dzPvpDescription)
		equals: 'Gear Talents!K14'.
	reference := catalog talentReferenceAt: 'Gear Talents!D24'.
	self
		assert: ((reference fieldAt: #eligibilityNotes) includesSubstring: 'backpack').
	reference := (catalog talentReferencesNamed: 'Perpetuation') first.
	self assert: reference talentIdentifier equals: 'perpetuation'.
	self
		assert: reference perfectTalentIdentifier
		equals: 'weapon.rifle.named.EverlastingGaze.talent'.
	self
		assert: ((catalog talentAt: reference talentIdentifier) parameters at: #cooldownSeconds)
		equals: 20.
	self
		assert: ((catalog talentAt: reference perfectTalentIdentifier) parameters
				at: #cooldownSeconds)
		equals: 16
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testWorkbookWeaponsGenerateAndReload [
	| catalog refs grouped store snapshot path signature expected restored base named exotic checkedBase |
	catalog := CIGameItemTypes buildCatalog.
	refs := catalog weaponReferences.
	self assert: refs size equals: 457.
	self
		assert: (refs allSatisfy: [ :reference | reference itemDefinitionIdentifier notNil ]).
	grouped := refs groupedBy: #itemDefinitionIdentifier.
	self assert: grouped size equals: 317.
	grouped
		valuesDo: [ :sources | 
			self assert: (sources collect: #weaponClass) asSet size equals: 1.
			self assert: (sources collect: #kind) asSet size equals: sources size ].
	base := catalog typeAt: 'weapon.assaultRifle.AUGA3CQC'.
	self assert: base baseMagazineCapacity equals: 42.
	self assert: base namedReference isNil.
	self denyEmpty: (catalog talentPoolFor: base id).
	named := catalog typeAt: 'weapon.assaultRifle.named.TheArchivist'.
	self assert: named statisticsReference isNil.
	self assert: named baseMagazineCapacity isNil.
	self assert: named optimalRangeMetres isNil.
	self assert: (named namedReference fieldAt: #variant) equals: 'ACR-E'.
	exotic := catalog typeAt: 'weapon.assaultRifle.exotic.EagleBearer'.
	self assert: exotic statisticsReference notNil.
	self assert: exotic namedReference kind equals: #exotic.
	self
		assert: ((exotic magritteDescription children
				detect: [ :each | each label = 'Workbook named or exotic details' ])
				read: exotic)
		identicalTo: exotic namedReference.
	self
		assert: ((exotic statisticsReference magritteDescription children
				detect: [ :each | each label = 'Base magazine size' ])
				read: exotic statisticsReference)
		equals: exotic baseMagazineCapacity.
	signature := [ :item | 
		{item definitionIdentifier.
			item talentIdentifier.
			(item comparisonStats
				collect: [ :stat | 
					{stat statIdentifier.
						stat value} ]) asArray.
			(item modSlots
				collect: [ :slot | 
					{slot slotIdentifier.
						slot equippedModIdentifier.
						slot isLocked} ]) asArray} ].
	store := CIInventoryReadStore new.
	expected := Dictionary new.
	grouped
		keysDo: [ :identifier | 
			| type row |
			type := catalog typeAt: identifier.
			self assert: (type isKindOf: CIWeaponType).
			row := store
					grantItem: identifier
					type: identifier
					values: {'weaponDamage' -> type weaponDamageField min} asDictionary
					from: catalog
					forOwner: 'workbook-weapons'
					using: [ 0 ].
			expected at: identifier put: (signature value: row) ].
	path := (directory / 'workbook-weapons.ston') fullName.
	snapshot := CIInventorySnapshotStore at: path.
	snapshot
		replaceRows: (store allRowsForOwner: 'workbook-weapons')
		forOwner: 'workbook-weapons'.
	restored := (CIInventorySnapshotStore at: path)
			allRowsForOwner: 'workbook-weapons'.
	self assert: restored size equals: 317.
	checkedBase := 0.
	restored
		do: [ :row | 
			| type source stats roll |
			self
				assert: (signature value: row)
				equals: (expected at: row definitionIdentifier).
			type := catalog typeAt: row definitionIdentifier.
			source := (grouped at: row definitionIdentifier)
					detect: [ :reference | reference kind = #statistics ]
					ifNone: [ nil ].
			(source notNil
				and: [ type exoticGenerationPolicy isNil
						and: [ (type isKindOf: CIWorkbookNamedWeaponType)
								ifTrue: [ type namedReference isNil and: [ (type id includesSubstring: '.named.') not ] ]
								ifFalse: [ true ] ] ])
				ifTrue: [ checkedBase := checkedBase + 1.
					stats := ((type inspectorSectionsAtUtilityTier: 0 item: row) first third
							collect: [ :entry | entry first -> entry second ]) asDictionary.
					roll := row comparisonStats
							detect: [ :stat | stat statIdentifier = 'weaponDamage' ].
					self
						assert: (stats at: 'Damage')
						equals: ((source documentedNumberFor: #level40Damage) * (1 + roll value)
								printShowingDecimalPlaces: 1).
					self
						assert: (stats at: 'Fire rate') substrings first asNumber
						equals: (source documentedNumberFor: #rpm).
					self
						assert: type baseMagazineCapacity
						equals: (source documentedNumberFor: #baseMagazine).
					self
						assert: type optimalRangeMetres
						equals: (source documentedNumberFor: #optimalRangeMetres).
					self
						assert: (stats at: 'Reload time') substrings first asNumber
						equals: (source documentedNumberFor: #emptyReloadSeconds).
					self
						assert: (catalog weaponMountLayoutForType: row definitionIdentifier) rawNotation
						equals: (source fieldAt: #socketNotation) ] ].
	self assert: checkedBase equals: 180
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testWyvernAndSystemCorruptionThresholdsAndUpgrades [
	| catalog runner loadout activate wyvern systemCorruption variant |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	wyvern := 'brand.workbook.wyvernwear'.
	systemCorruption := 'systemCorruption'.
	loadout := [ :family :slots | 
		slots
			collect: [ :slot | 
				| type row |
				type := catalog activeDefinitions
						detect: [ :definition | 
							(definition isKindOf: CIWorkbookFamilyGearType)
								and: [ definition gearFamilyIdentifier = family
										and: [ definition gearSlotIdentifier = slot ] ] ].
				row := CIInventoryReadStore new
						grantItem: type id
						type: type id
						values: (runner
								generationValuesFor: type generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'families'
						using: [ 0 ].
				row equippedSlotIdentifier: slot.
				row ] ].
	activate := [ :family :slots :mode | 
		(CILoadoutFamilyEvaluator new
			evaluateRows: (loadout value: family value: slots)
			catalogue: catalog
			mode: mode) detect: [ :activation | activation family id = family ] ].
	#(0 1 2 3)
		do: [ :count | 
			#(pve pvp)
				do: [ :mode | 
					| activation |
					activation := activate
							value: wyvern
							value: (#('Mask' 'Gloves' 'KneePads') first: count)
							value: mode.
					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: ((mode = #pve
								ifTrue: [ mode = #pvp ifTrue: [ #(0.08 0.20 0.45) ] ifFalse: [ #(0.08 0.20 0.45) ] ]
								ifFalse: [ mode = #pvp ifTrue: [ #(0.08 0.20 0.45) ] ifFalse: [ #(0.08 0.20 0.45) ] ])
								first: count) ] ].
	variant := catalog
			typeAt: (catalog namedGearReferenceAt: 'Impetus') itemDefinitionIdentifier.
	self assert: variant gearFamily identicalTo: (catalog gearFamilyAt: wyvern).
	#(#('Mask' 'weaponDamage') #('Chest' 'armor') #('Backpack' 'armor') #('Gloves' 'weaponDamage') #('KneePads' 'armor'))
		do: [ :spec | 
			self
				assert: (loadout value: systemCorruption value: {spec first}) first primaryAttribute
						attributeIdentifier
				equals: spec second ].
	#(1 2 3)
		do: [ :count | 
			| activation |
			activation := activate
					value: systemCorruption
					value: (#('Mask' 'Chest' 'Backpack') first: count)
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: (2 to: count) asArray.
			self assertEmpty: (activation hackstepEffectsSecondsSinceLastUse: nil) ].
	#(#('Mask' 'Gloves' 'KneePads' 'Chest') #('Mask' 'Gloves' 'KneePads' 'Backpack') #('Mask' 'Gloves' 'Chest' 'Backpack'))
		withIndexDo: [ :slots :index | 
			| activation cooldown effects |
			activation := activate
					value: systemCorruption
					value: slots
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: #(2 3 4).
			self
				assert: (activation modifiers collect: #magnitude) asArray
				equals: #(0.15 0.40 0.40).
			cooldown := #(15 20 15) at: index.
			self
				assertEmpty: (activation hackstepEffectsSecondsSinceLastUse: cooldown - 0.01).
			effects := activation hackstepEffectsSecondsSinceLastUse: cooldown.
			self
				assert: effects
				equals: {#replacesArmorKit -> true.
						#instant -> true.
						#unlimitedUses -> true.
						#cooldownSeconds -> cooldown.
						#bonusArmorFraction -> (#(0.50 1 1) at: index).
						#bonusArmorSeconds -> 5.
						#nameplateHiddenSeconds -> 5.
						#armorRepairFraction -> 0.20} asDictionary.
			#(weapon gadget melee grenade)
				do: [ :source | 
					self
						assert: (activation hackstepDamageMultiplierForBonusArmorSteps: 4 damageSource: source)
						closeTo: 1.08.
					self
						assert: (activation hackstepDamageMultiplierForBonusArmorSteps: 20 damageSource: source)
						closeTo: 1.20 ] ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testYaahlAndHotshotThresholdsAndUpgrades [
	| catalog runner loadout activate yaahl hotshot |
	catalog := CIGameItemTypes buildCatalog.
	runner := CIGearCatalogRunner new.
	yaahl := 'brand.workbook.yaahlgear'.
	hotshot := 'hotshot'.
	loadout := [ :family :slots | 
		slots
			collect: [ :slot | 
				| type row |
				type := catalog activeDefinitions
						detect: [ :definition | 
							(definition isKindOf: CIWorkbookFamilyGearType)
								and: [ definition gearFamilyIdentifier = family
										and: [ definition gearSlotIdentifier = slot ] ] ].
				row := CIInventoryReadStore new
						grantItem: type id
						type: type id
						values: (runner
								generationValuesFor: type generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'families'
						using: [ 0 ].
				row equippedSlotIdentifier: slot.
				row ] ].
	activate := [ :family :slots :mode | 
		(CILoadoutFamilyEvaluator new
			evaluateRows: (loadout value: family value: slots)
			catalogue: catalog
			mode: mode) detect: [ :activation | activation family id = family ] ].
	#('The Hollow Man')
		do: [ :name | 
			| type |
			type := catalog
					typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier.
			self assert: type gearFamily identicalTo: (catalog gearFamilyAt: yaahl) ].
	#(0 1 2 3)
		do: [ :count | 
			#(pve pvp)
				do: [ :mode | 
					| activation |
					activation := activate
							value: yaahl
							value: (#('Mask' 'Gloves' 'KneePads') first: count)
							value: mode.
					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: ((mode = #pve ifTrue: [ #(0.10 0.10 0.40) ] ifFalse: [ #(0.20 0.08 0.50) ])
								first: count) ] ].
	#(1 2 3)
		do: [ :count | 
			| activation state |
			activation := activate
					value: hotshot
					value: (#('Mask' 'Chest' 'Backpack') first: count)
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: (2 to: count) asArray.
			state := CIHotshotEncounterState forActivation: activation.
			self
				assertEmpty: (state
						recordMarksmanRifleShotHeadshot: true
						kill: true
						atFullArmor: true) ].
	#(#('Mask' 'Gloves' 'KneePads' 'Chest') #('Mask' 'Gloves' 'KneePads' 'Backpack') #('Mask' 'Gloves' 'Chest' 'Backpack'))
		withIndexDo: [ :slots :index | 
			| activation state cap reward |
			activation := activate
					value: hotshot
					value: slots
					value: #pve.
			self
				assert: (activation activeTiers collect: #pieceCount) asArray
				equals: #(2 3 4).
			self
				assert: (activation modifiers collect: #magnitude) asArray
				equals: #(0.30 0.30 0.30).
			state := CIHotshotEncounterState forActivation: activation.
			cap := #(1 0.50 1) at: index.
			reward := state
					recordMarksmanRifleShotHeadshot: true
					kill: false
					atFullArmor: false.
			self assert: (reward at: #nextHeadshotAmplification) equals: 0.80.
			reward := state
					recordMarksmanRifleShotHeadshot: true
					kill: false
					atFullArmor: false.
			self assert: (reward at: #armorRepairFraction) equals: 0.10.
			reward := state
					recordMarksmanRifleShotHeadshot: true
					kill: false
					atFullArmor: true.
			self assert: (reward at: #refillMagazine).
			self
				assertEmpty: (state
						recordMarksmanRifleShotHeadshot: true
						kill: false
						atFullArmor: true).
			reward := state
					recordMarksmanRifleShotHeadshot: true
					kill: true
					atFullArmor: true.
			self
				assert: reward
				equals: {#nextHeadshotAmplification -> 0.80.
						#bonusArmorFraction -> 0.10.
						#maximumBonusArmorFraction -> cap.
						#refillMagazine -> true} asDictionary.
			self
				assertEmpty: (state
						recordMarksmanRifleShotHeadshot: false
						kill: false
						atFullArmor: true).
			self assert: state headshots equals: (index = 1 ifTrue: [ 0 ] ifFalse: [ 5 ]).
			self
				assertEmpty: (state
						recordMarksmanRifleShotHeadshot: false
						kill: false
						atFullArmor: true).
			self assert: state headshots equals: 0 ]
]

{ #category : 'tests' }
CIThatGameLaunchInventoryTest >> testZwiadowkaThresholdsAndNamedLinks [
	| catalog family runner store evaluator rows |
	catalog := CIGameItemTypes buildCatalog.
	family := catalog
			gearFamilyAt: (CIWorkbookFamilyData brandIdentifierFor: 'Zwiadowka Sp. z o.o.').
	runner := CIGearCatalogRunner new.
	store := CIInventoryReadStore new.
	evaluator := CILoadoutFamilyEvaluator new.
	rows := #('Mask' 'Gloves' 'KneePads')
			collect: [ :slot | 
				| definition row |
				definition := catalog activeDefinitions
						detect: [ :each | 
							(each isKindOf: CIWorkbookFamilyGearType)
								and: [ each gearFamily == family and: [ each gearSlotIdentifier = slot ] ] ].
				row := store
						grantItem: definition id
						type: definition id
						values: (runner
								generationValuesFor: definition generationLayout
								layoutBoundary: #maximum)
						from: catalog
						forOwner: 'zwiadowka'.
				row equippedSlotIdentifier: slot.
				row ].
	#(pve pvp)
		do: [ :mode | 
			(0 to: 3)
				do: [ :count | 
					| activation |
					activation := (evaluator
							evaluateRows: (rows first: count)
							catalogue: catalog
							mode: mode) detect: [ :each | each family == family ].

					self
						assert: (activation activeTiers collect: #pieceCount) asArray
						equals: (1 to: count) asArray.
					self
						assert: (activation modifiers collect: #stat) asArray
						equals: (#(magazineSize rifleDamage weaponHandling) first: count).
					self
						assert: (activation modifiers collect: #magnitude) asArray
						equals: ((mode = #pve ifTrue: [ #(0.15 0.24 0.30) ] ifFalse: [ #(0.10 0.14 0.30) ])
								first: count) ] ].
	#('Bober' 'Eagles Grasp')
		do: [ :name | 
			| variant description |
			variant := catalog
					typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier.
			description := variant magritteDescription children
					detect: [ :each | each label = 'Gear family' ].
			self assert: (description read: variant) identicalTo: family ]
]
