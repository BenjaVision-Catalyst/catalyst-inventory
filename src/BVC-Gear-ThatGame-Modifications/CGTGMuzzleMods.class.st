"
Authors ThatGame muzzle modifications.
"
Class {
	#name : 'CGTGMuzzleMods',
	#superclass : 'CGTGWeaponMods',
	#category : 'BVC-Gear-ThatGame-Modifications',
	#package : 'BVC-Gear-ThatGame-Modifications'
}

{ #category : 'weapon mods' }
CGTGMuzzleMods >> compensator45 [
	<modDefinition>
	^ self weaponMod
		type: #muzzle45Mod;
		label: 'Compensator .45';
		addFixed: #stability magnitude: 0.3;
		addGameplayRule: #attachmentStabilityRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGMuzzleMods >> compensator556 [
	<modDefinition>
	^ self weaponMod
		type: #muzzle556Mod;
		label: 'Compensator 5.56';
		addFixed: #stability magnitude: 0.3;
		addGameplayRule: #attachmentStabilityRule;
		lootFrom: #(lootCampusProjectFoodAidOperationBlueprint);
		yourself
]

{ #category : 'weapon mods' }
CGTGMuzzleMods >> compensator762 [
	<modDefinition>
	^ self weaponMod
		type: #muzzle762Mod;
		label: 'Compensator 7.62';
		addFixed: #stability magnitude: 0.3;
		addGameplayRule: #attachmentStabilityRule;
		lootFrom: #(lootWhiteHouseStoryProgression);
		yourself
]

{ #category : 'weapon mods' }
CGTGMuzzleMods >> compensator9mm [
	<modDefinition>
	^ self weaponMod
		type: #muzzle9mmMod;
		label: 'Compensator 9mm';
		addFixed: #stability magnitude: 0.3;
		addGameplayRule: #attachmentStabilityRule;
		lootFrom: #(lootFederalTriangleSideMissionNationalArchivesBlueprint);
		yourself
]

{ #category : 'weapon mods' }
CGTGMuzzleMods >> flashHider45 [
	<modDefinition>
	^ self weaponMod
		type: #muzzle45Mod;
		label: 'Flash Hider .45';
		addFixed: #criticalHitDamage magnitude: 0.1;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGMuzzleMods >> flashHider556 [
	<modDefinition>
	^ self weaponMod
		type: #muzzle556Mod;
		label: 'Flash Hider 5.56';
		addFixed: #criticalHitDamage magnitude: 0.1;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGMuzzleMods >> flashHider762 [
	<modDefinition>
	^ self weaponMod
		type: #muzzle762Mod;
		label: 'Flash Hider 7.62';
		addFixed: #criticalHitDamage magnitude: 0.1;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		lootFrom: #(lootDowntownEastSideMissionEmpireAutumnHotelBlueprint);
		yourself
]

{ #category : 'weapon mods' }
CGTGMuzzleMods >> flashHider9mm [
	<modDefinition>
	^ self weaponMod
		type: #muzzle9mmMod;
		label: 'Flash Hider 9mm';
		addFixed: #criticalHitDamage magnitude: 0.1;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGMuzzleMods >> largeSuppressor556 [
	<modDefinition>
	^ self weaponMod
		type: #muzzle556Mod;
		label: 'Large Suppressor 5.56';
		addFixed: #accuracy magnitude: 0.3;
		addGameplayRule: #attachmentAccuracyRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGMuzzleMods >> largeSuppressor762 [
	<modDefinition>
	^ self weaponMod
		type: #muzzle762Mod;
		label: 'Large Suppressor 7.62';
		addFixed: #accuracy magnitude: 0.3;
		addGameplayRule: #attachmentAccuracyRule;
		lootFrom: #(lootWestEndSideMissionHistoricDistrictAttackBlueprint);
		yourself
]

{ #category : 'weapon mods' }
CGTGMuzzleMods >> loudVentBrake45 [
	<modDefinition>
	^ self weaponMod
		type: #muzzle45Mod;
		label: 'Loud Vent Brake .45';
		addFixed: #optimalRangeBonus magnitude: 0.5;
		addGameplayRule: #attachmentRangeRule;
		lootFrom: #(lootWestMallSideMissionMedicalCampAttackBlueprint);
		yourself
]

{ #category : 'weapon mods' }
CGTGMuzzleMods >> loudVentBrake556 [
	<modDefinition>
	^ self weaponMod
		type: #muzzle556Mod;
		label: 'Loud Vent Brake 5.56';
		addFixed: #optimalRangeBonus magnitude: 0.5;
		addGameplayRule: #attachmentRangeRule;
		lootFrom: #(lootWhiteHouseStoryProgression);
		yourself
]

{ #category : 'weapon mods' }
CGTGMuzzleMods >> loudVentBrake762 [
	<modDefinition>
	^ self weaponMod
		type: #muzzle762Mod;
		label: 'Loud Vent Brake 7.62';
		addFixed: #optimalRangeBonus magnitude: 0.5;
		addGameplayRule: #attachmentRangeRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGMuzzleMods >> loudVentBrake9mm [
	<modDefinition>
	^ self weaponMod
		type: #muzzle9mmMod;
		label: 'Loud Vent Brake 9mm';
		addFixed: #optimalRangeBonus magnitude: 0.5;
		addGameplayRule: #attachmentRangeRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGMuzzleMods >> muzzleBrake45 [
	<modDefinition>
	^ self weaponMod
		type: #muzzle45Mod;
		label: 'Muzzle Brake .45';
		addFixed: #headshotDamage magnitude: 0.1;
		addGameplayRule: #attachmentHeadshotDamageRule;
		lootFrom: #(lootFoggyBottomSideMissionGreenhouseCommunityBlueprint);
		yourself
]

{ #category : 'weapon mods' }
CGTGMuzzleMods >> muzzleBrake556 [
	<modDefinition>
	^ self weaponMod
		type: #muzzle556Mod;
		label: 'Muzzle Brake 5.56';
		addFixed: #criticalHitChance magnitude: 0.05;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		lootFrom: #(lootTheatreProjectReclaimerCrewBlueprint);
		yourself
]

{ #category : 'weapon mods' }
CGTGMuzzleMods >> muzzleBrake762 [
	<modDefinition>
	^ self weaponMod
		type: #muzzle762Mod;
		label: 'Muzzle Brake 7.62';
		addFixed: #criticalHitChance magnitude: 0.05;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGMuzzleMods >> muzzleBrake9mm [
	<modDefinition>
	^ self weaponMod
		type: #muzzle9mmMod;
		label: 'Muzzle Brake 9mm';
		addFixed: #headshotDamage magnitude: 0.1;
		addGameplayRule: #attachmentHeadshotDamageRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGMuzzleMods >> omega556RifleSuppressor [
	<modDefinition>
	^ self weaponMod
		type: #muzzle556Mod;
		label: 'Omega 5.56 Rifle Suppressor';
		addFixed: #stability magnitude: 0.4;
		addGameplayRule: #attachmentStabilityRule;
		addFixed: #optimalRangeBonus magnitude: -0.1;
		addGameplayRule: #attachmentRangeRule;
		lootFrom: #(lootWestEndSideMissionPotomacReliefCampBlueprint);
		yourself
]

{ #category : 'weapon mods' }
CGTGMuzzleMods >> omega762RifleSuppresor [
	<modDefinition>
	^ self weaponMod
		type: #muzzle762Mod;
		label: 'Omega 7.62 Rifle Suppresor';
		addFixed: #stability magnitude: 0.4;
		addGameplayRule: #attachmentStabilityRule;
		addFixed: #optimalRangeBonus magnitude: -0.1;
		addGameplayRule: #attachmentRangeRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGMuzzleMods >> osprey45Suppressor [
	<modDefinition>
	^ self weaponMod
		type: #muzzle45Mod;
		label: 'Osprey 45 Suppressor';
		addFixed: #criticalHitChance magnitude: 0.05;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		lootFrom: #(lootWhiteHouseStoryProgression);
		yourself
]

{ #category : 'weapon mods' }
CGTGMuzzleMods >> osprey9Suppressor [
	<modDefinition>
	^ self weaponMod
		type: #muzzle9mmMod;
		label: 'Osprey 9 Suppressor';
		addFixed: #criticalHitChance magnitude: 0.05;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		lootFrom: #(lootJudiciarySquareSideMissionMissingWireScavengersBlueprint);
		yourself
]

{ #category : 'weapon mods' }
CGTGMuzzleMods >> qdcSoundSuppressor [
	<modDefinition>
	^ self weaponMod
		type: #unresolvedWeaponMod;
		label: 'QDC Sound Suppressor';
		addFixed: #stability magnitude: 0.2;
		addGameplayRule: #attachmentStabilityRule;
		yourself
]

{ #category : 'weapon mods' }
CGTGMuzzleMods >> smallSuppressor45 [
	<modDefinition>
	^ self weaponMod
		type: #muzzle45Mod;
		label: 'Small Suppressor .45';
		addFixed: #accuracy magnitude: 0.3;
		addGameplayRule: #attachmentAccuracyRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGMuzzleMods >> smallSuppressor9mm [
	<modDefinition>
	^ self weaponMod
		type: #muzzle9mmMod;
		label: 'Small Suppressor 9mm';
		addFixed: #accuracy magnitude: 0.3;
		addGameplayRule: #attachmentAccuracyRule;
		lootFrom: #(lootWhiteHouseStoryProgression);
		yourself
]
