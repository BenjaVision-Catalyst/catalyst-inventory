Class {
	#name : 'CGTGExoticPistols',
	#superclass : 'CGTGExoticWeapons',
	#category : 'BVC-Gear-ThatGame-Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Weapons'
}

{ #category : 'definitions' }
CGTGExoticPistols >> busyLittleBee [
	<itemDefinition>
	^ (self exoticWeaponOfType: #pistol)
		label: 'Busy Little Bee';
		comment: 'An Exotic pistol that rewards hits on different enemies with a temporary damage amplifier after a weapon swap.';
		addFixed: #weaponDamage magnitude: 93962.5;
		addFixed: #rateOfFire magnitude: 400;
		addFixed: #magazineCapacity magnitude: 10;
		addFixed: #reloadTime magnitude: 1.61;
		addFixed: #optimalRange magnitude: 18;
		addTalent: #busyLittleBeeTalent;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #busyLittleBeeFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #busyLittleBeeFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #busyLittleBeeFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #busyLittleBeeFactoryUnderbarrel;
		lootFrom: #(lootTargetedLoot lootExoticCaches lootSeason10RewardTrack);
		yourself
]

{ #category : 'definitions' }
CGTGExoticPistols >> liberty [
	<itemDefinition>
	^ (self exoticWeaponOfType: #pistol)
		label: 'Liberty';
		comment: 'An Exotic pistol that builds Weapon Damage and spends its stacks to repair a Shield on a headshot.';
		addFixed: #weaponDamage magnitude: 189171.5;
		addFixed: #rateOfFire magnitude: 230;
		addFixed: #magazineCapacity magnitude: 8;
		addFixed: #reloadTime magnitude: 1.95;
		addFixed: #optimalRange magnitude: 18;
		addTalent: #libertyOrDeath;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #libertyFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #libertyFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #libertyFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #libertyFactoryUnderbarrel;
		lootFrom: #(lootTrueSonsMissionsQuestline);
		lootFrom: #lootTargetedLoot
			requiringBlueprint: true
			chance: nil;
		lootFrom: #lootExoticCaches
			requiringBlueprint: true
			chance: nil;
		yourself
]

{ #category : 'definitions' }
CGTGExoticPistols >> mosquito [
	<itemDefinition>
	^ (self exoticWeaponOfType: #pistol)
		label: 'Mosquito';
		comment: 'An Exotic pistol that builds shared stacks to redirect an enemy’s attention and expose its armor.';
		addFixed: #weaponDamage magnitude: 102584.5;
		addFixed: #rateOfFire magnitude: 350;
		addFixed: #magazineCapacity magnitude: 15;
		addFixed: #reloadTime magnitude: 1.65;
		addFixed: #optimalRange magnitude: 16;
		addTalent: #mosquitoSong;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #mosquitoFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #mosquitoFactoryMuzzle;
		lootFrom: #(lootTargetedLoot lootExoticCaches);
		yourself
]

{ #category : 'definitions' }
CGTGExoticPistols >> regulus [
	<itemDefinition>
	^ (self exoticWeaponOfType: #pistol)
		label: 'Regulus';
		comment: 'An Exotic pistol whose headshot defeats trigger a nearby explosion and Bleed.';
		addFixed: #weaponDamage magnitude: 282072;
		addFixed: #rateOfFire magnitude: 160;
		addFixed: #magazineCapacity magnitude: 6;
		addFixed: #reloadTime magnitude: 2.31;
		addFixed: #optimalRange magnitude: 16;
		addTalent: #regicide;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #regulusFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #regulusFactoryMuzzle;
		lootFrom: #(lootIronHorseRaidProject);
		yourself
]

{ #category : 'definitions' }
CGTGExoticPistols >> tempest [
	<itemDefinition>
	^ (self exoticWeaponOfType: #pistol)
		label: 'Tempest';
		comment: 'An automatic Exotic pistol that amplifies damage after the wearer’s Shield breaks.';
		addFixed: #weaponDamage magnitude: 62714;
		addFixed: #rateOfFire magnitude: 700;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.376;
		addFixed: #optimalRange magnitude: 12;
		itemClass: CGTGTempest;
		addTalent: #restrained;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #tempestFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #tempestFactoryMuzzle;
		lootFrom: #(lootTheSummitFloor100Completion lootYear7Season2ClimaxBoss);
		lootFrom: #lootYear7Season2MasterClimaxFirstCompletion
			requiringBlueprint: false
			chance: 1;
		yourself
]

{ #category : 'definitions' }
CGTGExoticPistols >> whiplash [
	<itemDefinition>
	^ (self exoticWeaponOfType: #pistol)
		label: 'Whiplash';
		comment: 'An Exotic pistol that reloads while holstered and primes a faster, stronger draw.';
		addFixed: #weaponDamage magnitude: 198305.5;
		addFixed: #rateOfFire magnitude: 180;
		addFixed: #magazineCapacity magnitude: 6;
		addFixed: #reloadTime magnitude: 1.93;
		addFixed: #optimalRange magnitude: 18;
		addTalent: #fasterThanReloading;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #whiplashFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #whiplashFactoryMagazine;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #whiplashFactoryUnderbarrel;
		yourself
]
