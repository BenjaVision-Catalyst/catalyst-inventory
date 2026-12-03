Class {
	#name : 'CGTGExoticSubmachineGuns',
	#superclass : 'CGTGExoticWeapons',
	#category : 'BVC-Gear-ThatGame-Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Weapons'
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
		yourself
]
