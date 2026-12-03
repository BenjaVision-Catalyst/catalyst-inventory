"
Authors ThatGame magazine and feed modifications.
"
Class {
	#name : 'CGTGMagazineMods',
	#superclass : 'CGTGWeaponMods',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'weapon mods' }
CGTGMagazineMods >> balancedSpring556Mag [
	<modDefinition>
	^ self weaponMod
		type: #magazine556Mod;
		label: 'Balanced Spring 5.56 Mag';
		addFixed: #stability magnitude: 0.3;
		addGameplayRule: #attachmentStabilityRule;
		lootFrom: #(lootWhiteHouseStoryProgression);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> calibratedLink [
	<modDefinition>
	^ self weaponMod
		type: #ammunitionBeltMod;
		label: 'Calibrated Link';
		addFixed: #stability magnitude: 0.3;
		addGameplayRule: #attachmentStabilityRule;
		lootFrom: #(lootEastMallSideMissionMissingCuratorsBlueprint);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> compensatedIntegratedSpring [
	<modDefinition>
	^ self weaponMod
		type: #integratedMagazineMod;
		label: 'Compensated Integrated Spring';
		addFixed: #reloadSpeed magnitude: 0.2;
		addGameplayRule: #attachmentReloadSpeedRule;
		lootFrom: #(lootDowntownWestSideMissionWorksiteCommunityBlueprint);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> counterClockwiseTubularSpring [
	<modDefinition>
	^ self weaponMod
		type: #tubularMagazineMod;
		label: 'Counter-Clockwise Tubular Spring';
		addFixed: #headshotDamage magnitude: 0.05;
		addGameplayRule: #attachmentHeadshotDamageRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> extended45AcpMag [
	<modDefinition>
	^ self weaponMod
		type: #magazine45Mod;
		label: 'Extended .45 ACP Mag';
		addFixed: #magazineCapacity magnitude: 15;
		addGameplayRule: #attachmentMagazineCapacityRule;
		lootFrom: #(lootDowntownEastSideMissionAgentEdwardsSupportBlueprint);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> extended9mmMag [
	<modDefinition>
	^ self weaponMod
		type: #magazine9mmMod;
		label: 'Extended 9mm Mag';
		addFixed: #magazineCapacity magnitude: 20;
		addGameplayRule: #attachmentMagazineCapacityRule;
		addFixed: #reloadSpeed magnitude: -0.1;
		addGameplayRule: #attachmentReloadSpeedRule;
		lootFrom: #(lootWestPotomacParkSideMissionMissingCampusPatrolBlueprint);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> extendedPistolMag [
	<modDefinition>
	^ self weaponMod
		type: #pistolMagazineMod;
		label: 'Extended Pistol Mag';
		addFixed: #magazineCapacity magnitude: 11;
		addGameplayRule: #attachmentMagazineCapacityRule;
		lootFrom: #(lootDowntownWestSideMissionBeekeeperJeffBlueprint);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> fieldPistolMag [
	<modDefinition>
	^ self weaponMod
		type: #pistolMagazineMod;
		label: 'Field Pistol Mag';
		addFixed: #optimalRangeBonus magnitude: 0.3;
		addGameplayRule: #attachmentRangeRule;
		lootFrom: #(lootWhiteHouseStoryProgression);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> flexibleTubularSpring [
	<modDefinition>
	^ self weaponMod
		type: #tubularMagazineMod;
		label: 'Flexible tubular Spring';
		addFixed: #reloadSpeed magnitude: 0.2;
		addGameplayRule: #attachmentReloadSpeedRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> forceFeed45AcpMag [
	<modDefinition>
	^ self weaponMod
		type: #magazine45Mod;
		label: 'Force Feed .45 ACP Mag';
		addFixed: #rateOfFireBonus magnitude: 0.05;
		addGameplayRule: #attachmentRateOfFireRule;
		lootFrom: #(lootWestEndSideMissionGarageStashBlueprint);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> hardTubularSpring [
	<modDefinition>
	^ self weaponMod
		type: #tubularMagazineMod;
		label: 'Hard Tubular Spring';
		addFixed: #rateOfFireBonus magnitude: 0.05;
		addGameplayRule: #attachmentRateOfFireRule;
		lootFrom: #(lootSouthwestSideMissionShdTechBeaconBlueprint);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> heavySpring9mmMag [
	<modDefinition>
	^ self weaponMod
		type: #magazine9mmMod;
		label: 'Heavy Spring 9mm Mag';
		addFixed: #criticalHitDamage magnitude: 0.1;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> infantry556Mag [
	<modDefinition>
	^ self weaponMod
		type: #magazine556Mod;
		label: 'Infantry 5.56 Mag';
		requiredSpecialization: #survivalist;
		addFixed: #optimalRangeBonus magnitude: 0.7;
		addGameplayRule: #attachmentRangeRule;
		lootFrom: #(lootSurvivalistSpecializationRewards);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> largePouch [
	<modDefinition>
	^ self weaponMod
		type: #ammunitionBeltMod;
		label: 'Large Pouch';
		addFixed: #magazineCapacity magnitude: 35;
		addGameplayRule: #attachmentMagazineCapacityRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> largePouchGunnerMag [
	<modDefinition>
	^ self weaponMod
		type: #ammunitionBeltMod;
		label: 'Large Pouch (Gunner mag)';
		requiredSpecialization: #gunner;
		addFixed: #magazineCapacity magnitude: 50;
		addGameplayRule: #attachmentMagazineCapacityRule;
		lootFrom: #(lootGunnerSpecializationRewards);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> lightExtended556Mag [
	<modDefinition>
	^ self weaponMod
		type: #magazine556Mod;
		label: 'Light Extended 5.56 Mag';
		addFixed: #magazineCapacity magnitude: 15;
		addGameplayRule: #attachmentMagazineCapacityRule;
		lootFrom: #(lootFederalTriangleSideMissionDepartmentOfJusticeBlueprint);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> lightExtended762Mag [
	<modDefinition>
	^ self weaponMod
		type: #magazine762Mod;
		label: 'Light Extended 7.62 Mag';
		addFixed: #magazineCapacity magnitude: 15;
		addGameplayRule: #attachmentMagazineCapacityRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> lightweightMarksmanMag [
	<modDefinition>
	^ self weaponMod
		type: #marksman762MagazineMod;
		label: 'Lightweight Marksman Mag';
		addFixed: #reloadSpeed magnitude: 0.2;
		addGameplayRule: #attachmentReloadSpeedRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> mendedMarksmanMag [
	<modDefinition>
	^ self weaponMod
		type: #marksman762MagazineMod;
		label: 'Mended Marksman Mag';
		addFixed: #optimalRangeBonus magnitude: 0.5;
		addGameplayRule: #attachmentRangeRule;
		lootFrom: #(lootFederalTriangleSideMissionBureauHeadquartersBlueprint);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> nimbleLinkBelt [
	<modDefinition>
	^ self weaponMod
		type: #ammunitionBeltMod;
		label: 'Nimble Link Belt';
		addFixed: #rateOfFireBonus magnitude: 0.05;
		addGameplayRule: #attachmentRateOfFireRule;
		lootFrom: #(lootFoggyBottomSideMissionNavyHillTransmissionBlueprint);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> nonDisruptiveLink [
	<modDefinition>
	^ self weaponMod
		type: #ammunitionBeltMod;
		label: 'Non-Disruptive Link';
		addFixed: #criticalHitDamage magnitude: 0.1;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> overbalancedIntegratedSpring [
	<modDefinition>
	^ self weaponMod
		type: #integratedMagazineMod;
		label: 'Overbalanced Integrated Spring';
		addFixed: #stability magnitude: 0.3;
		addGameplayRule: #attachmentStabilityRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> oversized45AcpMag [
	<modDefinition>
	^ self weaponMod
		type: #magazine45Mod;
		label: 'Oversized .45 ACP Mag';
		addFixed: #magazineCapacity magnitude: 20;
		addGameplayRule: #attachmentMagazineCapacityRule;
		addFixed: #reloadSpeed magnitude: -0.1;
		addGameplayRule: #attachmentReloadSpeedRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> oversized9mmMag [
	<modDefinition>
	^ self weaponMod
		type: #magazine9mmMod;
		label: 'Oversized 9mm Mag';
		addFixed: #magazineCapacity magnitude: 15;
		addGameplayRule: #attachmentMagazineCapacityRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> policePistolMag [
	<modDefinition>
	^ self weaponMod
		type: #pistolMagazineMod;
		label: 'Police Pistol Mag';
		addFixed: #reloadSpeed magnitude: 0.2;
		addGameplayRule: #attachmentReloadSpeedRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> precision762Mag [
	<modDefinition>
	^ self weaponMod
		type: #magazine762Mod;
		label: 'Precision 7.62 Mag';
		addFixed: #headshotDamage magnitude: 0.1;
		addGameplayRule: #attachmentHeadshotDamageRule;
		lootFrom: #(lootWhiteHouseStoryProgression);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> precisionFeeding45Mag [
	<modDefinition>
	^ self weaponMod
		type: #magazine45Mod;
		label: 'Precision Feeding .45 Mag';
		addFixed: #stability magnitude: 0.3;
		addGameplayRule: #attachmentStabilityRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> segmented9mmMag [
	<modDefinition>
	^ self weaponMod
		type: #magazine9mmMod;
		label: 'Segmented 9mm Mag';
		addFixed: #reloadSpeed magnitude: 0.2;
		addGameplayRule: #attachmentReloadSpeedRule;
		lootFrom: #(lootEastMallSideMissionAgentBrooksSupportBlueprint);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> shortSpring45AcpMag [
	<modDefinition>
	^ self weaponMod
		type: #magazine45Mod;
		label: 'Short Spring .45 ACP Mag';
		addFixed: #reloadSpeed magnitude: 0.2;
		addGameplayRule: #attachmentReloadSpeedRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> speedLoadingRevolverDrum [
	<modDefinition>
	^ self weaponMod
		type: #revolverDrumMod;
		label: 'Speed Loading Revolver Drum';
		addFixed: #reloadSpeed magnitude: 0.2;
		addGameplayRule: #attachmentReloadSpeedRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> stiffIntegratedSpring [
	<modDefinition>
	^ self weaponMod
		type: #integratedMagazineMod;
		label: 'Stiff Integrated Spring';
		addFixed: #weaponDamageBonus magnitude: 0.05;
		addGameplayRule: #weaponDamageBonusRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> sturdyExtended556Mag [
	<modDefinition>
	^ self weaponMod
		type: #magazine556Mod;
		label: 'Sturdy Extended 5.56 Mag';
		addFixed: #magazineCapacity magnitude: 20;
		addGameplayRule: #attachmentMagazineCapacityRule;
		addFixed: #reloadSpeed magnitude: -0.1;
		addGameplayRule: #attachmentReloadSpeedRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> sturdyExtended762Mag [
	<modDefinition>
	^ self weaponMod
		type: #magazine762Mod;
		label: 'Sturdy Extended 7.62 Mag';
		addFixed: #magazineCapacity magnitude: 20;
		addGameplayRule: #attachmentMagazineCapacityRule;
		addFixed: #reloadSpeed magnitude: -0.1;
		addGameplayRule: #attachmentReloadSpeedRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> sturdyMarksmanMag [
	<modDefinition>
	^ self weaponMod
		type: #marksman762MagazineMod;
		label: 'Sturdy Marksman Mag';
		addFixed: #stability magnitude: 0.2;
		addGameplayRule: #attachmentStabilityRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> tactical556Mag [
	<modDefinition>
	^ self weaponMod
		type: #magazine556Mod;
		label: 'Tactical 5.56 Mag';
		addFixed: #criticalHitDamage magnitude: 0.1;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		lootFrom: #(lootWestPotomacParkSideMissionOutcastPropagandaOutpostTheMastCpBlueprint);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> tacticalSmallPouch [
	<modDefinition>
	^ self weaponMod
		type: #ammunitionBeltMod;
		label: 'Tactical Small Pouch';
		addFixed: #reloadSpeed magnitude: 0.2;
		addGameplayRule: #attachmentReloadSpeedRule;
		lootFrom: #(lootWhiteHouseStoryProgression);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> thin762Mag [
	<modDefinition>
	^ self weaponMod
		type: #magazine762Mod;
		label: 'Thin 7.62 Mag';
		addFixed: #reloadSpeed magnitude: 0.2;
		addGameplayRule: #attachmentReloadSpeedRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> tightlyPackedMarksmanMag [
	<modDefinition>
	^ self weaponMod
		type: #marksman762MagazineMod;
		label: 'Tightly Packed Marksman Mag';
		addFixed: #magazineCapacity magnitude: 5;
		addGameplayRule: #attachmentMagazineCapacityRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> underbalancedIntegratedSpring [
	<modDefinition>
	^ self weaponMod
		type: #integratedMagazineMod;
		label: 'Underbalanced Integrated Spring';
		addFixed: #rateOfFireBonus magnitude: 0.05;
		addGameplayRule: #attachmentRateOfFireRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGMagazineMods >> weighted762Mag [
	<modDefinition>
	^ self weaponMod
		type: #magazine762Mod;
		label: 'Weighted 7.62 Mag';
		addFixed: #stability magnitude: 0.2;
		addGameplayRule: #attachmentStabilityRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]
