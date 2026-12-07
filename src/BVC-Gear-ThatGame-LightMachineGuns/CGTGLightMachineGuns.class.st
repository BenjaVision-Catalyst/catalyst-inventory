"
Authors the base weapons in this ThatGame weapon family.
"
Class {
	#name : 'CGTGLightMachineGuns',
	#superclass : 'CGTGBaseWeapons',
	#category : 'BVC-Gear-ThatGame-LightMachineGuns',
	#package : 'BVC-Gear-ThatGame-LightMachineGuns'
}

{ #category : 'weapons' }
CGTGLightMachineGuns >> blackMarketM60E6 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Black Market M60 E6';
		type: #lightMachineGun;
		addFixed: #weaponDamage magnitude: 65233.5;
		addFixed: #rateOfFire magnitude: 600;
		addFixed: #magazineCapacity magnitude: 100;
		addFixed: #reloadTime magnitude: 3.85;
		addFixed: #optimalRange magnitude: 40;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGTGLightMachineGuns >> blackMarketM60E6Replica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Black Market M60 E6 Replica';
		type: #lightMachineGun;
		addFixed: #weaponDamage magnitude: 65233.5;
		addFixed: #rateOfFire magnitude: 600;
		addFixed: #magazineCapacity magnitude: 100;
		addFixed: #reloadTime magnitude: 3.85;
		addFixed: #optimalRange magnitude: 40;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGTGLightMachineGuns >> blackMarketRpk74 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Black Market RPK-74';
		type: #lightMachineGun;
		addFixed: #weaponDamage magnitude: 71538;
		addFixed: #rateOfFire magnitude: 600;
		addFixed: #magazineCapacity magnitude: 40;
		addFixed: #reloadTime magnitude: 4;
		addFixed: #optimalRange magnitude: 30;
		yourself
]

{ #category : 'weapons' }
CGTGLightMachineGuns >> blackMarketRpk74Replica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Black Market RPK-74 Replica';
		type: #lightMachineGun;
		addFixed: #weaponDamage magnitude: 71538;
		addFixed: #rateOfFire magnitude: 600;
		addFixed: #magazineCapacity magnitude: 40;
		addFixed: #reloadTime magnitude: 4;
		addFixed: #optimalRange magnitude: 30;
		yourself
]

{ #category : 'weapons' }
CGTGLightMachineGuns >> classicM60 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Classic M60';
		type: #lightMachineGun;
		addFixed: #weaponDamage magnitude: 67711;
		addFixed: #rateOfFire magnitude: 600;
		addFixed: #magazineCapacity magnitude: 100;
		addFixed: #reloadTime magnitude: 3.75;
		addFixed: #optimalRange magnitude: 40;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGTGLightMachineGuns >> classicM60Replica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Classic M60 Replica';
		type: #lightMachineGun;
		addFixed: #weaponDamage magnitude: 67711;
		addFixed: #rateOfFire magnitude: 600;
		addFixed: #magazineCapacity magnitude: 100;
		addFixed: #reloadTime magnitude: 3.75;
		addFixed: #optimalRange magnitude: 40;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGTGLightMachineGuns >> classicRpk74 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Classic RPK-74';
		type: #lightMachineGun;
		addFixed: #weaponDamage magnitude: 71538;
		addFixed: #rateOfFire magnitude: 600;
		addFixed: #magazineCapacity magnitude: 40;
		addFixed: #reloadTime magnitude: 4;
		addFixed: #optimalRange magnitude: 30;
		addTalentPool: #optimistAndFastHandsTalents;
		yourself
]

{ #category : 'weapons' }
CGTGLightMachineGuns >> customL86A2 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Custom L86 A2';
		type: #lightMachineGun;
		addFixed: #weaponDamage magnitude: 61096.5;
		addFixed: #rateOfFire magnitude: 700;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 3.18;
		addFixed: #optimalRange magnitude: 30;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGTGLightMachineGuns >> customL86A2Replica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Custom L86 A2 Replica';
		type: #lightMachineGun;
		addFixed: #weaponDamage magnitude: 61096.5;
		addFixed: #rateOfFire magnitude: 700;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 3.18;
		addFixed: #optimalRange magnitude: 30;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'factory mods' }
CGTGLightMachineGuns >> fixedMuzzle [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Fixed Muzzle';
		yourself
]

{ #category : 'factory mods' }
CGTGLightMachineGuns >> fixedMuzzleType [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Fixed Muzzle';
		addSocketInterface: #fixedMuzzle;
		yourself
]

{ #category : 'factory mods' }
CGTGLightMachineGuns >> fixedOptic [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Fixed Optic';
		yourself
]

{ #category : 'factory mods' }
CGTGLightMachineGuns >> fixedOpticType [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Fixed Optic';
		addSocketInterface: #fixedOptic;
		yourself
]

{ #category : 'weapons' }
CGTGLightMachineGuns >> hkGr9 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'HK GR9';
		type: #lightMachineGun;
		addFixed: #weaponDamage magnitude: 49480;
		addFixed: #rateOfFire magnitude: 750;
		addFixed: #magazineCapacity magnitude: 200;
		addFixed: #reloadTime magnitude: 3.63;
		addFixed: #optimalRange magnitude: 35;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #hkGr9BuiltInScope;
		yourself
]

{ #category : 'factory mods' }
CGTGLightMachineGuns >> hkGr9BuiltInScope [
	<modDefinition>
	^ CGItemSpec new
		itemClass: CGMod;
		type: #fixedOpticType;
		label: 'HK GR9 Built-in Scope';
		configure: [ :mod | mod reusable: false ];
		addFixed: #criticalHitChance magnitude: 0.05;
		addGameplayRule: #hkGr9ScopeBonus;
		yourself
]

{ #category : 'factory mods' }
CGTGLightMachineGuns >> hkGr9ScopeBonus [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #criticalHitChance
		to: #criticalHitChance
		operation: #flat
		group: nil
		scope: CGStatScope equippedItem
]

{ #category : 'weapons' }
CGTGLightMachineGuns >> infantryMg5 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Infantry MG5';
		type: #lightMachineGun;
		addFixed: #weaponDamage magnitude: 52333.5;
		addFixed: #rateOfFire magnitude: 800;
		addFixed: #magazineCapacity magnitude: 50;
		addFixed: #reloadTime magnitude: 3.01;
		addFixed: #optimalRange magnitude: 35;
		yourself
]

{ #category : 'weapons' }
CGTGLightMachineGuns >> infantryMg5Replica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Infantry MG5 Replica';
		type: #lightMachineGun;
		addFixed: #weaponDamage magnitude: 52333.5;
		addFixed: #rateOfFire magnitude: 800;
		addFixed: #magazineCapacity magnitude: 50;
		addFixed: #reloadTime magnitude: 3.01;
		addFixed: #optimalRange magnitude: 35;
		yourself
]

{ #category : 'weapons' }
CGTGLightMachineGuns >> iwiNegev [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'IWI NEGEV';
		type: #lightMachineGun;
		addFixed: #weaponDamage magnitude: 54604;
		addFixed: #rateOfFire magnitude: 750;
		addFixed: #magazineCapacity magnitude: 100;
		addFixed: #reloadTime magnitude: 4;
		addFixed: #optimalRange magnitude: 40;
		yourself
]

{ #category : 'weapon type' }
CGTGLightMachineGuns >> lightMachineGun [
	<itemTypeDefinition>
	^ self baseWeaponType
		label: 'Light Machine Gun';
		addFixed: #headshotDamage magnitude: 0.65;
		addMajor: #damageToTargetsOutOfCover maximum: 0.12;
		addTalentPool: #lightMachineGunTalents;
		configure: [ :type | type defaultModelAssetPath: CGTGWeaponModels rifle ];
		yourself
]

{ #category : 'weapons' }
CGTGLightMachineGuns >> m249B [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'M249 B';
		type: #lightMachineGun;
		addFixed: #weaponDamage magnitude: 48300;
		addFixed: #rateOfFire magnitude: 850;
		addFixed: #magazineCapacity magnitude: 100;
		addFixed: #reloadTime magnitude: 4.54;
		addFixed: #optimalRange magnitude: 35;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		addTalentPool: #optimistAndFastHandsTalents;
		yourself
]

{ #category : 'weapons' }
CGTGLightMachineGuns >> mg5 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'MG5';
		type: #lightMachineGun;
		addFixed: #weaponDamage magnitude: 54322;
		addFixed: #rateOfFire magnitude: 800;
		addFixed: #magazineCapacity magnitude: 50;
		addFixed: #reloadTime magnitude: 2.96;
		addFixed: #optimalRange magnitude: 35;
		addTalentPool: #optimistAndFastHandsTalents;
		yourself
]

{ #category : 'weapons' }
CGTGLightMachineGuns >> militaryL86Lsw [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Military L86 LSW';
		type: #lightMachineGun;
		addFixed: #weaponDamage magnitude: 61096.5;
		addFixed: #rateOfFire magnitude: 700;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 3.18;
		addFixed: #optimalRange magnitude: 30;
		yourself
]

{ #category : 'weapons' }
CGTGLightMachineGuns >> militaryM60E4 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Military M60 E4';
		type: #lightMachineGun;
		addFixed: #weaponDamage magnitude: 65233.5;
		addFixed: #rateOfFire magnitude: 600;
		addFixed: #magazineCapacity magnitude: 100;
		addFixed: #reloadTime magnitude: 3.85;
		addFixed: #optimalRange magnitude: 40;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGTGLightMachineGuns >> militaryMk46 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Military MK46';
		type: #lightMachineGun;
		addFixed: #weaponDamage magnitude: 48300;
		addFixed: #rateOfFire magnitude: 850;
		addFixed: #magazineCapacity magnitude: 100;
		addFixed: #reloadTime magnitude: 4.54;
		addFixed: #optimalRange magnitude: 35;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGTGLightMachineGuns >> militaryMk46Replica [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Military MK46 Replica';
		type: #lightMachineGun;
		addFixed: #weaponDamage magnitude: 48300;
		addFixed: #rateOfFire magnitude: 850;
		addFixed: #magazineCapacity magnitude: 100;
		addFixed: #reloadTime magnitude: 4.54;
		addFixed: #optimalRange magnitude: 35;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]

{ #category : 'weapons' }
CGTGLightMachineGuns >> militaryRpk74 [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Military RPK-74';
		type: #lightMachineGun;
		addFixed: #weaponDamage magnitude: 71538;
		addFixed: #rateOfFire magnitude: 600;
		addFixed: #magazineCapacity magnitude: 40;
		addFixed: #reloadTime magnitude: 4;
		addFixed: #optimalRange magnitude: 30;
		yourself
]

{ #category : 'weapons' }
CGTGLightMachineGuns >> stonerLamg [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Stoner LAMG';
		type: #lightMachineGun;
		addFixed: #weaponDamage magnitude: 62361;
		addFixed: #rateOfFire magnitude: 580;
		addFixed: #magazineCapacity magnitude: 200;
		addFixed: #reloadTime magnitude: 3;
		addFixed: #optimalRange magnitude: 40;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #stonerLamgFactoryMuzzle;
		yourself
]

{ #category : 'factory mods' }
CGTGLightMachineGuns >> stonerLamgFactoryMuzzle [
	<modDefinition>
	^ CGItemSpec new
		itemClass: CGMod;
		type: #fixedMuzzleType;
		label: 'Stoner LAMG Factory Muzzle';
		configure: [ :mod | mod reusable: false ];
		addFixed: #stability magnitude: 0.30;
		addGameplayRule: #stonerLamgMuzzleBonus;
		yourself
]

{ #category : 'factory mods' }
CGTGLightMachineGuns >> stonerLamgMuzzleBonus [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #stability
		to: #stability
		operation: #flat
		group: nil
		scope: CGStatScope equippedItem
]

{ #category : 'weapons' }
CGTGLightMachineGuns >> tacticalM249Para [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'Tactical M249 Para';
		type: #lightMachineGun;
		addFixed: #weaponDamage magnitude: 48300;
		addFixed: #rateOfFire magnitude: 850;
		addFixed: #magazineCapacity magnitude: 100;
		addFixed: #reloadTime magnitude: 4.54;
		addFixed: #optimalRange magnitude: 35;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
]
