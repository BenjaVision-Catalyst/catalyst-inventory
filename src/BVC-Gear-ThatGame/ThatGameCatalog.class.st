"
Builds the ThatGame catalog from source using the Gear authoring API and validates it for publication.
"
Class {
	#name : 'ThatGameCatalog',
	#superclass : 'CGCatalog',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'catalog building' }
ThatGameCatalog class >> buildCatalog [
	^ CGCatalogBuilder build: self from: self definitionSources
]

{ #category : 'catalog building' }
ThatGameCatalog class >> definitionSources [
	^ {CGTGAttributes new.
		CGTGSharedDefinitions new.
		CGTGZoneLootSources new.
		CGTGEventLootSources new.
		CGTGMissionLootSources new.
		CGTGBlueprintLootSources new.
		CGTGSignatureWeapons new.
		CGTGSpecializationGrenades new.
		CGTGSharpshooterPerks new.
		CGTGSurvivalistPerks new.
		CGTGTechnicianPerks new.
		CGTGGunnerPerks new.
		CGTGDemolitionistPerks new.
		CGTGFirewallPerks new.
		CGTGUniversalPerks new.
		CGTGSupportGadgets new.
		CGTGLauncherGadgets new.
		CGTGTurretsAndTraps new.
		CGTGSurveillanceGadgets new.
		CGTGMobileGadgets new.
		CGTGShieldGadgets new.
		CGTGGadgetPools new.
		CGTGSpecializationGadgetMods new.
		CGTGDeploymentTalents new.
		CGTGBackpackTalents new.
		CGTGBackpackDamageTalents new.
		CGTGBackpackCombatTalents new.
		CGTGBackpackArmorTalents new.
		CGTGBackpackSupportTalents new.
		CGTGNamedBackpacks new.
		CGTGExoticBackpacks new.
		CGTGExoticBackpackTalents new.
		CGTGExoticBackpackStats new.
		CGTGNamedMasks new.
		CGTGExoticMasks new.
		CGTGExoticMaskTalents new.
		CGTGNamedGloves new.
		CGTGExoticGloves new.
		CGTGExoticGloveTalents new.
		CGTGNamedKneepads new.
		CGTGExoticKneepads new.
		CGTGExoticKneepadTalents new.
		CGTGAcesAndEights new.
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
		CGTGVirtuoso new.
		CGTGNamedKneepadTalents new.
		CGTGNamedWearableStats new.
		CGTGGearStats new.
		CGTGGearMods new.
		CGTGStatusResistance new.
		CGTGBrandGear new.
		CGTGChestTalents new.
		CGTGTriggeredChestTalents new.
		CGTGWeaponAndArmorTalents new.
		CGTGTeamSupportTalents new.
		CGTGConsumableChestTalents new.
		CGTGNamedVests new.
		CGTGExoticChests new.
		CGTGExoticChestTalents new.
		CGTGArmourBrands new.
		CGTGGadgetBrands new.
		CGTGWeaponBrands new.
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
