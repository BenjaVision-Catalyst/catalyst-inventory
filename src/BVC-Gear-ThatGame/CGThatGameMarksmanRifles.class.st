"
Authors the base weapons in this ThatGame weapon family.
"
Class {
	#name : 'CGThatGameMarksmanRifles',
	#superclass : 'CGThatGameBaseWeapons',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> classicM44Carbine [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Classic M44 Carbine';
		type: #marksmanRifle;
		addFixed: #weaponDamage magnitude: 433563.5;
		addFixed: #rateOfFire magnitude: 55;
		addFixed: #magazineCapacity magnitude: 5;
		addFixed: #reloadTime magnitude: 4.29;
		addFixed: #optimalRange magnitude: 50;
		yourself
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> classicM44CarbineReplica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Classic M44 Carbine Replica';
		type: #marksmanRifle;
		addFixed: #weaponDamage magnitude: 433563.5;
		addFixed: #rateOfFire magnitude: 55;
		addFixed: #magazineCapacity magnitude: 5;
		addFixed: #reloadTime magnitude: 4.29;
		addFixed: #optimalRange magnitude: 50;
		yourself
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> covertSrs [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Covert SRS';
		type: #marksmanRifle;
		addFixed: #weaponDamage magnitude: 409357;
		addFixed: #rateOfFire magnitude: 60;
		addFixed: #magazineCapacity magnitude: 7;
		addFixed: #reloadTime magnitude: 4.29;
		addFixed: #optimalRange magnitude: 60;
		yourself
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> customM44 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Custom M44';
		type: #marksmanRifle;
		addFixed: #weaponDamage magnitude: 417692;
		addFixed: #rateOfFire magnitude: 55;
		addFixed: #magazineCapacity magnitude: 5;
		addFixed: #reloadTime magnitude: 4.29;
		addFixed: #optimalRange magnitude: 50;
		yourself
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> g28 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'G28';
		type: #marksmanRifle;
		addFixed: #weaponDamage magnitude: 206425;
		addFixed: #rateOfFire magnitude: 180;
		addFixed: #magazineCapacity magnitude: 20;
		addFixed: #reloadTime magnitude: 3.6;
		addFixed: #optimalRange magnitude: 50;
		yourself
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> huntingM44 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Hunting M44';
		type: #marksmanRifle;
		addFixed: #weaponDamage magnitude: 428664;
		addFixed: #rateOfFire magnitude: 55;
		addFixed: #magazineCapacity magnitude: 5;
		addFixed: #reloadTime magnitude: 4.29;
		addFixed: #optimalRange magnitude: 50;
		yourself
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> m700Carbon [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'M700 Carbon';
		type: #marksmanRifle;
		addFixed: #weaponDamage magnitude: 412516;
		addFixed: #rateOfFire magnitude: 55;
		addFixed: #magazineCapacity magnitude: 7;
		addFixed: #reloadTime magnitude: 3.98;
		addFixed: #optimalRange magnitude: 50;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> m700CarbonReplica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'M700 Carbon Replica';
		type: #marksmanRifle;
		addFixed: #weaponDamage magnitude: 412516;
		addFixed: #rateOfFire magnitude: 55;
		addFixed: #magazineCapacity magnitude: 7;
		addFixed: #reloadTime magnitude: 3.96;
		addFixed: #optimalRange magnitude: 50;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> m700Tactical [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'M700 Tactical';
		type: #marksmanRifle;
		addFixed: #weaponDamage magnitude: 412516;
		addFixed: #rateOfFire magnitude: 55;
		addFixed: #magazineCapacity magnitude: 7;
		addFixed: #reloadTime magnitude: 3.98;
		addFixed: #optimalRange magnitude: 50;
		yourself
]

{ #category : 'weapon type' }
CGThatGameMarksmanRifles >> marksmanRifle [
	<itemTypeDefinition>
	^ self baseWeaponType
		label: 'Marksman Rifle';
		addFixed: #headshotDamage magnitude: 0;
		addMajor: #headshotDamage maximum: 1.11;
		addTalentPool: #marksmanRifleTalents;
		yourself
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> model700 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Model 700';
		type: #marksmanRifle;
		addFixed: #weaponDamage magnitude: 441569.5;
		addFixed: #rateOfFire magnitude: 55;
		addFixed: #magazineCapacity magnitude: 7;
		addFixed: #reloadTime magnitude: 7.05;
		addFixed: #optimalRange magnitude: 50;
		addTalentPool: #rangerOnlyTalents;
		yourself
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> model700Replica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Model 700 Replica';
		type: #marksmanRifle;
		addFixed: #weaponDamage magnitude: 441569.5;
		addFixed: #rateOfFire magnitude: 55;
		addFixed: #magazineCapacity magnitude: 7;
		addFixed: #reloadTime magnitude: 7.05;
		addFixed: #optimalRange magnitude: 50;
		yourself
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> paratrooperSvd [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Paratrooper SVD';
		type: #marksmanRifle;
		addFixed: #weaponDamage magnitude: 156662.5;
		addFixed: #rateOfFire magnitude: 260;
		addFixed: #magazineCapacity magnitude: 10;
		addFixed: #reloadTime magnitude: 2.85;
		addFixed: #optimalRange magnitude: 50;
		addTalentPool: #rangerOnlyTalents;
		yourself
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> socomMk20Ssr [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'SOCOM Mk20 SSR';
		type: #marksmanRifle;
		addFixed: #weaponDamage magnitude: 145850;
		addFixed: #rateOfFire magnitude: 275;
		addFixed: #magazineCapacity magnitude: 20;
		addFixed: #reloadTime magnitude: 4.99;
		addFixed: #optimalRange magnitude: 55;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> socomMk20SsrReplica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'SOCOM MK20 SSR Replica';
		type: #marksmanRifle;
		addFixed: #weaponDamage magnitude: 145850;
		addFixed: #rateOfFire magnitude: 275;
		addFixed: #magazineCapacity magnitude: 20;
		addFixed: #reloadTime magnitude: 4.99;
		addFixed: #optimalRange magnitude: 55;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> sr1 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'SR-1';
		type: #marksmanRifle;
		addFixed: #weaponDamage magnitude: 409357;
		addFixed: #rateOfFire magnitude: 60;
		addFixed: #magazineCapacity magnitude: 5;
		addFixed: #reloadTime magnitude: 3.15;
		addFixed: #optimalRange magnitude: 50;
		addTalentPool: #rangerOnlyTalents;
		yourself
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> sr1Replica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'SR-1 Replica';
		type: #marksmanRifle;
		addFixed: #weaponDamage magnitude: 409357;
		addFixed: #rateOfFire magnitude: 60;
		addFixed: #magazineCapacity magnitude: 5;
		addFixed: #reloadTime magnitude: 3.15;
		addFixed: #optimalRange magnitude: 50;
		yourself
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> srsA1 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'SRS A1';
		type: #marksmanRifle;
		addFixed: #weaponDamage magnitude: 409357;
		addFixed: #rateOfFire magnitude: 60;
		addFixed: #magazineCapacity magnitude: 7;
		addFixed: #reloadTime magnitude: 4.29;
		addFixed: #optimalRange magnitude: 60;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> srsA1Replica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'SRS A1 Replica';
		type: #marksmanRifle;
		addFixed: #weaponDamage magnitude: 409357;
		addFixed: #rateOfFire magnitude: 60;
		addFixed: #magazineCapacity magnitude: 7;
		addFixed: #reloadTime magnitude: 4.29;
		addFixed: #optimalRange magnitude: 60;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> surplusSvd [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Surplus SVD';
		type: #marksmanRifle;
		addFixed: #weaponDamage magnitude: 156662.5;
		addFixed: #rateOfFire magnitude: 260;
		addFixed: #magazineCapacity magnitude: 10;
		addFixed: #reloadTime magnitude: 2.85;
		addFixed: #optimalRange magnitude: 50;
		yourself
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> tactical308 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Tactical .308';
		type: #marksmanRifle;
		addFixed: #weaponDamage magnitude: 403809.5;
		addFixed: #rateOfFire magnitude: 90;
		addFixed: #magazineCapacity magnitude: 7;
		addFixed: #reloadTime magnitude: 3.04;
		addFixed: #optimalRange magnitude: 50;
		yourself
]
