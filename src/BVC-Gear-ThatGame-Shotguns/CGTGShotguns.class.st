"
Authors the base weapons in this ThatGame weapon family.
"
Class {
	#name : 'CGTGShotguns',
	#superclass : 'CGTGBaseWeapons',
	#category : 'BVC-Gear-ThatGame-Shotguns',
	#package : 'BVC-Gear-ThatGame-Shotguns'
}

{ #category : 'weapons' }
CGTGShotguns >> acs12 [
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
		addTalentPool: #optimistAndInSyncTalents;
		yourself
]

{ #category : 'weapon type' }
CGTGShotguns >> auxiliaryShotgun [
	<itemTypeDefinition>
	^ self shotgunType
		label: 'Auxiliary Shotgun';
		configure: [ :type | 
			type
				auxiliary: true;
				defaultModelAssetPath: CGTGWeaponModels shotgun ];
		yourself
]

{ #category : 'weapons' }
CGTGShotguns >> blackMarketSasg12S [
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
CGTGShotguns >> blackMarketSasg12SReplica [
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
CGTGShotguns >> customM870Mcs [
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
CGTGShotguns >> customM870McsReplica [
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
CGTGShotguns >> doubleBarrelShotgun [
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
CGTGShotguns >> doubleBarrelShotgunReplica [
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
CGTGShotguns >> ksgShotgun [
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
CGTGShotguns >> m870Express [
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
		addTalentPool: #optimistAndInSyncTalents;
		yourself
]

{ #category : 'weapons' }
CGTGShotguns >> m870ExpressReplica [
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
CGTGShotguns >> marineSuper90 [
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
CGTGShotguns >> militaryM870 [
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
CGTGShotguns >> sasg12 [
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
CGTGShotguns >> sawedOffDoubleBarrel [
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
CGTGShotguns >> shotgun [
	<itemTypeDefinition>
	^ self shotgunType
		label: 'Shotgun';
		configure: [ :type | type defaultModelAssetPath: CGTGWeaponModels shotgun ];
		yourself
]

{ #category : 'weapon type' }
CGTGShotguns >> shotgunType [
	^ self baseWeaponType
		addFixed: #headshotDamage magnitude: 0.45;
		addMajor: #damageToArmour maximum: 0.12;
		addTalentPool: #shotgunTalents;
		yourself
]

{ #category : 'weapons' }
CGTGShotguns >> six12 [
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
CGTGShotguns >> spas12 [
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
CGTGShotguns >> spas12Replica [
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
CGTGShotguns >> super90 [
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
		addTalentPool: #optimistAndInSyncTalents;
		yourself
]

{ #category : 'weapons' }
CGTGShotguns >> super90Replica [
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
CGTGShotguns >> tacticalSasg12K [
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
CGTGShotguns >> tacticalSuper90Sbs [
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
CGTGShotguns >> tacticalSuper90SbsReplica [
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
