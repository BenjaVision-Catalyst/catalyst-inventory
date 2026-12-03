"
Authors the named ThatGame Pistols.
"
Class {
	#name : 'CGTGNamedPistols',
	#superclass : 'CGTGNamedWeapons',
	#category : 'BVC-Gear-ThatGame-Pistols',
	#package : 'BVC-Gear-ThatGame-Pistols'
}

{ #category : 'gameplay rules' }
CGTGNamedPistols >> activeGadgetTierRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(gadgetTier)
		build: [ :tier | 
			CGTGActiveWeaponAttributeRule
				from: tier
				to: tier
				operation: #flat
				group: nil
				scope: CGStatScope unrestricted ]
]

{ #category : 'weapons' }
CGTGNamedPistols >> lightningRod [
	<itemDefinition>
	^ (self namedWeaponOfType: #pistol)
		label: 'Lightning Rod';
		comment: 'A PF45 variant that can refill its magazine after a defeat.';
		addFixed: #weaponDamage magnitude: 93962.5;
		addFixed: #rateOfFire magnitude: 370;
		addFixed: #magazineCapacity magnitude: 10;
		addFixed: #reloadTime magnitude: 1.77;
		addFixed: #optimalRange magnitude: 14;
		addTalent: #perfectSalvage;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedPistols >> mozambiqueSpecial [
	<itemDefinition>
	^ (self namedWeaponOfType: #pistol)
		label: 'Mozambique Special';
		comment: 'An M45A1 variant that builds a headshot bonus through body hits.';
		addFixed: #weaponDamage magnitude: 117435.5;
		addFixed: #rateOfFire magnitude: 310;
		addFixed: #magazineCapacity magnitude: 7;
		addFixed: #reloadTime magnitude: 2.33;
		addFixed: #optimalRange magnitude: 12;
		addTalent: #perfectBreadbasket;
		lootFrom: #(lootLightZone lootJavierKajikaStoryBoss);
		yourself
]

{ #category : 'weapons' }
CGTGNamedPistols >> orbit [
	<itemDefinition>
	^ (self namedWeaponOfType: #pistol)
		label: 'Orbit';
		comment: 'A revolver that rewards swapping weapons after a defeat.';
		addFixed: #weaponDamage magnitude: 233278;
		addFixed: #rateOfFire magnitude: 160;
		addFixed: #magazineCapacity magnitude: 6;
		addFixed: #reloadTime magnitude: 2.54;
		addFixed: #optimalRange magnitude: 16;
		addTalent: #perfectFinisher;
		lootFrom: #(lootDarkZone);
		yourself
]

{ #category : 'talents' }
CGTGNamedPistols >> perfectBreadbasket [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Breadbasket';
		comment: 'Body hits add 70% Headshot Damage to your next headshot, up to 2 stacks. Each stack lasts 10 seconds and the next headshot consumes all stacks.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectBreadbasketRule;
		relatedTo: #breadbasket;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedPistols >> perfectBreadbasketRule [
	<gameplayRuleSpec>
	^ CGTGConditionalHitTalents new breadbasketRuleWithBonus: 0.70 maximumStacks: 2
]

{ #category : 'talents' }
CGTGNamedPistols >> perfectFinisher [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Finisher';
		comment: 'Swap away less than 10 seconds after defeating an enemy with this weapon to gain 35% Critical Hit Chance and 40% Critical Hit Damage for 15 seconds.';
		scope: 'Equipped weapons';
		addGameplayRule: #perfectFinisherRule;
		relatedTo: #finisher;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedPistols >> perfectFinisherRule [
	<gameplayRuleSpec>
	^ CGTGWeaponSwapTalents new
		finisherRuleWithCriticalHitChance: 0.35
		criticalHitDamage: 0.40
]

{ #category : 'talents' }
CGTGNamedPistols >> perfectSalvage [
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
CGTGNamedPistols >> perfectSalvageRule [
	<gameplayRuleDefinition>
	^ CGTGSalvageRule new
		refillChance: 0.85;
		yourself
]

{ #category : 'weapons' }
CGTGNamedPistols >> prophet [
	<itemDefinition>
	^ (self namedWeaponOfType: #pistol)
		label: 'Prophet';
		comment: 'A revolver that rewards headshot defeats.';
		addFixed: #weaponDamage magnitude: 233278;
		addFixed: #rateOfFire magnitude: 160;
		addFixed: #magazineCapacity magnitude: 6;
		addFixed: #reloadTime magnitude: 2.54;
		addFixed: #optimalRange magnitude: 16;
		addTalent: #perfectlyDetermined;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedPistols >> quickstep [
	<itemDefinition>
	^ (self namedWeaponOfType: #pistol)
		label: 'Quickstep';
		comment: 'An Auxiliary pistol that improves movement while drawn.';
		addFixed: #weaponDamage magnitude: 117435.5;
		addFixed: #rateOfFire magnitude: 310;
		addFixed: #magazineCapacity magnitude: 7;
		addFixed: #reloadTime magnitude: 2.33;
		addFixed: #optimalRange magnitude: 12;
		addTalent: #sportMode;
		lootFrom: #(lootSpecialEventRewards);
		yourself
]

{ #category : 'talents' }
CGTGNamedPistols >> sportMode [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Sport Mode';
		comment: 'While this weapon is drawn, Movement Speed increases by 20% when no other Movement Speed bonus is active.';
		scope: 'Drawn weapon';
		addGameplayRule: #sportModeRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedPistols >> sportModeRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(movementSpeed movementSpeedGroup)
		build: [ :speed :group | 
			CGTGSportModeRule
				contributions: {CGStatContribution
							groupBonus: 0.20
							to: speed
							group: group
							scope: CGStatScope unrestricted} ]
]

{ #category : 'weapons' }
CGTGNamedPistols >> tdiKardCustom [
	<itemDefinition>
	^ (self namedWeaponOfType: #pistol)
		label: 'TDI "Kard" Custom';
		comment: 'An Auxiliary pistol that increases Gadget Tier while drawn.';
		addFixed: #weaponDamage magnitude: 114267;
		addFixed: #rateOfFire magnitude: 310;
		addFixed: #magazineCapacity magnitude: 10;
		addFixed: #reloadTime magnitude: 1.71;
		addFixed: #optimalRange magnitude: 12;
		replaceMinorSlotWith: #gadgetTier magnitude: 1;
		addGameplayRule: #activeGadgetTierRule;
		withoutTalents;
		lootFrom: #(lootDarkZone lootCacheRewards);
		yourself
]

{ #category : 'weapons' }
CGTGNamedPistols >> theHarvest [
	<itemDefinition>
	^ (self namedWeaponOfType: #pistol)
		label: 'The Harvest';
		comment: 'A revolver that trades rate of fire for increased base damage.';
		addFixed: #weaponDamage magnitude: 256610;
		addFixed: #rateOfFire magnitude: 149;
		addFixed: #magazineCapacity magnitude: 6;
		addFixed: #reloadTime magnitude: 2.54;
		addFixed: #optimalRange magnitude: 16;
		withoutTalents;
		lootFrom: #(lootSpecialEventRewards);
		yourself
]
