Class {
	#name : 'CGTGExoticRifles',
	#superclass : 'CGTGExoticWeapons',
	#category : 'BVC-Gear-ThatGame-Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Weapons'
}

{ #category : 'definitions' }
CGTGExoticRifles >> bittersweet [
	<itemDefinition>
	^ (self exoticWeaponOfType: #rifle)
		label: 'Bittersweet';
		comment: 'An Exotic rifle that builds repair power through headshots and can heal allies and gadgets.';
		addFixed: #weaponDamage magnitude: 231346;
		addFixed: #rateOfFire magnitude: 180;
		addFixed: #magazineCapacity magnitude: 10;
		addFixed: #reloadTime magnitude: 2.6;
		addFixed: #optimalRange magnitude: 60;
		addFixed: #headshotDamage magnitude: 0.7;
		addTalent: #transfusion;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #bittersweetFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #bittersweetFactoryMagazine;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #bittersweetFactoryUnderbarrel;
		lootFrom: #(lootYear7Season3Pass);
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifles >> diamondback [
	<itemDefinition>
	^ (self exoticWeaponOfType: #rifle)
		label: 'Diamondback';
		comment: 'An Exotic rifle that rewards hitting a marked enemy with a window of guaranteed critical hits.';
		addFixed: #weaponDamage magnitude: 386988.5;
		addFixed: #rateOfFire magnitude: 100;
		addFixed: #magazineCapacity magnitude: 8;
		addFixed: #reloadTime magnitude: 3.15;
		addFixed: #optimalRange magnitude: 35;
		addFixed: #headshotDamage magnitude: 0.6;
		addTalent: #agonizingBite;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #diamondbackFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #diamondbackFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #diamondbackFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #diamondbackFactoryUnderbarrel;
		lootFrom: #(lootTargetedLoot lootExoticCaches lootKenlyCollegeEndCache);
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifles >> doctorHome [
	<itemDefinition>
	^ (self exoticWeaponOfType: #rifle)
		label: 'Doctor Home';
		comment: 'An Exotic rifle that marks enemies whose defeat can leave a party armor repair pickup.';
		addFixed: #weaponDamage magnitude: 129269.5;
		addFixed: #rateOfFire magnitude: 320;
		addFixed: #magazineCapacity magnitude: 10;
		addFixed: #reloadTime magnitude: 1.93;
		addFixed: #optimalRange magnitude: 60;
		addFixed: #headshotDamage magnitude: 0.6;
		addTalent: #doctorHomeTalent;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #doctorHomeFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #doctorHomeFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #doctorHomeFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #doctorHomeFactoryUnderbarrel;
		lootFrom: #(lootTargetedLoot lootExoticCaches lootSeason10ManhuntReward);
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifles >> merciless [
	<itemDefinition>
	^ (self exoticWeaponOfType: #rifle)
		label: 'Merciless';
		comment: 'An Exotic rifle that fires on both trigger edges and builds explosive charge with matching hits.';
		addFixed: #weaponDamage magnitude: 102269.5;
		addFixed: #rateOfFire magnitude: 400;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 1.74;
		addFixed: #optimalRange magnitude: 35;
		addFixed: #headshotDamage magnitude: 0.6;
		addTalent: #binaryTrigger;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #binaryFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #binaryFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #binaryFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #binaryFactoryUnderbarrel;
		lootFrom: #(lootTargetedLoot lootExoticCaches lootHyenaBosses);
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifles >> ruthless [
	<itemDefinition>
	^ (self exoticWeaponOfType: #rifle)
		label: 'Ruthless';
		comment: 'An Exotic rifle that fires on both trigger edges and builds explosive charge with matching hits.';
		addFixed: #weaponDamage magnitude: 102269.5;
		addFixed: #rateOfFire magnitude: 400;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 1.74;
		addFixed: #optimalRange magnitude: 35;
		addFixed: #headshotDamage magnitude: 0.6;
		addTalent: #binaryTrigger;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #binaryFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #binaryFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #binaryFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #binaryFactoryUnderbarrel;
		lootFrom: #(lootPreOrderOrDeluxePackRewards);
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifles >> theRavenous [
	<itemDefinition>
	^ (self exoticWeaponOfType: #rifle)
		label: 'The Ravenous';
		comment: 'An Exotic rifle that fires both barrels and alternates offensive and defensive primers with shoulder changes.';
		addFixed: #weaponDamage magnitude: 134360;
		addFixed: #rateOfFire magnitude: 240;
		addFixed: #magazineCapacity magnitude: 60;
		addFixed: #reloadTime magnitude: 2.18;
		addFixed: #optimalRange magnitude: 50;
		addFixed: #headshotDamage magnitude: 0.6;
		itemClass: CGTGRavenous;
		addTalent: #geriAndFreki;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #theRavenousFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #theRavenousFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #theRavenousFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #theRavenousFactoryUnderbarrel;
		lootFrom: #(lootDarkZone lootOperationIronHorseNormalBosses);
		lootFrom: #lootOperationIronHorseNormalEndCache
			requiringBlueprint: false
			chance: 0.1;
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifles >> vindicator [
	<itemDefinition>
	^ (self exoticWeaponOfType: #rifle)
		label: 'Vindicator';
		comment: 'An Exotic rifle that highlights body sections while scoped and amplifies damage to those sections.';
		addFixed: #weaponDamage magnitude: 102970;
		addFixed: #rateOfFire magnitude: 380;
		addFixed: #magazineCapacity magnitude: 25;
		addFixed: #reloadTime magnitude: 2.97;
		addFixed: #optimalRange magnitude: 60;
		addFixed: #headshotDamage magnitude: 0.6;
		addTalent: #ortizAssaultInterface;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #vindicatorFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #vindicatorFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #vindicatorFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #vindicatorFactoryUnderbarrel;
		lootFrom: #(lootNsaDescentStore);
		yourself
]
