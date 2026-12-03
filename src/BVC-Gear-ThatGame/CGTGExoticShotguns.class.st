Class {
	#name : 'CGTGExoticShotguns',
	#superclass : 'CGTGExoticWeapons',
	#category : 'BVC-Gear-ThatGame-Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Weapons'
}

{ #category : 'definitions' }
CGTGExoticShotguns >> lullaby [
	<itemDefinition>
	^ (self exoticWeaponOfType: #shotgun)
		label: 'Lullaby';
		comment: 'An Exotic shotgun that can instantly defeat a non-elite enemy with a melee hit.';
		addFixed: #weaponDamage magnitude: 716008;
		addFixed: #rateOfFire magnitude: 70;
		addFixed: #magazineCapacity magnitude: 8;
		addFixed: #reloadTime magnitude: 4.78;
		addFixed: #optimalRange magnitude: 13;
		addFixed: #headshotDamage magnitude: 0.25;
		addTalent: #sandman;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #sandmanFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #lullabyFactoryMagazine;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #sandmanFactoryUnderbarrel;
		lootFrom: #(lootPreOrderOrDeluxePackRewards);
		yourself
]

{ #category : 'definitions' }
CGTGExoticShotguns >> overlord [
	<itemDefinition>
	^ (self exoticWeaponOfType: #shotgun)
		label: 'Overlord';
		comment: 'An Exotic shotgun whose pellets slow enemies.';
		addFixed: #weaponDamage magnitude: 678928;
		addFixed: #rateOfFire magnitude: 70;
		addFixed: #magazineCapacity magnitude: 12;
		addFixed: #reloadTime magnitude: 6.94;
		addFixed: #optimalRange magnitude: 16;
		addTalent: #capitulate;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #overlordFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #overlordFactoryMagazine;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #overlordFactoryUnderbarrel;
		lootFrom: #(lootTargetedLoot lootExoticCaches);
		yourself
]

{ #category : 'definitions' }
CGTGExoticShotguns >> scorpio [
	<itemDefinition>
	^ (self exoticWeaponOfType: #shotgun)
		label: 'Scorpio';
		comment: 'An Exotic shotgun whose venom builds up on each enemy and applies progressively stronger effects.';
		addFixed: #weaponDamage magnitude: 409568;
		addFixed: #rateOfFire magnitude: 130;
		addFixed: #magazineCapacity magnitude: 7;
		addFixed: #reloadTime magnitude: 2.5;
		addFixed: #optimalRange magnitude: 14;
		addTalent: #septicShock;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #scorpioFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #scorpioFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #scorpioFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #scorpioFactoryUnderbarrel;
		lootFrom: #(lootTargetedLoot lootExoticCaches lootSeason4RewardTrack);
		yourself
]

{ #category : 'definitions' }
CGTGExoticShotguns >> sweetDreams [
	<itemDefinition>
	^ (self exoticWeaponOfType: #shotgun)
		label: 'Sweet Dreams';
		comment: 'An Exotic shotgun that can instantly defeat a non-elite enemy with a melee hit.';
		addFixed: #weaponDamage magnitude: 716008;
		addFixed: #rateOfFire magnitude: 70;
		addFixed: #magazineCapacity magnitude: 8;
		addFixed: #reloadTime magnitude: 4.78;
		addFixed: #optimalRange magnitude: 13;
		addFixed: #headshotDamage magnitude: 0.25;
		addTalent: #sandman;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #sandmanFactoryOptic;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #sweetDreamsFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #sandmanFactoryUnderbarrel;
		lootFrom: #(lootTargetedLoot lootExoticCaches lootOutcastBosses);
		yourself
]

{ #category : 'definitions' }
CGTGExoticShotguns >> theSheriff [
	<itemDefinition>
	^ (self exoticWeaponOfType: #shotgun)
		label: 'The Sheriff';
		comment: 'An Exotic shotgun with Autentico damage and accuracy built in. Its damage does not fall off with distance.';
		addFixed: #weaponDamage magnitude: 526412;
		addFixed: #rateOfFire magnitude: 160;
		addFixed: #magazineCapacity magnitude: 8;
		addFixed: #reloadTime magnitude: 3.65;
		addFixed: #optimalRange magnitude: 100;
		addFixed: #headshotDamage magnitude: 0.55;
		itemClass: CGTGTheSheriff;
		withoutTalents;
		addFixed: #intrinsicWeaponDamageBonus magnitude: 0.35;
		addFixed: #intrinsicAccuracyBonus magnitude: 1;
		yourself
]
