"
Authors ThatGame underbarrel and side-mount modifications.
"
Class {
	#name : 'CGThatGameUnderbarrelMods',
	#superclass : 'CGThatGameWeaponMods',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'weapon mods' }
CGThatGameUnderbarrelMods >> angledGrip [
	<modDefinition>
	^ self weaponMod
		type: #longOrShortUnderbarrelMod;
		label: 'Angled Grip';
		addFixed: #stability magnitude: 0.3;
		addGameplayRule: #attachmentStabilityRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameUnderbarrelMods >> handstop [
	<modDefinition>
	^ self weaponMod
		type: #longUnderbarrelRailMod;
		label: 'Handstop';
		addFixed: #reloadSpeed magnitude: 0.14;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameUnderbarrelMods >> laserPointer [
	<modDefinition>
	^ self weaponMod
		type: #underbarrelOrSideMountMod;
		label: 'Laser Pointer';
		addFixed: #criticalHitChance magnitude: 0.05;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameUnderbarrelMods >> linkedLaserPointer [
	<modDefinition>
	^ self weaponMod
		type: #longUnderbarrelRailMod;
		label: 'Linked Laser Pointer';
		requiredSpecialization: #technician;
		addGameplayRule: #linkedLaserPulseRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameUnderbarrelMods >> linkedLaserPulseRule [
	<gameplayRuleDefinition>
	^ CGThatGamePulseOnAim new
]

{ #category : 'weapon mods' }
CGThatGameUnderbarrelMods >> shortGrip [
	<modDefinition>
	^ self weaponMod
		type: #longUnderbarrelRailMod;
		label: 'Short Grip';
		addFixed: #criticalHitDamage magnitude: 0.1;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameUnderbarrelMods >> smallLaserPointer [
	<modDefinition>
	^ self weaponMod
		type: #longOrShortUnderbarrelMod;
		label: 'Small Laser Pointer';
		requiredSpecialization: #demolitionist;
		addFixed: #criticalHitChance magnitude: 0.07;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameUnderbarrelMods >> tacticalShortGrip [
	<modDefinition>
	^ self weaponMod
		type: #longUnderbarrelRailMod;
		label: 'Tactical Short Grip';
		requiredSpecialization: #firewall;
		addFixed: #criticalHitDamage magnitude: 0.15;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameUnderbarrelMods >> verticalGrip [
	<modDefinition>
	^ self weaponMod
		type: #longOrShortUnderbarrelMod;
		label: 'Vertical Grip';
		addFixed: #accuracy magnitude: 0.3;
		addGameplayRule: #attachmentAccuracyRule;
		yourself
]
