"
Builds the ThatGame catalog from source using the Gear authoring API and validates it for publication.
"
Class {
	#name : 'ThatGameCatalog',
	#superclass : 'CGCatalog',
	#category : 'BVC-Gear-ThatGame-Core',
	#package : 'BVC-Gear-ThatGame-Core'
}

{ #category : 'catalog building' }
ThatGameCatalog class >> brandSetSources [
	^ {CGTGLengmo new.
		CGTGYaahlGear new.
		CGTGHabsburgGuard new.
		CGTGUzinaGetica new.
		CGTGGolanGear new.
		CGTGTactical511 new.
		CGTGGilaGuard new.
		CGTGBadgerTuff new.
		CGTGPalisadeSteelworks new.
		CGTGBrazosDeArcabuz new.
		CGTGBelstoneArmory new.
		CGTGShinyMonkey new.
		CGTGChinaLight new.
		CGTGHanaU new.
		CGTGWyvernWear new.
		CGTGEdelweiss new.
		CGTGMurakamiIndustries new.
		CGTGAlpsSummit new.
		CGTGElectrique new.
		CGTGRichterKaiser new.
		CGTGEmpressInternational new.
		CGTGFenrisGroup new.
		CGTGOverlordArmaments new.
		CGTGSokolovConcern new.
		CGTGZwiadowka new.
		CGTGAiraldiHoldings new.
		CGTGDouglasHarding new.
		CGTGLegatus new.
		CGTGRoyalWorks new.
		CGTGWalkerHarris new.
		CGTGCeskaVyroba new.
		CGTGImminenceArmaments new.
		CGTGProvidenceDefense new.
		CGTGUrbanLookout new.
		CGTGGrupoSombra new.
		CGTGPetrovDefense new.
		CGTGUnitAlloys new}
]

{ #category : 'catalog building' }
ThatGameCatalog class >> buildCatalog [
	| catalog |
	catalog := CGCatalogBuilder build: self from: self definitionSources.
	catalog configureWearableProgression.
	catalog configureWeaponProgressionPool.
	catalog configureWearableArmorProfiles.
	catalog configureDamageFalloff.
	catalog configureWeaponHandling.
	^ catalog validate
]

{ #category : 'catalog building' }
ThatGameCatalog class >> classifiedSetSources [
	^ {CGTGAcesAndEights new.
		CGTGAegis new.
		CGTGBreakingPoint new.
		CGTGCavalier new.
		CGTGConcentratedCompany new.
		CGTGCoreStrength new.
		CGTGEclipseProtocol new.
		CGTGEmberEngine new.
		CGTGFoundryBulwark new.
		CGTGFutureInitiative new.
		CGTGHardWired new.
		CGTGHeartbreaker new.
		CGTGHotshot new.
		CGTGHuntersFury new.
		CGTGMeasuredAssembly new.
		CGTGNegotiatorsDilemma new.
		CGTGOngoingDirective new.
		CGTGOrtizExuro new.
		CGTGOrtizReficere new.
		CGTGRefactor new.
		CGTGRigger new.
		CGTGStrikersBattlegear new.
		CGTGSystemCorruption new.
		CGTGTippingScales new.
		CGTGTipOfTheSpear new.
		CGTGTruePatriot new.
		CGTGUmbraInitiative new.
		CGTGVirtuoso new}
]

{ #category : 'catalog building' }
ThatGameCatalog class >> definitionSources [
	^ self sharedDefinitionSources , self brandSetSources
		, self classifiedSetSources , self specializationSources
		, self equipmentSources
]

{ #category : 'loot' }
ThatGameCatalog class >> drawProgressionWearableFrom: aRelease endgame: isEndgame using: aRandom requests: someRequests [
	^ aRelease
		drawWearableFromPool: aRelease catalog progressionWearablePool
		atNormalizedLevel: (self rollWearableLevelForEndgame: isEndgame using: aRandom)
		fixedTier: nil
		using: aRandom
		requests: someRequests
		blueprints: #()
]

{ #category : 'catalog building' }
ThatGameCatalog class >> equipmentSources [
	^ {CGTGSupportGadgets new.
		CGTGLauncherGadgets new.
		CGTGTurretsAndTraps new.
		CGTGSurveillanceGadgets new.
		CGTGMobileGadgets new.
		CGTGShieldGadgets new.
		CGTGGadgetPools new.
		CGTGSpecializationGadgetMods new.
		CGTGDeploymentTalents new.
		CGTGExoticBackpacks new.
		CGTGExoticBackpackTalents new.
		CGTGExoticBackpackStats new.
		CGTGExoticMasks new.
		CGTGExoticMaskTalents new.
		CGTGExoticGloves new.
		CGTGExoticGloveTalents new.
		CGTGExoticKneepads new.
		CGTGExoticKneepadTalents new.
		CGTGNamedWearableStats new.
		CGTGExoticChests new.
		CGTGExoticChestTalents new.
		CGTGAssaultRifles new.
		CGTGNamedAssaultRifles new.
		CGTGExoticAssaultRifles new.
		CGTGExoticAssaultRifleMods new.
		CGTGExoticAssaultRifleTalents new.
		CGTGLightMachineGuns new.
		CGTGNamedLightMachineGuns new.
		CGTGExoticLightMachineGuns new.
		CGTGExoticLightMachineGunMods new.
		CGTGExoticLightMachineGunTalents new.
		CGTGSubmachineGuns new.
		CGTGNamedSubmachineGuns new.
		CGTGExoticSubmachineGuns new.
		CGTGExoticSubmachineGunMods new.
		CGTGExoticSubmachineGunTalents new.
		CGTGShotguns new.
		CGTGNamedShotguns new.
		CGTGExoticShotguns new.
		CGTGExoticShotgunMods new.
		CGTGExoticShotgunTalents new.
		CGTGRifles new.
		CGTGNamedRifles new.
		CGTGExoticRifles new.
		CGTGExoticRifleMods new.
		CGTGExoticRifleTalents new.
		CGTGMarksmanRifles new.
		CGTGNamedMarksmanRifles new.
		CGTGExoticMarksmanRifles new.
		CGTGExoticMarksmanRifleMods new.
		CGTGExoticMarksmanRifleTalents new.
		CGTGPistols new.
		CGTGNamedPistols new.
		CGTGExoticPistols new.
		CGTGExoticPistolMods new.
		CGTGExoticPistolTalents new.
		CGTGMiningTools new.
		CGTGBuildingTools new}
]

{ #category : 'loot' }
ThatGameCatalog class >> rollWearableLevelForEndgame: isEndgame using: aRandom [
	isEndgame ifFalse: [ ^ 1 - (1 - aRandom next raisedTo: 4) ].
	aRandom next < 0.05 ifTrue: [ ^ 1 ].
	^ aRandom next raisedTo: 1 / 8
]

{ #category : 'catalog building' }
ThatGameCatalog class >> sharedDefinitionSources [
	^ {CGTGAttributes new.
		CGTGSharedDefinitions new.
		CGTGZoneLootSources new.
		CGTGEventLootSources new.
		CGTGMissionLootSources new.
		CGTGBlueprintLootSources new.
		CGTGSignatureWeapons new.
		CGTGSpecializationGrenades new.
		CGTGUniversalPerks new.
		CGTGBackpackTalents new.
		CGTGBackpackDamageTalents new.
		CGTGBackpackCombatTalents new.
		CGTGBackpackArmorTalents new.
		CGTGBackpackSupportTalents new.
		CGTGGearStats new.
		CGTGGearMods new.
		CGTGStatusResistance new.
		CGTGBrandGear new.
		CGTGChestTalents new.
		CGTGTriggeredChestTalents new.
		CGTGWeaponAndArmorTalents new.
		CGTGTeamSupportTalents new.
		CGTGConsumableChestTalents new.
		CGTGWeaponModTypes new.
		CGTGWeaponModStats new.
		CGTGOpticsMods new.
		CGTGMagazineMods new.
		CGTGMuzzleMods new.
		CGTGUnderbarrelMods new.
		CGTGWeaponGadgetMods new.
		CGTGBallisticTalents new.
		CGTGHandlingTalents new.
		CGTGWeaponTalentPools new.
		CGTGTimedWeaponTalents new.
		CGTGStackingWeaponTalents new.
		CGTGStatusWeaponTalents new.
		CGTGHeadshotGadgetTalents new.
		CGTGInSyncTalents new.
		CGTGStreamlineTalents new.
		CGTGMeasuredTalents new.
		CGTGStrainedTalents new.
		CGTGStabilizeTalents new.
		CGTGSteadyHandedTalents new.
		CGTGPummelTalents new.
		CGTGOverflowingTalents new.
		CGTGFrenzyTalents new.
		CGTGFastHandsTalents new.
		CGTGConditionalHitTalents new.
		CGTGWeaponDefeatTalents new.
		CGTGWeaponSwapTalents new.
		CGTGHeadshotResolutionTalents new.
		CGTGShotDamageTalents new.
		CGTGStatusApplicationTalents new.
		CGTGSupportWeaponTalents new}
]

{ #category : 'catalog building' }
ThatGameCatalog class >> specializationSources [
	^ {CGTGSharpshooterPerks new.
		CGTGSurvivalistPerks new.
		CGTGTechnicianPerks new.
		CGTGGunnerPerks new.
		CGTGDemolitionistPerks new.
		CGTGFirewallPerks new.
		CGTGDemolitionistEquipment new.
		CGTGFirewallEquipment new.
		CGTGGunnerEquipment new.
		CGTGSharpshooterEquipment new.
		CGTGSurvivalistEquipment new.
		CGTGTechnicianEquipment new}
]

{ #category : 'authoring' }
ThatGameCatalog >> configureDamageFalloff [
	| rangeRule pellet short general precision |
	rangeRule := self
			statRuleFor: (self named: 'Optimal Range' among: self attributes).
	pellet := CGDamageFalloffCurve
			relative: #(#(0 1) #(1 1) #(1.6 0.55) #(2.5 0.30) #(3.5 0.30)).
	short := CGDamageFalloffCurve
			relative: #(#(0 1) #(1 1) #(1.8 0.64) #(2.8 0.44) #(3.6 0.44)).
	general := CGDamageFalloffCurve
			relative: #(#(0 1) #(1 1) #(2 0.74) #(3 0.55) #(4 0.55)).
	precision := CGDamageFalloffCurve
			relative: #(#(0 1) #(1 1) #(2.2 0.86) #(3.2 0.70) #(4 0.70)).
	#('Shotgun' 'Auxiliary Shotgun')
		do: [ :name |
			(self named: name among: self itemTypes)
				damageFalloff: pellet optimalRangeRule: rangeRule;
				damageFalloff: general forAmmunitionProfile: #slug ].
	#('Pistol' 'Submachine Gun')
		do: [ :name |
			(self named: name among: self itemTypes)
				damageFalloff: short
				optimalRangeRule: rangeRule ].
	#('Assault Rifle' 'Light Machine Gun')
		do: [ :name |
			(self named: name among: self itemTypes)
				damageFalloff: general
				optimalRangeRule: rangeRule ].
	#('Rifle' 'Marksman Rifle')
		do: [ :name |
			(self named: name among: self itemTypes)
				damageFalloff: precision
				optimalRangeRule: rangeRule ].
	(self named: 'The Sheriff' among: self items)
		damageFalloffOverride: CGDamageFalloffCurve fullDamage
]

{ #category : 'authoring' }
ThatGameCatalog >> configureWeaponHandling [
	| tuning ratings rules weapons |
	tuning := CGTGWeaponHandlingTuning new.
	tuning configureAimProfilesIn: self.
	ratings := tuning ratingsByWeaponName.
	rules := #('Accuracy' 'Stability' 'Weapon Handling')
			collect: [ :label | self statRuleFor: (self named: label among: self attributes) ].
	tuning archetypeDefaults
		do: [ :entry |
			(self named: entry first among: self itemTypes)
				defaultHandling: (CGWeaponHandling accuracy: entry second / 100 stability: entry third / 100)
				rules: rules ].
	weapons := self items select: #isWeapon.
	weapons
		do: [ :weapon |
			weapon baseHandling
				ifNil: [ self error: 'Missing weapon archetype handling: ' , weapon label ].
			(ratings removeKey: weapon label ifAbsent: [ nil ])
				ifNotNil: [ :rating |
					weapon
						baseAccuracy: rating accuracy;
						baseStability: rating stability ] ].
	ratings
		ifNotEmpty: [ self
				error: 'Unknown weapon handling entries: '
						, ratings keys asSortedCollection asArray printString ]
]

{ #category : 'authoring' }
ThatGameCatalog >> configureWeaponProgressionPool [
	| pool |
	pool := CGItemPool new
			label: 'Weapon Progression';
			yourself.
	self items
		do: [ :definition |
			(definition isWeapon
				and: [ (definition isKindOf: CGSignatureWeapon) not
						and: [ definition allowsTier: CGItemTier standard ] ])
				ifTrue: [ pool add: definition ] ].
	self registerPool: pool
]

{ #category : 'authoring' }
ThatGameCatalog >> configureWearableArmorProfiles [
	#(#(105 'Uzina Getica' 'Golan Gear Ltd' '5.11 Tactical' 'Gila Guard' 'Belstone Armory' 'Aegis' 'Foundry Bulwark') #(102.5 'Yaahl Gear' 'Badger Tuff' 'Palisade Steelworks' 'Cavalier') #(95 'Fenris Group AB' 'Overlord Armaments' 'Sokolov Concern' 'Zwiadowka Sp. z o.o.' 'Airaldi Holdings' 'Legatus S.p.A' 'Royal Works' 'Walker, Harris & Co.' 'Providence Defense' 'Grupo Sombra S.A.' 'Petrov Defense Group' 'Unit Alloys' 'Aces & Eights' 'Breaking Point' 'Concentrated Company' 'Hotshot' 'Negotiator''s Dilemma' 'Striker''s Battlegear' 'Tipping Scales' 'Tip of the Spear' 'Virtuoso'))
		do: [ :profile |
			profile allButFirst
				do: [ :name | (self named: name among: self itemSets) baseArmorMultiplier: profile first / 100 ] ]
]

{ #category : 'authoring' }
ThatGameCatalog >> configureWearableProgression [
	| armor pool |
	armor := self named: 'Armour' among: self attributes.
	#(#('Mask' 96688) #('Backpack' 157553) #('Chest' 190206) #('Gloves' 96688) #('Kneepads' 118879))
		do: [ :slot |
			(self named: slot first among: self itemTypes)
				wearableProgression: (CGWearableProgression
						maximumArmor: slot second
						attribute: armor
						minimumFraction: 0.10
						curvature: 9
						tierCutoffs: CGItemTier progressionCutoffs) ].
	pool := CGLootPool new
			label: 'Wearable Progression';
			sourceKind: #progression;
			yourself.
	self items
		do: [ :definition |
			(definition isGear and: [ definition allowsTier: CGItemTier standard ])
				ifTrue: [ pool add: definition ] ].
	self registerPool: pool
]

{ #category : 'accessing' }
ThatGameCatalog >> progressionWeaponPool [
	^ self named: 'Weapon Progression' among: self pools
]

{ #category : 'accessing' }
ThatGameCatalog >> progressionWearablePool [
	^ self named: 'Wearable Progression' among: self lootPools
]

{ #category : 'catalog publishing' }
ThatGameCatalog >> sealForRelease [
	self isCatalogSealed ifFalse: [ self validate ].
	^ super sealForRelease
]

{ #category : 'catalog validation' }
ThatGameCatalog >> validationErrors [
	| missingComments |
	missingComments := self talents
			select: [ :talent | talent comment trimBoth isEmpty ].
	^ (super validationErrors
		, (missingComments
				collect: [ :talent | 'Specify the comment for talent ' , talent label asString ])
		, self wearableArmorProfileValidationErrors) asSortedCollection asArray
]

{ #category : 'validation' }
ThatGameCatalog >> wearableArmorProfileValidationErrors [
	^ (self items
		select: [ :item | item isGear and: [ (item baseArmorMultiplier between: 0.95 and: 1.05) not ] ])
		collect: [ :item | 'Base armor multiplier outside the ThatGame range for ' , item label asString ]
]
