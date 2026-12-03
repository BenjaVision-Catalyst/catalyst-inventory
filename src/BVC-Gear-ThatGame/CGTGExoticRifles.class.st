Class {
	#name : 'CGTGExoticRifles',
	#superclass : 'CGTGExoticWeapons',
	#category : 'BVC-Gear-ThatGame-Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Weapons'
}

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
		yourself
]
