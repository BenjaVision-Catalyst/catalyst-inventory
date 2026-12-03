Class {
	#name : 'CGTGExoticSubmachineGuns',
	#superclass : 'CGTGExoticWeapons',
	#category : 'BVC-Gear-ThatGame-SubmachineGuns',
	#package : 'BVC-Gear-ThatGame-SubmachineGuns'
}

{ #category : 'definitions' }
CGTGExoticSubmachineGuns >> backfire [
	<itemDefinition>
	^ (self exoticWeaponOfType: #submachineGun)
		label: 'Backfire';
		comment: 'An Exotic SMG that builds Critical Hit Damage and inflicts Bleed on its wearer when reloaded.';
		addFixed: #weaponDamage magnitude: 50998.5;
		addFixed: #rateOfFire magnitude: 850;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.09;
		addFixed: #optimalRange magnitude: 22;
		addTalent: #paymentInKind;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #backfireFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #backfireFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #backfireFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #backfireFactoryUnderbarrel;
		lootFrom: #(lootMissionExoticRewards lootSeason3RewardTrack);
		yourself
]

{ #category : 'definitions' }
CGTGExoticSubmachineGuns >> chatterbox [
	<itemDefinition>
	^ (self exoticWeaponOfType: #submachineGun)
		label: 'The Chatterbox';
		comment: 'An Exotic SMG that fires faster after reloading near enemies and restores rounds on enemy defeats.';
		addFixed: #weaponDamage magnitude: 39457;
		addFixed: #rateOfFire magnitude: 850;
		addFixed: #magazineCapacity magnitude: 50;
		addFixed: #reloadTime magnitude: 1.43;
		addFixed: #optimalRange magnitude: 21;
		addTalent: #incessantChatter;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #chatterboxFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #chatterboxFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #chatterboxFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #chatterboxFactoryUnderbarrel;
		lootFrom: #(lootHyenaCacheQuestline);
		lootFrom: #lootMissionExoticRewards
			requiringBlueprint: true
			chance: nil;
		yourself
]

{ #category : 'definitions' }
CGTGExoticSubmachineGuns >> ladyDeath [
	<itemDefinition>
	^ (self exoticWeaponOfType: #submachineGun)
		label: 'Lady Death';
		comment: 'An Exotic SMG that charges stronger shots while its wearer moves.';
		addFixed: #weaponDamage magnitude: 35409;
		addFixed: #rateOfFire magnitude: 900;
		addFixed: #magazineCapacity magnitude: 32;
		addFixed: #reloadTime magnitude: 1.75;
		addFixed: #optimalRange magnitude: 21;
		addTalent: #breatheFree;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #ladyDeathFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #ladyDeathFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #ladyDeathFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #ladyDeathFactoryUnderbarrel;
		lootFrom: #lootNewYorkOpenWorldBosses
			requiringBlueprint: false
			chance: 0.03;
		yourself
]

{ #category : 'definitions' }
CGTGExoticSubmachineGuns >> ouroboros [
	<itemDefinition>
	^ (self exoticWeaponOfType: #submachineGun)
		label: 'Ouroboros';
		comment: 'An Exotic SMG that carries a status effect applied to its wearer into the next magazine.';
		addFixed: #weaponDamage magnitude: 38300.5;
		addFixed: #rateOfFire magnitude: 1402.5;
		addFixed: #magazineCapacity magnitude: 50;
		addFixed: #reloadTime magnitude: 1.65;
		addFixed: #optimalRange magnitude: 15;
		addTalent: #ruleThemAll;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #ouroborosFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #ouroborosFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #ouroborosFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #ouroborosFactoryUnderbarrel;
		lootFrom: #lootIncursionChest
			requiringBlueprint: false
			chance: 0.1;
		lootFrom: #lootIncursionBoss
			requiringBlueprint: false
			chance: 0.01;
		yourself
]

{ #category : 'definitions' }
CGTGExoticSubmachineGuns >> oxpecker [
	<itemDefinition>
	^ (self exoticWeaponOfType: #submachineGun)
		label: 'Oxpecker';
		comment: 'An Exotic SMG that drains a deployed Shield and repairs it when the weapon deals damage.';
		addFixed: #weaponDamage magnitude: 46405.5;
		addFixed: #rateOfFire magnitude: 950;
		addFixed: #magazineCapacity magnitude: 40;
		addFixed: #reloadTime magnitude: 1.6;
		addFixed: #optimalRange magnitude: 21;
		addTalent: #symbiosis;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #oxpeckerFactoryOptic;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #oxpeckerFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #oxpeckerFactoryUnderbarrel;
		lootFrom: #(lootMissionExoticRewards lootYear6Season3RewardTrack);
		yourself
]

{ #category : 'definitions' }
CGTGExoticSubmachineGuns >> underboss [
	<itemDefinition>
	^ (self exoticWeaponOfType: #submachineGun)
		label: 'Underboss';
		comment: 'An Exotic SMG that marks targets and gains more damage against targets marked by other agents.';
		addFixed: #weaponDamage magnitude: 39000;
		addFixed: #rateOfFire magnitude: 850;
		addFixed: #magazineCapacity magnitude: 32;
		addFixed: #reloadTime magnitude: 1.9;
		addFixed: #optimalRange magnitude: 21;
		addTalent: #ganglandHit;
		lootFrom: #(lootMissionExoticRewards);
		yourself
]
