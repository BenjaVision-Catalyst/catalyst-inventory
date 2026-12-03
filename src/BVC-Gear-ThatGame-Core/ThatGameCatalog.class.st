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
	^ CGCatalogBuilder build: self from: self definitionSources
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
		CGTGExoticPistolTalents new}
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
				collect: [ :talent | 'Specify the comment for talent ' , talent label asString ]))
		asSortedCollection asArray
]
