"
Authors ThatGame optics and sight modifications.
"
Class {
	#name : 'CGTGOpticsMods',
	#superclass : 'CGTGWeaponMods',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'weapon mods' }
CGTGOpticsMods >> acogScope4x [
	<modDefinition>
	^ self weaponMod
		type: #unresolvedWeaponMod;
		label: 'Acog Scope (4x)';
		addFixed: #optimalRangeBonus magnitude: 0.5;
		addGameplayRule: #attachmentRangeRule;
		lootFrom: #(lootPerkWeaponModRewards);
		yourself
]

{ #category : 'weapon mods' }
CGTGOpticsMods >> c79Scope34x [
	<modDefinition>
	^ self weaponMod
		type: #unresolvedWeaponMod;
		label: 'C79 Scope (3.4x)';
		addFixed: #criticalHitChance magnitude: 0.05;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		lootFrom: #(lootConstitutionHallSideMissionMissingScavengersBlueprint);
		yourself
]

{ #category : 'weapon mods' }
CGTGOpticsMods >> cqbssScope8x [
	<modDefinition>
	^ self weaponMod
		type: #highMagnificationOpticMod;
		label: 'CQBSS Scope (8x)';
		addFixed: #scopeMagnification magnitude: 8;
		addFixed: #headshotDamage magnitude: 0.3;
		addGameplayRule: #attachmentHeadshotDamageRule;
		lootFrom: #(lootEastMallSideMissionDc62LabQuarantineBlueprint);
		yourself
]

{ #category : 'weapon mods' }
CGTGOpticsMods >> digitalScope [
	<modDefinition>
	^ self weaponMod
		type: #longOpticsRailMod;
		label: 'Digital Scope';
		requiredSpecialization: #sharpshooter;
		addFixed: #headshotDamage magnitude: 0.45;
		addGameplayRule: #attachmentHeadshotDamageRule;
		addFixed: #criticalHitDamage magnitude: -0.05;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		lootFrom: #(lootSharpshooterSpecializationRewards);
		yourself
]

{ #category : 'weapon mods' }
CGTGOpticsMods >> exps3HoloSight [
	<modDefinition>
	^ self weaponMod
		type: #longOrShortOptic;
		label: 'EXPS3 Holo Sight';
		addFixed: #headshotDamage magnitude: 0.1;
		addGameplayRule: #attachmentHeadshotDamageRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGOpticsMods >> holoSight552 [
	<modDefinition>
	^ self weaponMod
		type: #unresolvedWeaponMod;
		label: '552 Holo Sight';
		addFixed: #accuracy magnitude: 0.3;
		addGameplayRule: #attachmentAccuracyRule;
		lootFrom: #(lootJudiciarySquareSideMissionPoliceHeadquartersBlueprint);
		yourself
]

{ #category : 'weapon mods' }
CGTGOpticsMods >> lowReflexSight [
	<modDefinition>
	^ self weaponMod
		type: #shortOrMicroOptic;
		label: 'Low Reflex Sight';
		addFixed: #headshotDamage magnitude: 0.15;
		addGameplayRule: #attachmentHeadshotDamageRule;
		addFixed: #optimalRangeBonus magnitude: -0.25;
		addGameplayRule: #attachmentRangeRule;
		lootFrom: #(lootFoggyBottomSideMissionColumbiaPlazaBroadcastBlueprint);
		yourself
]

{ #category : 'weapon mods' }
CGTGOpticsMods >> openIronSights [
	<modDefinition>
	^ self weaponMod
		type: #ironSightsMod;
		label: 'Open Iron Sights';
		addFixed: #accuracy magnitude: 0.3;
		addGameplayRule: #attachmentAccuracyRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGOpticsMods >> proRedDotSight [
	<modDefinition>
	^ self weaponMod
		type: #longOrShortOptic;
		label: 'PRO Red Dot Sight';
		addFixed: #stability magnitude: 0.3;
		addGameplayRule: #attachmentStabilityRule;
		lootFrom: #(lootConstitutionHallSideMissionOutcastWorkCampBlueprint);
		yourself
]

{ #category : 'weapon mods' }
CGTGOpticsMods >> reflexSight [
	<modDefinition>
	^ self weaponMod
		type: #longOrShortOptic;
		label: 'Reflex Sight';
		addFixed: #weaponHandling magnitude: 0.12;
		addGameplayRule: #attachmentWeaponHandlingRule;
		lootFrom: #(lootTheatreProjectWaterPipelineConstructionBlueprint);
		yourself
]

{ #category : 'weapon mods' }
CGTGOpticsMods >> ruggedMiniReflexSight [
	<modDefinition>
	^ self weaponMod
		type: #anyRailOptic;
		label: 'Rugged Mini Reflex Sight';
		addFixed: #criticalHitChance magnitude: 0.05;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGOpticsMods >> russianRedDotSight [
	<modDefinition>
	^ self weaponMod
		type: #longOrShortOptic;
		label: 'Russian Red dot Sight';
		addFixed: #criticalHitDamage magnitude: 0.1;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGOpticsMods >> smallRdsScope [
	<modDefinition>
	^ self weaponMod
		type: #unresolvedWeaponMod;
		label: 'Small RDS Scope';
		addFixed: #stability magnitude: 0.5;
		addGameplayRule: #attachmentStabilityRule;
		addFixed: #accuracy magnitude: -0.2;
		addGameplayRule: #attachmentAccuracyRule;
		lootFrom: #(lootCampusProjectOutfitRescueTeamBlueprint);
		yourself
]

{ #category : 'weapon mods' }
CGTGOpticsMods >> streamlinedIronSights [
	<modDefinition>
	^ self weaponMod
		type: #ironSightsMod;
		label: 'Streamlined Iron Sights';
		addFixed: #reloadSpeed magnitude: 0.14;
		addGameplayRule: #attachmentReloadSpeedRule;
		lootFrom: #(lootTheatreProjectOutfitHuntingPartyBlueprint);
		yourself
]

{ #category : 'weapon mods' }
CGTGOpticsMods >> t2MicroRedDotSight [
	<modDefinition>
	^ self weaponMod
		type: #longOrShortOptic;
		label: 'T2 Micro Red Dot Sight';
		addFixed: #accuracy magnitude: 0.3;
		addGameplayRule: #attachmentAccuracyRule;
		lootFrom: #(lootWhiteHouseStoryProgression);
		yourself
]

{ #category : 'weapon mods' }
CGTGOpticsMods >> vx1Scope12x [
	<modDefinition>
	^ self weaponMod
		type: #highMagnificationOpticMod;
		label: 'VX1 Scope  (12x)';
		addFixed: #scopeMagnification magnitude: 12;
		addFixed: #headshotDamage magnitude: 0.35;
		addGameplayRule: #attachmentHeadshotDamageRule;
		addFixed: #reloadSpeed magnitude: -0.1;
		addGameplayRule: #attachmentReloadSpeedRule;
		lootFrom: #(lootDefaultWeaponModUnlocks);
		yourself
]

{ #category : 'weapon mods' }
CGTGOpticsMods >> weightedIronSights [
	<modDefinition>
	^ self weaponMod
		type: #ironSightsMod;
		label: 'Weighted Iron Sights';
		addFixed: #stability magnitude: 0.3;
		addGameplayRule: #attachmentStabilityRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]
