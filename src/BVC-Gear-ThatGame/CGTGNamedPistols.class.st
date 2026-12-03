"
Authors the named ThatGame Pistols.
"
Class {
	#name : 'CGTGNamedPistols',
	#superclass : 'CGTGNamedWeapons',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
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
CGTGNamedPistols >> dicerosSpecial [
	<itemDefinition>
	^ (self namedWeaponOfType: #pistol)
		label: 'Diceros Special';
		comment: 'An Auxiliary revolver that gains damage as its magazine empties.';
		addFixed: #weaponDamage magnitude: 198305.5;
		addFixed: #rateOfFire magnitude: 180;
		addFixed: #magazineCapacity magnitude: 6;
		addFixed: #reloadTime magnitude: 1.93;
		addFixed: #optimalRange magnitude: 18;
		requiredSpecialization: #demolitionist;
		addTalent: #dicerosPerfectOptimist;
		lootFrom: #(lootDemolitionistSpecializationRewards);
		yourself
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
CGTGNamedPistols >> maxim9 [
	<itemDefinition>
	^ (self namedWeaponOfType: #pistol)
		label: 'Maxim 9';
		comment: 'An Auxiliary pistol that improves gadget damage after a headshot.';
		addFixed: #weaponDamage magnitude: 125385;
		addFixed: #rateOfFire magnitude: 280;
		addFixed: #magazineCapacity magnitude: 17;
		addFixed: #reloadTime magnitude: 1.39;
		addFixed: #optimalRange magnitude: 16;
		requiredSpecialization: #technician;
		addTalent: #perfectSpike;
		lootFrom: #(lootTechnicianSpecializationRewards);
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

{ #category : 'weapons' }
CGTGNamedPistols >> p320XCompact [
	<itemDefinition>
	^ (self namedWeaponOfType: #pistol)
		label: 'P320 XCompact';
		comment: 'An Auxiliary pistol that repairs armour after a defeat.';
		addFixed: #weaponDamage magnitude: 87522;
		addFixed: #rateOfFire magnitude: 380;
		addFixed: #magazineCapacity magnitude: 17;
		addFixed: #reloadTime magnitude: 1.77;
		addFixed: #optimalRange magnitude: 12;
		requiredSpecialization: #gunner;
		addTalent: #p320PerfectPreservation;
		lootFrom: #(lootGunnerSpecializationRewards);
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

{ #category : 'weapons' }
CGTGNamedPistols >> sharpshooters93r [
	<itemDefinition>
	^ (self namedWeaponOfType: #pistol)
		label: 'Sharpshooter''s 93R';
		comment: 'An Auxiliary pistol that boosts handling when drawn.';
		addFixed: #weaponDamage magnitude: 52977.5;
		addFixed: #rateOfFire magnitude: 700;
		addFixed: #magazineCapacity magnitude: 20;
		addFixed: #reloadTime magnitude: 1.56;
		addFixed: #optimalRange magnitude: 12;
		requiredSpecialization: #sharpshooter;
		addTalent: #perfectUnwavering;
		lootFrom: #(lootSharpshooterSpecializationRewards);
		yourself
]

{ #category : 'weapons' }
CGTGNamedPistols >> survivalistD50 [
	<itemDefinition>
	^ (self namedWeaponOfType: #pistol)
		label: 'Survivalist D50';
		comment: 'An Auxiliary pistol tuned for engagements with bleeding targets.';
		addFixed: #weaponDamage magnitude: 189171.5;
		addFixed: #rateOfFire magnitude: 200;
		addFixed: #magazineCapacity magnitude: 8;
		addFixed: #reloadTime magnitude: 2.24;
		addFixed: #optimalRange magnitude: 18;
		requiredSpecialization: #survivalist;
		addTalent: #survivalistPerfectSadist;
		lootFrom: #(lootSurvivalistSpecializationRewards);
		yourself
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
