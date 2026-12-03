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
