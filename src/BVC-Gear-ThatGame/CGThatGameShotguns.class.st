"
Authors the base weapons in this ThatGame weapon family.
"
Class {
	#name : 'CGThatGameShotguns',
	#superclass : 'CGThatGameBaseWeapons',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'weapons' }
CGThatGameShotguns >> acs12 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'ACS-12';
		type: #shotgun;
		addFixed: #weaponDamage magnitude: 180748;
		addFixed: #rateOfFire magnitude: 300;
		addFixed: #magazineCapacity magnitude: 20;
		addFixed: #reloadTime magnitude: 3.35;
		addFixed: #optimalRange magnitude: 16;
		addTalentPool: #optimistOnlyTalents;
		yourself
]

{ #category : 'weapons' }
CGThatGameShotguns >> blackMarketSasg12S [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Black Market SASG-12 S';
		type: #shotgun;
		addFixed: #weaponDamage magnitude: 349804;
		addFixed: #rateOfFire magnitude: 180;
		addFixed: #magazineCapacity magnitude: 7;
		addFixed: #reloadTime magnitude: 3.05;
		addFixed: #optimalRange magnitude: 14;
		yourself
]

{ #category : 'weapons' }
CGThatGameShotguns >> blackMarketSasg12SReplica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Black Market SASG-12 S Replica';
		type: #shotgun;
		addFixed: #weaponDamage magnitude: 349804;
		addFixed: #rateOfFire magnitude: 180;
		addFixed: #magazineCapacity magnitude: 7;
		addFixed: #reloadTime magnitude: 3.05;
		addFixed: #optimalRange magnitude: 14;
		yourself
]

{ #category : 'weapons' }
CGThatGameShotguns >> customM870Mcs [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Custom M870 MCS';
		type: #shotgun;
		addFixed: #weaponDamage magnitude: 703672;
		addFixed: #rateOfFire magnitude: 75;
		addFixed: #magazineCapacity magnitude: 5;
		addFixed: #reloadTime magnitude: 3.35;
		addFixed: #optimalRange magnitude: 11;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameShotguns >> customM870McsReplica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Custom M870 MCS Replica';
		type: #shotgun;
		addFixed: #weaponDamage magnitude: 703672;
		addFixed: #rateOfFire magnitude: 75;
		addFixed: #magazineCapacity magnitude: 5;
		addFixed: #reloadTime magnitude: 3.35;
		addFixed: #optimalRange magnitude: 11;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameShotguns >> doubleBarrelShotgun [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Double Barrel Shotgun';
		type: #shotgun;
		addFixed: #weaponDamage magnitude: 678136;
		addFixed: #rateOfFire magnitude: 200;
		addFixed: #magazineCapacity magnitude: 2;
		addFixed: #reloadTime magnitude: 3.89;
		addFixed: #optimalRange magnitude: 11;
		yourself
]

{ #category : 'weapons' }
CGThatGameShotguns >> doubleBarrelShotgunReplica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Double Barrel Shotgun Replica';
		type: #shotgun;
		addFixed: #weaponDamage magnitude: 678136;
		addFixed: #rateOfFire magnitude: 200;
		addFixed: #magazineCapacity magnitude: 2;
		addFixed: #reloadTime magnitude: 3.89;
		addFixed: #optimalRange magnitude: 11;
		yourself
]

{ #category : 'weapons' }
CGThatGameShotguns >> ksgShotgun [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'KSG Shotgun';
		type: #shotgun;
		addFixed: #weaponDamage magnitude: 678928;
		addFixed: #rateOfFire magnitude: 70;
		addFixed: #magazineCapacity magnitude: 12;
		addFixed: #reloadTime magnitude: 7.99;
		addFixed: #optimalRange magnitude: 16;
		yourself
]

{ #category : 'weapons' }
CGThatGameShotguns >> m870Express [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'M870 Express';
		type: #shotgun;
		addFixed: #weaponDamage magnitude: 703672;
		addFixed: #rateOfFire magnitude: 75;
		addFixed: #magazineCapacity magnitude: 5;
		addFixed: #reloadTime magnitude: 3.35;
		addFixed: #optimalRange magnitude: 11;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		addTalentPool: #optimistOnlyTalents;
		yourself
]

{ #category : 'weapons' }
CGThatGameShotguns >> m870ExpressReplica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'M870 Express Replica';
		type: #shotgun;
		addFixed: #weaponDamage magnitude: 703672;
		addFixed: #rateOfFire magnitude: 75;
		addFixed: #magazineCapacity magnitude: 5;
		addFixed: #reloadTime magnitude: 3.35;
		addFixed: #optimalRange magnitude: 11;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameShotguns >> marineSuper90 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Marine Super 90';
		type: #shotgun;
		addFixed: #weaponDamage magnitude: 389936;
		addFixed: #rateOfFire magnitude: 160;
		addFixed: #magazineCapacity magnitude: 8;
		addFixed: #reloadTime magnitude: 4.65;
		addFixed: #optimalRange magnitude: 11;
		yourself
]

{ #category : 'weapons' }
CGThatGameShotguns >> militaryM870 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Military M870';
		type: #shotgun;
		addFixed: #weaponDamage magnitude: 703672;
		addFixed: #rateOfFire magnitude: 75;
		addFixed: #magazineCapacity magnitude: 5;
		addFixed: #reloadTime magnitude: 3.35;
		addFixed: #optimalRange magnitude: 11;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameShotguns >> sasg12 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'SASG-12';
		type: #shotgun;
		addFixed: #weaponDamage magnitude: 349804;
		addFixed: #rateOfFire magnitude: 180;
		addFixed: #magazineCapacity magnitude: 7;
		addFixed: #reloadTime magnitude: 3.05;
		addFixed: #optimalRange magnitude: 14;
		yourself
]

{ #category : 'weapons' }
CGThatGameShotguns >> sawedOffDoubleBarrel [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Sawed-Off Double Barrel';
		type: #shotgun;
		addFixed: #weaponDamage magnitude: 635712;
		addFixed: #rateOfFire magnitude: 200;
		addFixed: #magazineCapacity magnitude: 2;
		addFixed: #reloadTime magnitude: 2.51;
		addFixed: #optimalRange magnitude: 7;
		yourself
]

{ #category : 'weapon type' }
CGThatGameShotguns >> shotgun [
	<itemTypeDefinition>
	^ self baseWeaponType
		label: 'Shotgun';
		addFixed: #headshotDamage magnitude: 0.45;
		addMajor: #damageToArmour maximum: 0.12;
		addTalentPool: #smgAndShotgunTalents;
		yourself
]

{ #category : 'weapons' }
CGThatGameShotguns >> six12 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Six12';
		type: #shotgun;
		addFixed: #weaponDamage magnitude: 409568;
		addFixed: #rateOfFire magnitude: 130;
		addFixed: #magazineCapacity magnitude: 7;
		addFixed: #reloadTime magnitude: 3;
		addFixed: #optimalRange magnitude: 14;
		yourself
]

{ #category : 'weapons' }
CGThatGameShotguns >> spas12 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'SPAS-12';
		type: #shotgun;
		addFixed: #weaponDamage magnitude: 716008;
		addFixed: #rateOfFire magnitude: 70;
		addFixed: #magazineCapacity magnitude: 8;
		addFixed: #reloadTime magnitude: 5.5;
		addFixed: #optimalRange magnitude: 16;
		yourself
]

{ #category : 'weapons' }
CGThatGameShotguns >> spas12Replica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'SPAS-12 Replica';
		type: #shotgun;
		addFixed: #weaponDamage magnitude: 716008;
		addFixed: #rateOfFire magnitude: 70;
		addFixed: #magazineCapacity magnitude: 8;
		addFixed: #reloadTime magnitude: 5.5;
		addFixed: #optimalRange magnitude: 16;
		yourself
]

{ #category : 'weapons' }
CGThatGameShotguns >> super90 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Super 90';
		type: #shotgun;
		addFixed: #weaponDamage magnitude: 389936;
		addFixed: #rateOfFire magnitude: 160;
		addFixed: #magazineCapacity magnitude: 8;
		addFixed: #reloadTime magnitude: 4.65;
		addFixed: #optimalRange magnitude: 11;
		addTalentPool: #optimistOnlyTalents;
		yourself
]

{ #category : 'weapons' }
CGThatGameShotguns >> super90Replica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Super 90 Replica';
		type: #shotgun;
		addFixed: #weaponDamage magnitude: 389936;
		addFixed: #rateOfFire magnitude: 160;
		addFixed: #magazineCapacity magnitude: 8;
		addFixed: #reloadTime magnitude: 4.65;
		addFixed: #optimalRange magnitude: 11;
		yourself
]

{ #category : 'weapons' }
CGThatGameShotguns >> tacticalSasg12K [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Tactical SASG-12 K';
		type: #shotgun;
		addFixed: #weaponDamage magnitude: 349804;
		addFixed: #rateOfFire magnitude: 180;
		addFixed: #magazineCapacity magnitude: 7;
		addFixed: #reloadTime magnitude: 3.05;
		addFixed: #optimalRange magnitude: 14;
		yourself
]

{ #category : 'weapons' }
CGThatGameShotguns >> tacticalSuper90Sbs [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Tactical Super 90 SBS';
		type: #shotgun;
		addFixed: #weaponDamage magnitude: 389936;
		addFixed: #rateOfFire magnitude: 160;
		addFixed: #magazineCapacity magnitude: 8;
		addFixed: #reloadTime magnitude: 4.65;
		addFixed: #optimalRange magnitude: 11;
		yourself
]

{ #category : 'weapons' }
CGThatGameShotguns >> tacticalSuper90SbsReplica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Tactical Super 90 SBS Replica';
		type: #shotgun;
		addFixed: #weaponDamage magnitude: 389936;
		addFixed: #rateOfFire magnitude: 160;
		addFixed: #magazineCapacity magnitude: 8;
		addFixed: #reloadTime magnitude: 4.65;
		addFixed: #optimalRange magnitude: 11;
		yourself
]
