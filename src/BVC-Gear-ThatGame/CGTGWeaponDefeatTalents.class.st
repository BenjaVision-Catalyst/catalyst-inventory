"
Authors the weapon talents that grant a repair or refill on defeats.
"
Class {
	#name : 'CGTGWeaponDefeatTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'talents' }
CGTGWeaponDefeatTalents >> p320PerfectPreservation [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Preservation (P320 XCompact)';
		comment: 'Defeating an enemy repairs 12% of your maximum Armor over 5 seconds. A headshot defeat adds another 12% Armor repair.';
		scope: 'Equipped weapon';
		addGameplayRule: #p320PerfectPreservationRule;
		relatedTo: #preservation;
		yourself
]

{ #category : 'gameplay rules' }
CGTGWeaponDefeatTalents >> p320PerfectPreservationRule [
	<gameplayRuleDefinition>
	^ self preservationRuleWithRepair: 0.12
]

{ #category : 'talents' }
CGTGWeaponDefeatTalents >> perfectPreservation [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Preservation';
		comment: 'Defeating an enemy repairs 15% of your maximum Armor over 5 seconds. A headshot defeat adds another 15% Armor repair.';
		scope: 'Equipped weapon and wearer';
		addGameplayRule: #perfectPreservationRule;
		relatedTo: #preservation;
		yourself
]

{ #category : 'gameplay rules' }
CGTGWeaponDefeatTalents >> perfectPreservationRule [
	<gameplayRuleDefinition>
	^ self preservationRuleWithRepair: 0.15
]

{ #category : 'talents' }
CGTGWeaponDefeatTalents >> perfectSalvage [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Salvage';
		comment: 'Defeating an enemy with this weapon has a 85% chance to refill its magazine.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectSalvageRule;
		relatedTo: #salvage;
		yourself
]

{ #category : 'gameplay rules' }
CGTGWeaponDefeatTalents >> perfectSalvageRule [
	<gameplayRuleDefinition>
	^ CGTGSalvageRule new
		refillChance: 0.85;
		yourself
]

{ #category : 'talents' }
CGTGWeaponDefeatTalents >> preservation [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Preservation';
		comment: 'Defeating an enemy repairs 10% of your maximum Armor over 5 seconds. A headshot defeat adds another 10% Armor repair.';
		scope: 'Equipped weapon and wearer';
		addGameplayRule: #preservationRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGWeaponDefeatTalents >> preservationRule [
	<gameplayRuleDefinition>
	^ self preservationRuleWithRepair: 0.10
]

{ #category : 'gameplay rules' }
CGTGWeaponDefeatTalents >> preservationRuleWithRepair: aFraction [
	^ CGTGPreservationRule new
		repairFraction: aFraction
			extraHeadshotRepair: aFraction
			durationSeconds: 5;
		yourself
]

{ #category : 'talents' }
CGTGWeaponDefeatTalents >> salvage [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Salvage';
		comment: 'Defeating an enemy with this weapon has a 70% chance to refill its magazine.';
		scope: 'Equipped weapon';
		addGameplayRule: #salvageRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGWeaponDefeatTalents >> salvageRule [
	<gameplayRuleDefinition>
	^ CGTGSalvageRule new
		refillChance: 0.70;
		yourself
]
