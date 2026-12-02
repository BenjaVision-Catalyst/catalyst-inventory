"
Authors ThatGame muzzle modifications.
"
Class {
	#name : 'CGThatGameMuzzleMods',
	#superclass : 'CGThatGameWeaponMods',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'weapon mods' }
CGThatGameMuzzleMods >> compensator45 [
	<modDefinition>
	^ self weaponMod
		type: #muzzle45Mod;
		label: 'Compensator .45';
		addFixed: #stability magnitude: 0.3;
		addGameplayRule: #attachmentStabilityRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMuzzleMods >> compensator556 [
	<modDefinition>
	^ self weaponMod
		type: #muzzle556Mod;
		label: 'Compensator 5.56';
		addFixed: #stability magnitude: 0.3;
		addGameplayRule: #attachmentStabilityRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMuzzleMods >> compensator762 [
	<modDefinition>
	^ self weaponMod
		type: #muzzle762Mod;
		label: 'Compensator 7.62';
		addFixed: #stability magnitude: 0.3;
		addGameplayRule: #attachmentStabilityRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMuzzleMods >> compensator9mm [
	<modDefinition>
	^ self weaponMod
		type: #muzzle9mmMod;
		label: 'Compensator 9mm';
		addFixed: #stability magnitude: 0.3;
		addGameplayRule: #attachmentStabilityRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMuzzleMods >> flashHider45 [
	<modDefinition>
	^ self weaponMod
		type: #muzzle45Mod;
		label: 'Flash Hider .45';
		addFixed: #criticalHitDamage magnitude: 0.1;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMuzzleMods >> flashHider556 [
	<modDefinition>
	^ self weaponMod
		type: #muzzle556Mod;
		label: 'Flash Hider 5.56';
		addFixed: #criticalHitDamage magnitude: 0.1;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMuzzleMods >> flashHider762 [
	<modDefinition>
	^ self weaponMod
		type: #muzzle762Mod;
		label: 'Flash Hider 7.62';
		addFixed: #criticalHitDamage magnitude: 0.1;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMuzzleMods >> flashHider9mm [
	<modDefinition>
	^ self weaponMod
		type: #muzzle9mmMod;
		label: 'Flash Hider 9mm';
		addFixed: #criticalHitDamage magnitude: 0.1;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMuzzleMods >> largeSuppressor556 [
	<modDefinition>
	^ self weaponMod
		type: #muzzle556Mod;
		label: 'Large Suppressor 5.56';
		addFixed: #accuracy magnitude: 0.3;
		addGameplayRule: #attachmentAccuracyRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMuzzleMods >> largeSuppressor762 [
	<modDefinition>
	^ self weaponMod
		type: #muzzle762Mod;
		label: 'Large Suppressor 7.62';
		addFixed: #accuracy magnitude: 0.3;
		addGameplayRule: #attachmentAccuracyRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMuzzleMods >> loudVentBrake45 [
	<modDefinition>
	^ self weaponMod
		type: #muzzle45Mod;
		label: 'Loud Vent Brake .45';
		addFixed: #optimalRangeBonus magnitude: 0.5;
		addGameplayRule: #attachmentRangeRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMuzzleMods >> loudVentBrake556 [
	<modDefinition>
	^ self weaponMod
		type: #muzzle556Mod;
		label: 'Loud Vent Brake 5.56';
		addFixed: #optimalRangeBonus magnitude: 0.5;
		addGameplayRule: #attachmentRangeRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMuzzleMods >> loudVentBrake762 [
	<modDefinition>
	^ self weaponMod
		type: #muzzle762Mod;
		label: 'Loud Vent Brake 7.62';
		addFixed: #optimalRangeBonus magnitude: 0.5;
		addGameplayRule: #attachmentRangeRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMuzzleMods >> loudVentBrake9mm [
	<modDefinition>
	^ self weaponMod
		type: #muzzle9mmMod;
		label: 'Loud Vent Brake 9mm';
		addFixed: #optimalRangeBonus magnitude: 0.5;
		addGameplayRule: #attachmentRangeRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMuzzleMods >> muzzleBrake45 [
	<modDefinition>
	^ self weaponMod
		type: #muzzle45Mod;
		label: 'Muzzle Brake .45';
		addFixed: #headshotDamage magnitude: 0.1;
		addGameplayRule: #attachmentHeadshotDamageRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMuzzleMods >> muzzleBrake556 [
	<modDefinition>
	^ self weaponMod
		type: #muzzle556Mod;
		label: 'Muzzle Brake 5.56';
		addFixed: #criticalHitChance magnitude: 0.05;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMuzzleMods >> muzzleBrake762 [
	<modDefinition>
	^ self weaponMod
		type: #muzzle762Mod;
		label: 'Muzzle Brake 7.62';
		addFixed: #criticalHitChance magnitude: 0.05;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMuzzleMods >> muzzleBrake9mm [
	<modDefinition>
	^ self weaponMod
		type: #muzzle9mmMod;
		label: 'Muzzle Brake 9mm';
		addFixed: #headshotDamage magnitude: 0.1;
		addGameplayRule: #attachmentHeadshotDamageRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMuzzleMods >> omega556RifleSuppressor [
	<modDefinition>
	^ self weaponMod
		type: #muzzle556Mod;
		label: 'Omega 5.56 Rifle Suppressor';
		addFixed: #stability magnitude: 0.4;
		addGameplayRule: #attachmentStabilityRule;
		addFixed: #optimalRangeBonus magnitude: -0.1;
		addGameplayRule: #attachmentRangeRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMuzzleMods >> omega762RifleSuppresor [
	<modDefinition>
	^ self weaponMod
		type: #muzzle762Mod;
		label: 'Omega 7.62 Rifle Suppresor';
		addFixed: #stability magnitude: 0.4;
		addGameplayRule: #attachmentStabilityRule;
		addFixed: #optimalRangeBonus magnitude: -0.1;
		addGameplayRule: #attachmentRangeRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMuzzleMods >> osprey45Suppressor [
	<modDefinition>
	^ self weaponMod
		type: #muzzle45Mod;
		label: 'Osprey 45 Suppressor';
		addFixed: #criticalHitChance magnitude: 0.05;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMuzzleMods >> osprey9Suppressor [
	<modDefinition>
	^ self weaponMod
		type: #muzzle9mmMod;
		label: 'Osprey 9 Suppressor';
		addFixed: #criticalHitChance magnitude: 0.05;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMuzzleMods >> qdcSoundSuppressor [
	<modDefinition>
	^ self weaponMod
		type: #unresolvedWeaponMod;
		label: 'QDC Sound Suppressor';
		addFixed: #stability magnitude: 0.2;
		addGameplayRule: #attachmentStabilityRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMuzzleMods >> smallSuppressor45 [
	<modDefinition>
	^ self weaponMod
		type: #muzzle45Mod;
		label: 'Small Suppressor .45';
		addFixed: #accuracy magnitude: 0.3;
		addGameplayRule: #attachmentAccuracyRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameMuzzleMods >> smallSuppressor9mm [
	<modDefinition>
	^ self weaponMod
		type: #muzzle9mmMod;
		label: 'Small Suppressor 9mm';
		addFixed: #accuracy magnitude: 0.3;
		addGameplayRule: #attachmentAccuracyRule;
		yourself
]
