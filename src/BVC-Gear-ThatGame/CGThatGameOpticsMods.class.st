"
Authors ThatGame optics and sight modifications.
"
Class {
	#name : 'CGThatGameOpticsMods',
	#superclass : 'CGThatGameWeaponMods',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'weapon mods' }
CGThatGameOpticsMods >> acogScope4x [
	<modDefinition>
	^ self weaponMod
		type: #unresolvedWeaponMod;
		label: 'Acog Scope (4x)';
		addFixed: #optimalRangeBonus magnitude: 0.5;
		addGameplayRule: #attachmentRangeRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameOpticsMods >> c79Scope34x [
	<modDefinition>
	^ self weaponMod
		type: #unresolvedWeaponMod;
		label: 'C79 Scope (3.4x)';
		addFixed: #criticalHitChance magnitude: 0.05;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameOpticsMods >> cqbssScope8x [
	<modDefinition>
	^ self weaponMod
		type: #unresolvedWeaponMod;
		label: 'CQBSS Scope (8x)';
		addFixed: #headshotDamage magnitude: 0.3;
		addGameplayRule: #attachmentHeadshotDamageRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameOpticsMods >> digitalScope [
	<modDefinition>
	^ self weaponMod
		type: #longOpticsRailMod;
		label: 'Digital Scope';
		requiredSpecialization: #sharpshooter;
		addFixed: #headshotDamage magnitude: 0.45;
		addGameplayRule: #attachmentHeadshotDamageRule;
		addFixed: #criticalHitDamage magnitude: -0.05;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameOpticsMods >> exps3HoloSight [
	<modDefinition>
	^ self weaponMod
		type: #longOrShortOptic;
		label: 'EXPS3 Holo Sight';
		addFixed: #headshotDamage magnitude: 0.1;
		addGameplayRule: #attachmentHeadshotDamageRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameOpticsMods >> holoSight552 [
	<modDefinition>
	^ self weaponMod
		type: #unresolvedWeaponMod;
		label: '552 Holo Sight';
		addFixed: #accuracy magnitude: 0.3;
		addGameplayRule: #attachmentAccuracyRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameOpticsMods >> lowReflexSight [
	<modDefinition>
	^ self weaponMod
		type: #shortOrMicroOptic;
		label: 'Low Reflex Sight';
		addFixed: #headshotDamage magnitude: 0.15;
		addGameplayRule: #attachmentHeadshotDamageRule;
		addFixed: #optimalRangeBonus magnitude: -0.25;
		addGameplayRule: #attachmentRangeRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameOpticsMods >> openIronSights [
	<modDefinition>
	^ self weaponMod
		type: #ironSightsMod;
		label: 'Open Iron Sights';
		addFixed: #accuracy magnitude: 0.3;
		addGameplayRule: #attachmentAccuracyRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameOpticsMods >> proRedDotSight [
	<modDefinition>
	^ self weaponMod
		type: #longOrShortOptic;
		label: 'PRO Red Dot Sight';
		addFixed: #stability magnitude: 0.3;
		addGameplayRule: #attachmentStabilityRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameOpticsMods >> reflexSight [
	<modDefinition>
	^ self weaponMod
		type: #longOrShortOptic;
		label: 'Reflex Sight';
		addFixed: #weaponHandling magnitude: 0.12;
		addGameplayRule: #attachmentWeaponHandlingRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameOpticsMods >> ruggedMiniReflexSight [
	<modDefinition>
	^ self weaponMod
		type: #anyRailOptic;
		label: 'Rugged Mini Reflex Sight';
		addFixed: #criticalHitChance magnitude: 0.05;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameOpticsMods >> russianRedDotSight [
	<modDefinition>
	^ self weaponMod
		type: #longOrShortOptic;
		label: 'Russian Red dot Sight';
		addFixed: #criticalHitDamage magnitude: 0.1;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameOpticsMods >> smallRdsScope [
	<modDefinition>
	^ self weaponMod
		type: #unresolvedWeaponMod;
		label: 'Small RDS Scope';
		addFixed: #stability magnitude: 0.5;
		addGameplayRule: #attachmentStabilityRule;
		addFixed: #accuracy magnitude: -0.2;
		addGameplayRule: #attachmentAccuracyRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameOpticsMods >> streamlinedIronSights [
	<modDefinition>
	^ self weaponMod
		type: #ironSightsMod;
		label: 'Streamlined Iron Sights';
		addFixed: #reloadSpeed magnitude: 0.14;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameOpticsMods >> t2MicroRedDotSight [
	<modDefinition>
	^ self weaponMod
		type: #longOrShortOptic;
		label: 'T2 Micro Red Dot Sight';
		addFixed: #accuracy magnitude: 0.3;
		addGameplayRule: #attachmentAccuracyRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameOpticsMods >> vx1Scope12x [
	<modDefinition>
	^ self weaponMod
		type: #unresolvedWeaponMod;
		label: 'VX1 Scope  (12x)';
		addFixed: #headshotDamage magnitude: 0.35;
		addGameplayRule: #attachmentHeadshotDamageRule;
		addFixed: #reloadSpeed magnitude: -0.1;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameOpticsMods >> weightedIronSights [
	<modDefinition>
	^ self weaponMod
		type: #ironSightsMod;
		label: 'Weighted Iron Sights';
		addFixed: #stability magnitude: 0.3;
		addGameplayRule: #attachmentStabilityRule;
		yourself
]
