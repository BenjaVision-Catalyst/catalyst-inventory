"
Authors ThatGame magazine and feed modifications.
"
Class {
	#name : 'CGThatGameMagazineMods',
	#superclass : 'CGThatGameWeaponMods',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> balancedSpring556Mag [
	<modDefinition>
	^ self weaponMod
		type: #magazine556Mod;
		label: 'Balanced Spring 5.56 Mag';
		addFixed: #stability magnitude: 0.3;
		addGameplayRule: #attachmentStabilityRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> calibratedLink [
	<modDefinition>
	^ self weaponMod
		type: #ammunitionBeltMod;
		label: 'Calibrated Link';
		addFixed: #stability magnitude: 0.3;
		addGameplayRule: #attachmentStabilityRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> compensatedIntegratedSpring [
	<modDefinition>
	^ self weaponMod
		type: #integratedMagazineMod;
		label: 'Compensated Integrated Spring';
		addFixed: #reloadSpeed magnitude: 0.2;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> counterClockwiseTubularSpring [
	<modDefinition>
	^ self weaponMod
		type: #tubularMagazineMod;
		label: 'Counter-Clockwise Tubular Spring';
		addFixed: #headshotDamage magnitude: 0.05;
		addGameplayRule: #attachmentHeadshotDamageRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> extended45AcpMag [
	<modDefinition>
	^ self weaponMod
		type: #magazine45Mod;
		label: 'Extended .45 ACP Mag';
		addFixed: #magazineCapacity magnitude: 15;
		addGameplayRule: #attachmentMagazineCapacityRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> extended9mmMag [
	<modDefinition>
	^ self weaponMod
		type: #magazine9mmMod;
		label: 'Extended 9mm Mag';
		addFixed: #magazineCapacity magnitude: 20;
		addGameplayRule: #attachmentMagazineCapacityRule;
		addFixed: #reloadSpeed magnitude: -0.1;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> extendedPistolMag [
	<modDefinition>
	^ self weaponMod
		type: #pistolMagazineMod;
		label: 'Extended Pistol Mag';
		addFixed: #magazineCapacity magnitude: 11;
		addGameplayRule: #attachmentMagazineCapacityRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> fieldPistolMag [
	<modDefinition>
	^ self weaponMod
		type: #pistolMagazineMod;
		label: 'Field Pistol Mag';
		addFixed: #optimalRangeBonus magnitude: 0.3;
		addGameplayRule: #attachmentRangeRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> flexibleTubularSpring [
	<modDefinition>
	^ self weaponMod
		type: #tubularMagazineMod;
		label: 'Flexible tubular Spring';
		addFixed: #reloadSpeed magnitude: 0.2;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> forceFeed45AcpMag [
	<modDefinition>
	^ self weaponMod
		type: #magazine45Mod;
		label: 'Force Feed .45 ACP Mag';
		addFixed: #rateOfFireBonus magnitude: 0.05;
		addGameplayRule: #attachmentRateOfFireRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> hardTubularSpring [
	<modDefinition>
	^ self weaponMod
		type: #tubularMagazineMod;
		label: 'Hard Tubular Spring';
		addFixed: #rateOfFireBonus magnitude: 0.05;
		addGameplayRule: #attachmentRateOfFireRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> heavySpring9mmMag [
	<modDefinition>
	^ self weaponMod
		type: #magazine9mmMod;
		label: 'Heavy Spring 9mm Mag';
		addFixed: #criticalHitDamage magnitude: 0.1;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> infantry556Mag [
	<modDefinition>
	^ self weaponMod
		type: #magazine556Mod;
		label: 'Infantry 5.56 Mag';
		requiredSpecialization: #survivalist;
		addFixed: #optimalRangeBonus magnitude: 0.7;
		addGameplayRule: #attachmentRangeRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> largePouch [
	<modDefinition>
	^ self weaponMod
		type: #ammunitionBeltMod;
		label: 'Large Pouch';
		addFixed: #magazineCapacity magnitude: 35;
		addGameplayRule: #attachmentMagazineCapacityRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> largePouchGunnerMag [
	<modDefinition>
	^ self weaponMod
		type: #ammunitionBeltMod;
		label: 'Large Pouch (Gunner mag)';
		requiredSpecialization: #gunner;
		addFixed: #magazineCapacity magnitude: 50;
		addGameplayRule: #attachmentMagazineCapacityRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> lightExtended556Mag [
	<modDefinition>
	^ self weaponMod
		type: #magazine556Mod;
		label: 'Light Extended 5.56 Mag';
		addFixed: #magazineCapacity magnitude: 15;
		addGameplayRule: #attachmentMagazineCapacityRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> lightExtended762Mag [
	<modDefinition>
	^ self weaponMod
		type: #magazine762Mod;
		label: 'Light Extended 7.62 Mag';
		addFixed: #magazineCapacity magnitude: 15;
		addGameplayRule: #attachmentMagazineCapacityRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> lightweightMarksmanMag [
	<modDefinition>
	^ self weaponMod
		type: #marksman762MagazineMod;
		label: 'Lightweight Marksman Mag';
		addFixed: #reloadSpeed magnitude: 0.2;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> mendedMarksmanMag [
	<modDefinition>
	^ self weaponMod
		type: #marksman762MagazineMod;
		label: 'Mended Marksman Mag';
		addFixed: #optimalRangeBonus magnitude: 0.5;
		addGameplayRule: #attachmentRangeRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> nimbleLinkBelt [
	<modDefinition>
	^ self weaponMod
		type: #ammunitionBeltMod;
		label: 'Nimble Link Belt';
		addFixed: #rateOfFireBonus magnitude: 0.05;
		addGameplayRule: #attachmentRateOfFireRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> nonDisruptiveLink [
	<modDefinition>
	^ self weaponMod
		type: #ammunitionBeltMod;
		label: 'Non-Disruptive Link';
		addFixed: #criticalHitDamage magnitude: 0.1;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> overbalancedIntegratedSpring [
	<modDefinition>
	^ self weaponMod
		type: #integratedMagazineMod;
		label: 'Overbalanced Integrated Spring';
		addFixed: #stability magnitude: 0.3;
		addGameplayRule: #attachmentStabilityRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> oversized45AcpMag [
	<modDefinition>
	^ self weaponMod
		type: #magazine45Mod;
		label: 'Oversized .45 ACP Mag';
		addFixed: #magazineCapacity magnitude: 20;
		addGameplayRule: #attachmentMagazineCapacityRule;
		addFixed: #reloadSpeed magnitude: -0.1;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> oversized9mmMag [
	<modDefinition>
	^ self weaponMod
		type: #magazine9mmMod;
		label: 'Oversized 9mm Mag';
		addFixed: #magazineCapacity magnitude: 15;
		addGameplayRule: #attachmentMagazineCapacityRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> policePistolMag [
	<modDefinition>
	^ self weaponMod
		type: #pistolMagazineMod;
		label: 'Police Pistol Mag';
		addFixed: #reloadSpeed magnitude: 0.2;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> precision762Mag [
	<modDefinition>
	^ self weaponMod
		type: #magazine762Mod;
		label: 'Precision 7.62 Mag';
		addFixed: #headshotDamage magnitude: 0.1;
		addGameplayRule: #attachmentHeadshotDamageRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> precisionFeeding45Mag [
	<modDefinition>
	^ self weaponMod
		type: #magazine45Mod;
		label: 'Precision Feeding .45 Mag';
		addFixed: #stability magnitude: 0.3;
		addGameplayRule: #attachmentStabilityRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> segmented9mmMag [
	<modDefinition>
	^ self weaponMod
		type: #magazine9mmMod;
		label: 'Segmented 9mm Mag';
		addFixed: #reloadSpeed magnitude: 0.2;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> shortSpring45AcpMag [
	<modDefinition>
	^ self weaponMod
		type: #magazine45Mod;
		label: 'Short Spring .45 ACP Mag';
		addFixed: #reloadSpeed magnitude: 0.2;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> speedLoadingRevolverDrum [
	<modDefinition>
	^ self weaponMod
		type: #revolverDrumMod;
		label: 'Speed Loading Revolver Drum';
		addFixed: #reloadSpeed magnitude: 0.2;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> stiffIntegratedSpring [
	<modDefinition>
	^ self weaponMod
		type: #integratedMagazineMod;
		label: 'Stiff Integrated Spring';
		addFixed: #weaponDamageBonus magnitude: 0.05;
		addGameplayRule: #weaponDamageBonusRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> sturdyExtended556Mag [
	<modDefinition>
	^ self weaponMod
		type: #magazine556Mod;
		label: 'Sturdy Extended 5.56 Mag';
		addFixed: #magazineCapacity magnitude: 20;
		addGameplayRule: #attachmentMagazineCapacityRule;
		addFixed: #reloadSpeed magnitude: -0.1;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> sturdyExtended762Mag [
	<modDefinition>
	^ self weaponMod
		type: #magazine762Mod;
		label: 'Sturdy Extended 7.62 Mag';
		addFixed: #magazineCapacity magnitude: 20;
		addGameplayRule: #attachmentMagazineCapacityRule;
		addFixed: #reloadSpeed magnitude: -0.1;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> sturdyMarksmanMag [
	<modDefinition>
	^ self weaponMod
		type: #marksman762MagazineMod;
		label: 'Sturdy Marksman Mag';
		addFixed: #stability magnitude: 0.2;
		addGameplayRule: #attachmentStabilityRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> tactical556Mag [
	<modDefinition>
	^ self weaponMod
		type: #magazine556Mod;
		label: 'Tactical 5.56 Mag';
		addFixed: #criticalHitDamage magnitude: 0.1;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> tacticalSmallPouch [
	<modDefinition>
	^ self weaponMod
		type: #ammunitionBeltMod;
		label: 'Tactical Small Pouch';
		addFixed: #reloadSpeed magnitude: 0.2;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> thin762Mag [
	<modDefinition>
	^ self weaponMod
		type: #magazine762Mod;
		label: 'Thin 7.62 Mag';
		addFixed: #reloadSpeed magnitude: 0.2;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> tightlyPackedMarksmanMag [
	<modDefinition>
	^ self weaponMod
		type: #marksman762MagazineMod;
		label: 'Tightly Packed Marksman Mag';
		addFixed: #magazineCapacity magnitude: 5;
		addGameplayRule: #attachmentMagazineCapacityRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> underbalancedIntegratedSpring [
	<modDefinition>
	^ self weaponMod
		type: #integratedMagazineMod;
		label: 'Underbalanced Integrated Spring';
		addFixed: #rateOfFireBonus magnitude: 0.05;
		addGameplayRule: #attachmentRateOfFireRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMagazineMods >> weighted762Mag [
	<modDefinition>
	^ self weaponMod
		type: #magazine762Mod;
		label: 'Weighted 7.62 Mag';
		addFixed: #stability magnitude: 0.2;
		addGameplayRule: #attachmentStabilityRule;
		yourself
]
