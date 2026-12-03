"
Authors Exotic Light Machine Guns.
"
Class {
	#name : 'CGTGExoticLightMachineGuns',
	#superclass : 'CGTGExoticWeapons',
	#category : 'BVC-Gear-ThatGame-LightMachineGuns',
	#package : 'BVC-Gear-ThatGame-LightMachineGuns'
}

{ #category : 'weapons' }
CGTGExoticLightMachineGuns >> bigAlejandro [
	<itemDefinition>
	^ (self exoticWeaponOfType: #lightMachineGun)
		label: 'Big Alejandro';
		comment: 'An Exotic LMG that builds Weapon Damage through sustained cover fire.';
		addFixed: #weaponDamage magnitude: 39278.5;
		addFixed: #rateOfFire magnitude: 1100;
		addFixed: #magazineCapacity magnitude: 200;
		addFixed: #reloadTime magnitude: 4.03;
		addFixed: #optimalRange magnitude: 35;
		addTalent: #coverShooter;
		yourself
]

{ #category : 'definitions' }
CGTGExoticLightMachineGuns >> bluescreen [
	<itemDefinition>
	^ (self exoticWeaponOfType: #lightMachineGun)
		label: 'Bluescreen';
		comment: 'An Exotic LMG that marks targets for a gadget-triggered discharge.';
		addFixed: #weaponDamage magnitude: 62361;
		addFixed: #rateOfFire magnitude: 720;
		addFixed: #magazineCapacity magnitude: 200;
		addFixed: #reloadTime magnitude: 2.22;
		addFixed: #optimalRange magnitude: 40;
		addTalent: #disruptorRounds;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #bluescreenFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #bluescreenFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #bluescreenFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #bluescreenFactoryUnderbarrel;
		lootFrom: #(lootTargetedLoot lootExoticCaches lootSeason9RewardTrack);
		yourself
]

{ #category : 'weapons' }
CGTGExoticLightMachineGuns >> bulletKing [
	<itemDefinition>
	^ (self exoticWeaponOfType: #lightMachineGun)
		label: 'Bullet King';
		comment: 'An Exotic LMG that fires from reserves and replenishes ammunition through sustained hits.';
		addFixed: #weaponDamage magnitude: 54604;
		addFixed: #rateOfFire magnitude: 750;
		addFixed: #magazineCapacity magnitude: 100;
		addFixed: #reloadTime magnitude: 4.76;
		addFixed: #optimalRange magnitude: 40;
		addTalent: #bulletHell;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #bulletKingFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #bulletKingFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #bulletKingFactoryUnderbarrel;
		lootFrom: #(lootTargetedLoot lootExoticCaches lootRikersBosses);
		yourself
]

{ #category : 'weapons' }
CGTGExoticLightMachineGuns >> ironLung [
	<itemDefinition>
	^ (self exoticWeaponOfType: #lightMachineGun)
		label: 'Iron Lung';
		comment: 'An Exotic LMG that ignites targets after the weapon heats up.';
		addFixed: #weaponDamage magnitude: 54322;
		addFixed: #rateOfFire magnitude: 800;
		addFixed: #magazineCapacity magnitude: 50;
		addFixed: #reloadTime magnitude: 2.96;
		addFixed: #optimalRange magnitude: 35;
		addTalent: #ardent;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #ironLungFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #ironLungFactoryMagazine;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #ironLungFactoryUnderbarrel;
		lootFrom: #(lootTargetedLoot lootExoticCaches);
		yourself
]

{ #category : 'weapons' }
CGTGExoticLightMachineGuns >> pakhan [
	<itemDefinition>
	^ (self exoticWeaponOfType: #lightMachineGun)
		label: 'Pakhan';
		comment: 'An Exotic LMG that earns extra capacity for its next magazine through enemy defeats.';
		addFixed: #weaponDamage magnitude: 71538;
		addFixed: #rateOfFire magnitude: 600;
		addFixed: #magazineCapacity magnitude: 40;
		addFixed: #reloadTime magnitude: 3.64;
		addFixed: #optimalRange magnitude: 30;
		addTalent: #pakhanTalent;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #pakhanFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #pakhanFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #pakhanFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #pakhanFactoryUnderbarrel;
		lootFrom: #(lootTargetedLoot lootExoticCaches lootYear7Season1RewardTrack);
		yourself
]

{ #category : 'definitions' }
CGTGExoticLightMachineGuns >> pestilence [
	<itemDefinition>
	^ (self exoticWeaponOfType: #lightMachineGun)
		label: 'Pestilence';
		comment: 'An Exotic LMG whose hits deal lingering damage that can transfer when a target dies.';
		addFixed: #weaponDamage magnitude: 48300;
		addFixed: #rateOfFire magnitude: 935;
		addFixed: #magazineCapacity magnitude: 100;
		addFixed: #reloadTime magnitude: 4.54;
		addFixed: #optimalRange magnitude: 35;
		addTalent: #plagueOfTheOutcasts;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #pestilenceFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #pestilenceFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #pestilenceFactoryUnderbarrel;
		lootFrom: #(lootTargetedLoot lootExoticCaches lootDarkZoneLandmarkBosses);
		lootFrom: #lootDarkZoneRoamingBosses
			requiringBlueprint: false
			chance: 0.01;
		yourself
]
