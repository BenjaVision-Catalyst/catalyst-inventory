"
Authors the base weapons in this ThatGame weapon family.
"
Class {
	#name : 'CGThatGameAssaultRifles',
	#superclass : 'CGThatGameBaseWeapons',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'weapons' }
CGThatGameAssaultRifles >> acr [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'ACR';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 58896.5;
		addFixed: #rateOfFire magnitude: 650;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 1.91;
		addFixed: #optimalRange magnitude: 31;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> acrE [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'ACR-E';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 58896.5;
		addFixed: #rateOfFire magnitude: 650;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 1.91;
		addFixed: #optimalRange magnitude: 31;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> akM [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'AK-M';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 67175;
		addFixed: #rateOfFire magnitude: 600;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.3;
		addFixed: #optimalRange magnitude: 27;
		addTalentPool: #optimistOnlyTalents;
		yourself
]

{ #category : 'weapon type' }
CGThatGameAssaultRifles >> assaultRifle [
	<itemTypeDefinition>
	^ self baseWeaponType
		label: 'Assault Rifle';
		addFixed: #headshotDamage magnitude: 0.55;
		addMajor: #healthDamage maximum: 0.21;
		addTalentPool: #assaultRifleTalents;
		yourself
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> augA3Cqc [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'AUG A3-CQC';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 57218;
		addFixed: #rateOfFire magnitude: 680;
		addFixed: #magazineCapacity magnitude: 42;
		addFixed: #reloadTime magnitude: 2.16;
		addFixed: #optimalRange magnitude: 26;
		yourself
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> blackMarketAkM [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Black Market AK-M';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 64716.5;
		addFixed: #rateOfFire magnitude: 600;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.3;
		addFixed: #optimalRange magnitude: 27;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> blackMarketAkMReplica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Black Market AK-M Replica';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 64716.5;
		addFixed: #rateOfFire magnitude: 600;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.3;
		addFixed: #optimalRange magnitude: 27;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> carbine7 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Carbine 7';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 49790;
		addFixed: #rateOfFire magnitude: 790;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.02;
		addFixed: #optimalRange magnitude: 28;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> ctar21 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'CTAR-21';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 44802;
		addFixed: #rateOfFire magnitude: 900;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.39;
		addFixed: #optimalRange magnitude: 32;
		yourself
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> customP416G3 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Custom P416 G3';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 47364.5;
		addFixed: #rateOfFire magnitude: 850;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.34;
		addFixed: #optimalRange magnitude: 26;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> f2000 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'F2000';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 49104;
		addFixed: #rateOfFire magnitude: 850;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.4;
		addFixed: #optimalRange magnitude: 31;
		yourself
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> f2000Replica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'F2000 Replica';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 49104;
		addFixed: #rateOfFire magnitude: 850;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.4;
		addFixed: #optimalRange magnitude: 31;
		yourself
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> fal [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'FAL';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 57646;
		addFixed: #rateOfFire magnitude: 700;
		addFixed: #magazineCapacity magnitude: 20;
		addFixed: #reloadTime magnitude: 2.14;
		addFixed: #optimalRange magnitude: 35;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> falSa58 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'FAL SA-58';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 57646;
		addFixed: #rateOfFire magnitude: 700;
		addFixed: #magazineCapacity magnitude: 20;
		addFixed: #reloadTime magnitude: 2.14;
		addFixed: #optimalRange magnitude: 35;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> falSa58Para [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'FAL SA-58 Para';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 57646;
		addFixed: #rateOfFire magnitude: 700;
		addFixed: #magazineCapacity magnitude: 20;
		addFixed: #reloadTime magnitude: 2.14;
		addFixed: #optimalRange magnitude: 35;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> falSa58ParaReplica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'FAL SA-58 Para Replica';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 57646;
		addFixed: #rateOfFire magnitude: 700;
		addFixed: #magazineCapacity magnitude: 20;
		addFixed: #reloadTime magnitude: 2.14;
		addFixed: #optimalRange magnitude: 35;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> famas2010 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'FAMAS 2010';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 45272.5;
		addFixed: #rateOfFire magnitude: 900;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.49;
		addFixed: #optimalRange magnitude: 26;
		addTalentPool: #optimistOnlyTalents;
		yourself
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> famas2010Replica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'FAMAS 2010 Replica';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 45272.5;
		addFixed: #rateOfFire magnitude: 900;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.49;
		addFixed: #optimalRange magnitude: 26;
		yourself
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> g36C [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'G36 C';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 52564;
		addFixed: #rateOfFire magnitude: 750;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.34;
		addFixed: #optimalRange magnitude: 35;
		yourself
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> g36Enhanced [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'G36 Enhanced';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 52564;
		addFixed: #rateOfFire magnitude: 750;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.34;
		addFixed: #optimalRange magnitude: 35;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> g36EnhancedReplica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'G36 Enhanced Replica';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 52564;
		addFixed: #rateOfFire magnitude: 750;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.34;
		addFixed: #optimalRange magnitude: 35;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> honeyBadger [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Honey Badger';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 51271;
		addFixed: #rateOfFire magnitude: 800;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.06;
		addFixed: #optimalRange magnitude: 28;
		yourself
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> militaryAkM [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Military AK-M';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 64716.5;
		addFixed: #rateOfFire magnitude: 600;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.3;
		addFixed: #optimalRange magnitude: 27;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> militaryG36 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Military G36';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 52564;
		addFixed: #rateOfFire magnitude: 750;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.34;
		addFixed: #optimalRange magnitude: 35;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> militaryP416 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Military P416';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 47364.5;
		addFixed: #rateOfFire magnitude: 850;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.34;
		addFixed: #optimalRange magnitude: 26;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> mk16 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Mk16';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 59221;
		addFixed: #rateOfFire magnitude: 650;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.02;
		addFixed: #optimalRange magnitude: 31;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> pdr [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'PDR';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 57617.5;
		addFixed: #rateOfFire magnitude: 700;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.04;
		addFixed: #optimalRange magnitude: 31;
		yourself
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> policeM4 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Police M4';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 46917.5;
		addFixed: #rateOfFire magnitude: 850;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.24;
		addFixed: #optimalRange magnitude: 31;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> policeM4Replica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Police M4 Replica';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 46917.5;
		addFixed: #rateOfFire magnitude: 850;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.24;
		addFixed: #optimalRange magnitude: 31;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> sigSauer556 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Sig Sauer 556';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 55934.5;
		addFixed: #rateOfFire magnitude: 700;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.17;
		addFixed: #optimalRange magnitude: 28;
		yourself
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> socomMk16 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'SOCOM Mk16';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 59221;
		addFixed: #rateOfFire magnitude: 650;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.02;
		addFixed: #optimalRange magnitude: 31;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> tacticalMk16 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Tactical Mk 16';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 59221;
		addFixed: #rateOfFire magnitude: 650;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.02;
		addFixed: #optimalRange magnitude: 31;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		addTalentPool: #optimistOnlyTalents;
		yourself
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> tacticalMk16Replica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Tactical Mk 16 Replica';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 59221;
		addFixed: #rateOfFire magnitude: 650;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.02;
		addFixed: #optimalRange magnitude: 31;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> tkb408 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'TKB-408';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 63508.5;
		addFixed: #rateOfFire magnitude: 600;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 1.87;
		addFixed: #optimalRange magnitude: 27;
		yourself
]
