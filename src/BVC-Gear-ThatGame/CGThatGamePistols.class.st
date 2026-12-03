"
Authors the base weapons in this ThatGame weapon family.
"
Class {
	#name : 'CGThatGamePistols',
	#superclass : 'CGThatGameBaseWeapons',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'weapons' }
CGThatGamePistols >> customPf45 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Custom PF45';
		type: #pistol;
		addFixed: #weaponDamage magnitude: 93962.5;
		addFixed: #rateOfFire magnitude: 370;
		addFixed: #magazineCapacity magnitude: 10;
		addFixed: #reloadTime magnitude: 1.77;
		addFixed: #optimalRange magnitude: 14;
		yourself
]

{ #category : 'weapons' }
CGThatGamePistols >> d50 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'D50';
		type: #pistol;
		addFixed: #weaponDamage magnitude: 189171.5;
		addFixed: #rateOfFire magnitude: 200;
		addFixed: #magazineCapacity magnitude: 8;
		addFixed: #reloadTime magnitude: 2.24;
		addFixed: #optimalRange magnitude: 18;
		addTalentPool: #optimistOnlyTalents;
		yourself
]

{ #category : 'weapons' }
CGThatGamePistols >> diceros [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Diceros';
		type: #pistol;
		addFixed: #weaponDamage magnitude: 204803;
		addFixed: #rateOfFire magnitude: 180;
		addFixed: #magazineCapacity magnitude: 6;
		addFixed: #reloadTime magnitude: 2;
		addFixed: #optimalRange magnitude: 18;
		yourself
]

{ #category : 'weapons' }
CGThatGamePistols >> dicerosReplica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Diceros Replica';
		type: #pistol;
		addFixed: #weaponDamage magnitude: 204803;
		addFixed: #rateOfFire magnitude: 180;
		addFixed: #magazineCapacity magnitude: 6;
		addFixed: #reloadTime magnitude: 2;
		addFixed: #optimalRange magnitude: 18;
		yourself
]

{ #category : 'weapons' }
CGThatGamePistols >> firstWavePf45 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'First Wave PF45';
		type: #pistol;
		addFixed: #weaponDamage magnitude: 100727.5;
		addFixed: #rateOfFire magnitude: 370;
		addFixed: #magazineCapacity magnitude: 10;
		addFixed: #reloadTime magnitude: 1.74;
		addFixed: #optimalRange magnitude: 14;
		yourself
]

{ #category : 'weapons' }
CGThatGamePistols >> kard45 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Kard-45';
		type: #pistol;
		addFixed: #weaponDamage magnitude: 114267;
		addFixed: #rateOfFire magnitude: 310;
		addFixed: #magazineCapacity magnitude: 10;
		addFixed: #reloadTime magnitude: 1.71;
		addFixed: #optimalRange magnitude: 12;
		yourself
]

{ #category : 'weapons' }
CGThatGamePistols >> m1911 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'M1911';
		type: #pistol;
		addFixed: #weaponDamage magnitude: 129884.5;
		addFixed: #rateOfFire magnitude: 310;
		addFixed: #magazineCapacity magnitude: 7;
		addFixed: #reloadTime magnitude: 2.24;
		addFixed: #optimalRange magnitude: 12;
		yourself
]

{ #category : 'weapons' }
CGThatGamePistols >> m45a1 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'M45A1';
		type: #pistol;
		addFixed: #weaponDamage magnitude: 117435.5;
		addFixed: #rateOfFire magnitude: 310;
		addFixed: #magazineCapacity magnitude: 7;
		addFixed: #reloadTime magnitude: 2.33;
		addFixed: #optimalRange magnitude: 12;
		addTalentPool: #optimistOnlyTalents;
		yourself
]

{ #category : 'weapons' }
CGThatGamePistols >> magnum586 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: '586 Magnum';
		type: #pistol;
		addFixed: #weaponDamage magnitude: 233278;
		addFixed: #rateOfFire magnitude: 160;
		addFixed: #magazineCapacity magnitude: 6;
		addFixed: #reloadTime magnitude: 2.54;
		addFixed: #optimalRange magnitude: 16;
		yourself
]

{ #category : 'weapons' }
CGThatGamePistols >> militaryM9 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Military M9';
		type: #pistol;
		addFixed: #weaponDamage magnitude: 102584.5;
		addFixed: #rateOfFire magnitude: 350;
		addFixed: #magazineCapacity magnitude: 15;
		addFixed: #reloadTime magnitude: 1.9;
		addFixed: #optimalRange magnitude: 16;
		yourself
]

{ #category : 'weapons' }
CGThatGamePistols >> militaryM9Replica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Military M9 Replica';
		type: #pistol;
		addFixed: #weaponDamage magnitude: 102584.5;
		addFixed: #rateOfFire magnitude: 350;
		addFixed: #magazineCapacity magnitude: 15;
		addFixed: #reloadTime magnitude: 1.9;
		addFixed: #optimalRange magnitude: 16;
		yourself
]

{ #category : 'weapons' }
CGThatGamePistols >> officersM9A1 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Officer''s M9 A1';
		type: #pistol;
		addFixed: #weaponDamage magnitude: 95697.5;
		addFixed: #rateOfFire magnitude: 350;
		addFixed: #magazineCapacity magnitude: 15;
		addFixed: #reloadTime magnitude: 1.96;
		addFixed: #optimalRange magnitude: 16;
		yourself
]

{ #category : 'weapon type' }
CGThatGamePistols >> pistol [
	<itemTypeDefinition>
	^ self baseWeaponType
		label: 'Pistol';
		addFixed: #headshotDamage magnitude: 1.0;
		configure: [ :type | type auxiliary: true ];
		addTalentPool: #pistolTalents;
		yourself
]

{ #category : 'weapons' }
CGThatGamePistols >> pistol93R [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: '93R';
		type: #pistol;
		addFixed: #weaponDamage magnitude: 52977.5;
		addFixed: #rateOfFire magnitude: 700;
		addFixed: #magazineCapacity magnitude: 20;
		addFixed: #reloadTime magnitude: 1.71;
		addFixed: #optimalRange magnitude: 12;
		addTalentPool: #optimistOnlyTalents;
		yourself
]

{ #category : 'weapons' }
CGThatGamePistols >> police686Magnum [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Police 686 Magnum';
		type: #pistol;
		addFixed: #weaponDamage magnitude: 233278;
		addFixed: #rateOfFire magnitude: 160;
		addFixed: #magazineCapacity magnitude: 6;
		addFixed: #reloadTime magnitude: 2.54;
		addFixed: #optimalRange magnitude: 16;
		yourself
]

{ #category : 'weapons' }
CGThatGamePistols >> police686MagnumReplica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Police 686 Magnum Replica';
		type: #pistol;
		addFixed: #weaponDamage magnitude: 233278;
		addFixed: #rateOfFire magnitude: 160;
		addFixed: #magazineCapacity magnitude: 6;
		addFixed: #reloadTime magnitude: 2.54;
		addFixed: #optimalRange magnitude: 16;
		yourself
]

{ #category : 'weapons' }
CGThatGamePistols >> px4StormTypeF [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Px4 Storm Type F';
		type: #pistol;
		addFixed: #weaponDamage magnitude: 91692;
		addFixed: #rateOfFire magnitude: 380;
		addFixed: #magazineCapacity magnitude: 14;
		addFixed: #reloadTime magnitude: 1.63;
		addFixed: #optimalRange magnitude: 12;
		yourself
]

{ #category : 'weapons' }
CGThatGamePistols >> px4StormTypeT [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Px4 Storm Type T';
		type: #pistol;
		addFixed: #weaponDamage magnitude: 91692;
		addFixed: #rateOfFire magnitude: 380;
		addFixed: #magazineCapacity magnitude: 14;
		addFixed: #reloadTime magnitude: 1.63;
		addFixed: #optimalRange magnitude: 12;
		yourself
]

{ #category : 'weapons' }
CGThatGamePistols >> px4StormTypeTReplica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Px4 Storm Type T Replica';
		type: #pistol;
		addFixed: #weaponDamage magnitude: 91692;
		addFixed: #rateOfFire magnitude: 380;
		addFixed: #magazineCapacity magnitude: 14;
		addFixed: #reloadTime magnitude: 1.63;
		addFixed: #optimalRange magnitude: 12;
		yourself
]

{ #category : 'weapons' }
CGThatGamePistols >> snubnosedDiceros [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Snubnosed Diceros';
		type: #pistol;
		addFixed: #weaponDamage magnitude: 211295;
		addFixed: #rateOfFire magnitude: 180;
		addFixed: #magazineCapacity magnitude: 6;
		addFixed: #reloadTime magnitude: 1.98;
		addFixed: #optimalRange magnitude: 18;
		yourself
]

{ #category : 'weapons' }
CGThatGamePistols >> tacticalM1911 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Tactical M1911';
		type: #pistol;
		addFixed: #weaponDamage magnitude: 117435.5;
		addFixed: #rateOfFire magnitude: 310;
		addFixed: #magazineCapacity magnitude: 7;
		addFixed: #reloadTime magnitude: 2.33;
		addFixed: #optimalRange magnitude: 12;
		yourself
]

{ #category : 'weapons' }
CGThatGamePistols >> tacticalM1911Replica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Tactical M1911 Replica';
		type: #pistol;
		addFixed: #weaponDamage magnitude: 117435.5;
		addFixed: #rateOfFire magnitude: 310;
		addFixed: #magazineCapacity magnitude: 7;
		addFixed: #reloadTime magnitude: 2.33;
		addFixed: #optimalRange magnitude: 12;
		yourself
]

{ #category : 'weapons' }
CGThatGamePistols >> x45 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'X-45';
		type: #pistol;
		addFixed: #weaponDamage magnitude: 88321;
		addFixed: #rateOfFire magnitude: 400;
		addFixed: #magazineCapacity magnitude: 15;
		addFixed: #reloadTime magnitude: 1.99;
		addFixed: #optimalRange magnitude: 16;
		yourself
]

{ #category : 'weapons' }
CGThatGamePistols >> x45Tactical [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'X-45 Tactical';
		type: #pistol;
		addFixed: #weaponDamage magnitude: 88321;
		addFixed: #rateOfFire magnitude: 400;
		addFixed: #magazineCapacity magnitude: 15;
		addFixed: #reloadTime magnitude: 1.99;
		addFixed: #optimalRange magnitude: 16;
		yourself
]

{ #category : 'weapons' }
CGThatGamePistols >> x45TacticalReplica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'X-45 Tactical Replica';
		type: #pistol;
		addFixed: #weaponDamage magnitude: 88321;
		addFixed: #rateOfFire magnitude: 400;
		addFixed: #magazineCapacity magnitude: 15;
		addFixed: #reloadTime magnitude: 1.99;
		addFixed: #optimalRange magnitude: 16;
		yourself
]
