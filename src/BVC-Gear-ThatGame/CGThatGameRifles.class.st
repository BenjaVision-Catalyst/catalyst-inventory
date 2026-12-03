"
Authors the base weapons in this ThatGame weapon family.
"
Class {
	#name : 'CGThatGameRifles',
	#superclass : 'CGThatGameBaseWeapons',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'weapons' }
CGThatGameRifles >> acrSs [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'ACR SS';
		type: #rifle;
		addFixed: #weaponDamage magnitude: 101828;
		addFixed: #rateOfFire magnitude: 420;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.63;
		addFixed: #optimalRange magnitude: 45;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameRifles >> classicM1a [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Classic M1A';
		type: #rifle;
		addFixed: #weaponDamage magnitude: 231346;
		addFixed: #rateOfFire magnitude: 180;
		addFixed: #magazineCapacity magnitude: 10;
		addFixed: #reloadTime magnitude: 2.6;
		addFixed: #optimalRange magnitude: 60;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		addTalentPool: #optimistAndRangerTalents;
		yourself
]

{ #category : 'weapons' }
CGThatGameRifles >> leverAction1886 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: '1886';
		type: #rifle;
		addFixed: #weaponDamage magnitude: 386988.5;
		addFixed: #rateOfFire magnitude: 100;
		addFixed: #magazineCapacity magnitude: 8;
		addFixed: #reloadTime magnitude: 3.46;
		addFixed: #optimalRange magnitude: 35;
		addTalentPool: #optimistAndRangerTalents;
		yourself
]

{ #category : 'weapons' }
CGThatGameRifles >> lightweightM4 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Lightweight M4';
		type: #rifle;
		addFixed: #weaponDamage magnitude: 107257.5;
		addFixed: #rateOfFire magnitude: 360;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.03;
		addFixed: #optimalRange magnitude: 55;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameRifles >> lvoaC [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'LVOA-C';
		type: #rifle;
		addFixed: #weaponDamage magnitude: 100615;
		addFixed: #rateOfFire magnitude: 380;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.08;
		addFixed: #optimalRange magnitude: 55;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameRifles >> lvoaCReplica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'LVOA-C Replica';
		type: #rifle;
		addFixed: #weaponDamage magnitude: 100615;
		addFixed: #rateOfFire magnitude: 380;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.08;
		addFixed: #optimalRange magnitude: 55;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameRifles >> m16a2 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'M16A2';
		type: #rifle;
		addFixed: #weaponDamage magnitude: 106971;
		addFixed: #rateOfFire magnitude: 400;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.44;
		addFixed: #optimalRange magnitude: 50;
		yourself
]

{ #category : 'weapons' }
CGThatGameRifles >> m16a2Replica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'M16A2 Replica';
		type: #rifle;
		addFixed: #weaponDamage magnitude: 106971;
		addFixed: #rateOfFire magnitude: 400;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.44;
		addFixed: #optimalRange magnitude: 50;
		yourself
]

{ #category : 'weapons' }
CGThatGameRifles >> m1aCqb [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'M1A CQB';
		type: #rifle;
		addFixed: #weaponDamage magnitude: 129179.5;
		addFixed: #rateOfFire magnitude: 320;
		addFixed: #magazineCapacity magnitude: 10;
		addFixed: #reloadTime magnitude: 2.32;
		addFixed: #optimalRange magnitude: 60;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameRifles >> m1aCqbReplica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'M1A CQB Replica';
		type: #rifle;
		addFixed: #weaponDamage magnitude: 129179.5;
		addFixed: #rateOfFire magnitude: 320;
		addFixed: #magazineCapacity magnitude: 10;
		addFixed: #reloadTime magnitude: 2.32;
		addFixed: #optimalRange magnitude: 60;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameRifles >> militaryMk17 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Military MK17';
		type: #rifle;
		addFixed: #weaponDamage magnitude: 145850;
		addFixed: #rateOfFire magnitude: 275;
		addFixed: #magazineCapacity magnitude: 10;
		addFixed: #reloadTime magnitude: 2.45;
		addFixed: #optimalRange magnitude: 55;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameRifles >> policeMk17 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Police MK17';
		type: #rifle;
		addFixed: #weaponDamage magnitude: 145850;
		addFixed: #rateOfFire magnitude: 275;
		addFixed: #magazineCapacity magnitude: 10;
		addFixed: #reloadTime magnitude: 2.45;
		addFixed: #optimalRange magnitude: 55;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameRifles >> policeMk17Replica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Police MK17 Replica';
		type: #rifle;
		addFixed: #weaponDamage magnitude: 145850;
		addFixed: #rateOfFire magnitude: 275;
		addFixed: #magazineCapacity magnitude: 10;
		addFixed: #reloadTime magnitude: 2.45;
		addFixed: #optimalRange magnitude: 55;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameRifles >> resoluteMk47 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Resolute Mk47';
		type: #rifle;
		addFixed: #weaponDamage magnitude: 124901;
		addFixed: #rateOfFire magnitude: 300;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 1.94;
		addFixed: #optimalRange magnitude: 55;
		yourself
]

{ #category : 'weapon type' }
CGThatGameRifles >> rifle [
	<itemTypeDefinition>
	^ self baseWeaponType
		label: 'Rifle';
		addFixed: #headshotDamage magnitude: 0.80;
		addMajor: #criticalHitDamage maximum: 0.34;
		addTalentPool: #rifleTalents;
		yourself
]

{ #category : 'weapons' }
CGThatGameRifles >> sig716 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'SIG 716';
		type: #rifle;
		addFixed: #weaponDamage magnitude: 121258;
		addFixed: #rateOfFire magnitude: 320;
		addFixed: #magazineCapacity magnitude: 20;
		addFixed: #reloadTime magnitude: 2.68;
		addFixed: #optimalRange magnitude: 45;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameRifles >> sig716Cqb [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'SIG 716 CQB';
		type: #rifle;
		addFixed: #weaponDamage magnitude: 125865;
		addFixed: #rateOfFire magnitude: 320;
		addFixed: #magazineCapacity magnitude: 20;
		addFixed: #reloadTime magnitude: 2.63;
		addFixed: #optimalRange magnitude: 45;
		yourself
]

{ #category : 'weapons' }
CGThatGameRifles >> sig716Replica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'SIG 716 Replica';
		type: #rifle;
		addFixed: #weaponDamage magnitude: 121258;
		addFixed: #rateOfFire magnitude: 320;
		addFixed: #magazineCapacity magnitude: 20;
		addFixed: #reloadTime magnitude: 2.68;
		addFixed: #optimalRange magnitude: 45;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameRifles >> socomM1a [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Socom M1A';
		type: #rifle;
		addFixed: #weaponDamage magnitude: 129179.5;
		addFixed: #rateOfFire magnitude: 320;
		addFixed: #magazineCapacity magnitude: 10;
		addFixed: #reloadTime magnitude: 2.32;
		addFixed: #optimalRange magnitude: 60;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameRifles >> uic15Mod2 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'UIC15 MOD2';
		type: #rifle;
		addFixed: #weaponDamage magnitude: 150316;
		addFixed: #rateOfFire magnitude: 240;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 1.73;
		addFixed: #optimalRange magnitude: 60;
		yourself
]

{ #category : 'weapons' }
CGThatGameRifles >> urbanMdr [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Urban MDR';
		type: #rifle;
		addFixed: #weaponDamage magnitude: 102970;
		addFixed: #rateOfFire magnitude: 380;
		addFixed: #magazineCapacity magnitude: 20;
		addFixed: #reloadTime magnitude: 2.85;
		addFixed: #optimalRange magnitude: 60;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		addTalentPool: #optimistAndRangerTalents;
		yourself
]

{ #category : 'weapons' }
CGThatGameRifles >> urbanMdrReplica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Urban MDR Replica';
		type: #rifle;
		addFixed: #weaponDamage magnitude: 102970;
		addFixed: #rateOfFire magnitude: 380;
		addFixed: #magazineCapacity magnitude: 20;
		addFixed: #reloadTime magnitude: 2.85;
		addFixed: #optimalRange magnitude: 60;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameRifles >> usc45Acp [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'USC .45 ACP';
		type: #rifle;
		addFixed: #weaponDamage magnitude: 97742.5;
		addFixed: #rateOfFire magnitude: 420;
		addFixed: #magazineCapacity magnitude: 20;
		addFixed: #reloadTime magnitude: 2.88;
		addFixed: #optimalRange magnitude: 55;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameRifles >> usc45AcpReplica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'USC .45 ACP Replica';
		type: #rifle;
		addFixed: #weaponDamage magnitude: 97742.5;
		addFixed: #rateOfFire magnitude: 420;
		addFixed: #magazineCapacity magnitude: 20;
		addFixed: #reloadTime magnitude: 2.88;
		addFixed: #optimalRange magnitude: 55;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]
