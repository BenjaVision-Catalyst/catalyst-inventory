"
Authors the ThatGame Exotic Assault Rifles.
"
Class {
	#name : 'CGTGExoticAssaultRifles',
	#superclass : 'CGTGExoticWeapons',
	#category : 'BVC-Gear-ThatGame-AssaultRifles',
	#package : 'BVC-Gear-ThatGame-AssaultRifles'
}

{ #category : 'weapons' }
CGTGExoticAssaultRifles >> agitator [
	<itemDefinition>
	^ (self exoticWeaponOfType: #assaultRifle)
		label: 'Agitator';
		comment: 'An Exotic rifle that reduces threat when holstered and gains offensive bonuses when drawn after a delay.';
		addFixed: #weaponDamage magnitude: 49104;
		addFixed: #rateOfFire magnitude: 850;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.4;
		addFixed: #optimalRange magnitude: 31;
		addTalent: #perturb;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #agitatorFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #agitatorFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #agitatorFactoryMuzzle;
		lootFrom: #(lootYear8Season1Pass);
		yourself
]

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
		lootFrom: #(lootTheSummitChallenges);
		lootFrom: #lootTargetedLoot
			requiringBlueprint: true
			chance: nil;
		lootFrom: #lootExoticCaches
			requiringBlueprint: true
			chance: nil;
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
		lootFrom: #(lootTargetedLoot lootExoticCaches lootBountyRewards);
		yourself
]

{ #category : 'weapons' }
CGTGExoticAssaultRifles >> eagleBearer [
	<itemDefinition>
	^ (self exoticWeaponOfType: #assaultRifle)
		label: 'Eagle Bearer';
		comment: 'An Exotic rifle that improves accuracy during sustained fire and can defer incoming damage.';
		addFixed: #weaponDamage magnitude: 47364.5;
		addFixed: #rateOfFire magnitude: 850;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.13;
		addFixed: #optimalRange magnitude: 26;
		addTalent: #eagleStrike;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #eagleBearerFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #eagleBearerFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #eagleBearerFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #eagleBearerFactoryUnderbarrel;
		lootFrom: #(lootDarkZone lootOperationDarkHoursNormalBosses);
		lootFrom: #lootOperationDarkHoursNormalEndCache
			requiringBlueprint: false
			chance: 0.1;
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
		lootFrom: #(lootTargetedLoot lootExoticCaches lootYear5Season1RewardTrack);
		yourself
]

{ #category : 'weapons' }
CGTGExoticAssaultRifles >> strega [
	<itemDefinition>
	^ (self exoticWeaponOfType: #assaultRifle)
		label: 'Strega';
		comment: 'An Exotic rifle that marks enemies near a defeated target.';
		addFixed: #weaponDamage magnitude: 57646;
		addFixed: #rateOfFire magnitude: 700;
		addFixed: #magazineCapacity magnitude: 20;
		addFixed: #reloadTime magnitude: 1.95;
		addFixed: #optimalRange magnitude: 35;
		addTalent: #unnerve;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #stregaFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #stregaFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #stregaFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #stregaFactoryUnderbarrel;
		lootFrom: #(lootTargetedLoot lootExoticCaches);
		yourself
]

{ #category : 'weapons' }
CGTGExoticAssaultRifles >> theBighorn [
	<itemDefinition>
	^ (self exoticWeaponOfType: #assaultRifle)
		label: 'The Bighorn';
		comment: 'An Exotic rifle with a powerful scoped firing mode and stacking headshot damage.';
		addFixed: #weaponDamage magnitude: 57218;
		addFixed: #rateOfFire magnitude: 800;
		addFixed: #magazineCapacity magnitude: 42;
		addFixed: #reloadTime magnitude: 1.8;
		addFixed: #optimalRange magnitude: 40;
		addTalent: #bigGameHunter;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #theBighornFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #theBighornFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #theBighornFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #theBighornFactoryUnderbarrel;
		lootFrom: #(lootDarkZone);
		lootFrom: #lootLegendaryBosses
			requiringBlueprint: false
			chance: 0.05;
		yourself
]
