"
Authors the ThatGame Exotic Assault Rifles.
"
Class {
	#name : 'CGTGExoticAssaultRifles',
	#superclass : 'CGTGExoticWeapons',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'weapons' }
CGTGExoticAssaultRifles >> caduceus [
	<itemDefinition>
	^ (self exoticWeaponOfType: #assaultRifle)
		label: 'Caduceus (PTS)';
		comment: 'An Exotic rifle that repairs its wearer and allies after damaging critical hits.';
		addFixed: #weaponDamage magnitude: 59221;
		addFixed: #rateOfFire magnitude: 650;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.02;
		addFixed: #optimalRange magnitude: 31;
		addTalent: #caduceusTalent;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #caduceusFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #caduceusFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #caduceusFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #caduceusFactoryUnderbarrel;
		yourself
]

{ #category : 'weapons' }
CGTGExoticAssaultRifles >> capacitor [
	<itemDefinition>
	^ (self exoticWeaponOfType: #assaultRifle)
		label: 'Capacitor';
		comment: 'An Exotic rifle that exchanges firepower with equipped gadgets.';
		addFixed: #weaponDamage magnitude: 57617.5;
		addFixed: #rateOfFire magnitude: 700;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 1.85;
		addFixed: #optimalRange magnitude: 31;
		useOwnAttributeSlots;
		addMajor: #weaponDamageBonus maximum: 0.15;
		addMajor: #damageToArmour maximum: 0.12;
		addMinorPool: #weaponMinorAttributes
			maximums: CGTGAttributes weaponMinorMaximums
			excludingMajor: true;
		addTalent: #capacitance;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #capacitorFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #capacitorFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #capacitorFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #capacitorFactoryUnderbarrel;
		yourself
]

{ #category : 'weapons' }
CGTGExoticAssaultRifles >> chameleon [
	<itemDefinition>
	^ (self exoticWeaponOfType: #assaultRifle)
		label: 'Chameleon';
		comment: 'An Exotic rifle that develops different bonuses as it hits distinct target zones.';
		addFixed: #weaponDamage magnitude: 44670.5;
		addFixed: #rateOfFire magnitude: 900;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.4;
		addFixed: #optimalRange magnitude: 20;
		addFixed: #headshotDamage magnitude: 0.5;
		addTalent: #adaptiveInstincts;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #chameleonFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #chameleonFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #chameleonFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #chameleonFactoryUnderbarrel;
		yourself
]

{ #category : 'weapons' }
CGTGExoticAssaultRifles >> stElmosEngine [
	<itemDefinition>
	^ (self exoticWeaponOfType: #assaultRifle)
		label: 'St. Elmo''s Engine';
		comment: 'An Exotic rifle that charges a magazine of Shock Ammo by hitting enemies.';
		addFixed: #weaponDamage magnitude: 46917.5;
		addFixed: #rateOfFire magnitude: 850;
		addFixed: #magazineCapacity magnitude: 40;
		addFixed: #reloadTime magnitude: 2.04;
		addFixed: #optimalRange magnitude: 31;
		addTalent: #actumEst;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #stElmosEngineFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #stElmosEngineFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #stElmosEngineFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #stElmosEngineFactoryUnderbarrel;
		yourself
]
