Class {
	#name : 'CGTGExoticMarksmanRifles',
	#superclass : 'CGTGExoticWeapons',
	#category : 'BVC-Gear-ThatGame-Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Weapons'
}

{ #category : 'definitions' }
CGTGExoticMarksmanRifles >> dreadEdict [
	<itemDefinition>
	^ (self exoticWeaponOfType: #marksmanRifle)
		label: 'Dread Edict';
		comment: 'An Exotic marksman rifle that builds damage with hits and converts its stacks to temporary armor on reload.';
		addFixed: #weaponDamage magnitude: 156662.5;
		addFixed: #rateOfFire magnitude: 260;
		addFixed: #magazineCapacity magnitude: 10;
		addFixed: #reloadTime magnitude: 2.48;
		addFixed: #optimalRange magnitude: 50;
		addTalent: #fullStop;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #dreadEdictFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #dreadEdictFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #dreadEdictFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #dreadEdictFactoryUnderbarrel;
		yourself
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifles >> nemesis [
	<itemDefinition>
	^ (self exoticWeaponOfType: #marksmanRifle)
		label: 'Nemesis';
		comment: 'An Exotic marksman rifle whose shot damage depends on its charge when the trigger is released.';
		addFixed: #weaponDamage magnitude: 940240;
		addFixed: #rateOfFire magnitude: 50;
		addFixed: #magazineCapacity magnitude: 5;
		addFixed: #reloadTime magnitude: 2.78;
		addFixed: #optimalRange magnitude: 60;
		addTalent: #electromagneticAccelerator;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #nemesisFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #nemesisFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #nemesisFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #nemesisFactoryUnderbarrel;
		yourself
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifles >> sacrumImperium [
	<itemDefinition>
	^ (self exoticWeaponOfType: #marksmanRifle)
		label: 'Sacrum Imperium';
		comment: 'An Exotic marksman rifle that tags enemies while scoped and spreads Burn and slow on a marked headshot defeat.';
		addFixed: #weaponDamage magnitude: 206425;
		addFixed: #rateOfFire magnitude: 180;
		addFixed: #magazineCapacity magnitude: 20;
		addFixed: #reloadTime magnitude: 3.6;
		addFixed: #optimalRange magnitude: 50;
		addTalent: #theTrap;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #sacrumImperiumFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #sacrumImperiumFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #sacrumImperiumFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #sacrumImperiumFactoryUnderbarrel;
		yourself
]
