"
Authors the weapon talents that grant a repair or refill on defeats.
"
Class {
	#name : 'CGTGWeaponDefeatTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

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
