"
Authors the modification types and socket interfaces used by ThatGame weapon modifications.
"
Class {
	#name : 'CGThatGameWeaponModTypes',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'modification types' }
CGThatGameWeaponModTypes >> ammunitionBeltMod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Ammunition Belt Modification';
		addSocketInterface: #ammunitionBelt;
		yourself
]

{ #category : 'modification types' }
CGThatGameWeaponModTypes >> anyRailOptic [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Long, Short or Micro Rail Optic';
		addSocketInterface: #longOpticsRail;
		addSocketInterface: #shortOpticsRail;
		addSocketInterface: #microOpticsRail;
		yourself
]

{ #category : 'modification types' }
CGThatGameWeaponModTypes >> integratedMagazineMod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Integrated Magazine Modification';
		addSocketInterface: #integratedMagazine;
		yourself
]

{ #category : 'modification types' }
CGThatGameWeaponModTypes >> ironSightsMod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Iron Sights Modification';
		addSocketInterface: #ironSights;
		yourself
]

{ #category : 'modification types' }
CGThatGameWeaponModTypes >> longOpticsRailMod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Long Optics Rail Modification';
		addSocketInterface: #longOpticsRail;
		yourself
]

{ #category : 'modification types' }
CGThatGameWeaponModTypes >> longOrShortOptic [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Long or Short Rail Optic';
		addSocketInterface: #longOpticsRail;
		addSocketInterface: #shortOpticsRail;
		yourself
]

{ #category : 'modification types' }
CGThatGameWeaponModTypes >> longOrShortUnderbarrelMod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Long or Short Underbarrel Modification';
		addSocketInterface: #longUnderbarrelRail;
		addSocketInterface: #shortUnderbarrelRail;
		yourself
]

{ #category : 'modification types' }
CGThatGameWeaponModTypes >> longUnderbarrelRailMod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Long Underbarrel Rail Modification';
		addSocketInterface: #longUnderbarrelRail;
		yourself
]

{ #category : 'interfaces' }
CGThatGameWeaponModTypes >> magazine45 [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: '.45 ACP Magazine';
		yourself
]

{ #category : 'modification types' }
CGThatGameWeaponModTypes >> magazine45Mod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: '.45 ACP Magazine Modification';
		addSocketInterface: #magazine45;
		yourself
]

{ #category : 'modification types' }
CGThatGameWeaponModTypes >> magazine556Mod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: '5.56 Magazine Modification';
		addSocketInterface: #magazine556;
		yourself
]

{ #category : 'modification types' }
CGThatGameWeaponModTypes >> magazine762Mod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: '7.62 Magazine Modification';
		addSocketInterface: #magazine762;
		yourself
]

{ #category : 'interfaces' }
CGThatGameWeaponModTypes >> magazine9mm [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: '9mm Magazine';
		yourself
]

{ #category : 'modification types' }
CGThatGameWeaponModTypes >> magazine9mmMod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: '9mm Magazine Modification';
		addSocketInterface: #magazine9mm;
		yourself
]

{ #category : 'modification types' }
CGThatGameWeaponModTypes >> marksman762MagazineMod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Marksman 7.62 Magazine Modification';
		addSocketInterface: #marksman762Magazine;
		yourself
]

{ #category : 'interfaces' }
CGThatGameWeaponModTypes >> muzzle45 [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: '.45 Muzzle';
		yourself
]

{ #category : 'modification types' }
CGThatGameWeaponModTypes >> muzzle45Mod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: '.45 Muzzle Modification';
		addSocketInterface: #muzzle45;
		yourself
]

{ #category : 'interfaces' }
CGThatGameWeaponModTypes >> muzzle556 [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: '5.56 Muzzle';
		yourself
]

{ #category : 'modification types' }
CGThatGameWeaponModTypes >> muzzle556Mod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: '5.56 Muzzle Modification';
		addSocketInterface: #muzzle556;
		yourself
]

{ #category : 'interfaces' }
CGThatGameWeaponModTypes >> muzzle762 [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: '7.62 Muzzle';
		yourself
]

{ #category : 'modification types' }
CGThatGameWeaponModTypes >> muzzle762Mod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: '7.62 Muzzle Modification';
		addSocketInterface: #muzzle762;
		yourself
]

{ #category : 'interfaces' }
CGThatGameWeaponModTypes >> muzzle9mm [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: '9mm Muzzle';
		yourself
]

{ #category : 'modification types' }
CGThatGameWeaponModTypes >> muzzle9mmMod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: '9mm Muzzle Modification';
		addSocketInterface: #muzzle9mm;
		yourself
]

{ #category : 'interfaces' }
CGThatGameWeaponModTypes >> pistolMagazine [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Pistol Magazine';
		yourself
]

{ #category : 'modification types' }
CGThatGameWeaponModTypes >> pistolMagazineMod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Pistol Magazine Modification';
		addSocketInterface: #pistolMagazine;
		yourself
]

{ #category : 'interfaces' }
CGThatGameWeaponModTypes >> revolverDrum [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Revolver Drum';
		yourself
]

{ #category : 'modification types' }
CGThatGameWeaponModTypes >> revolverDrumMod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Revolver Drum Modification';
		addSocketInterface: #revolverDrum;
		yourself
]

{ #category : 'modification types' }
CGThatGameWeaponModTypes >> shortOrMicroOptic [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Short or Micro Rail Optic';
		addSocketInterface: #shortOpticsRail;
		addSocketInterface: #microOpticsRail;
		yourself
]

{ #category : 'interfaces' }
CGThatGameWeaponModTypes >> sideMount [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Side Mount';
		yourself
]

{ #category : 'modification types' }
CGThatGameWeaponModTypes >> tubularMagazineMod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Tubular Magazine Modification';
		addSocketInterface: #tubularMagazine;
		yourself
]

{ #category : 'modification types' }
CGThatGameWeaponModTypes >> underbarrelOrSideMountMod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Underbarrel or Side Mount Modification';
		addSocketInterface: #longUnderbarrelRail;
		addSocketInterface: #shortUnderbarrelRail;
		addSocketInterface: #sideMount;
		yourself
]

{ #category : 'modification types' }
CGThatGameWeaponModTypes >> unresolvedWeaponMod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Weapon Modification with Unspecified Interface';
		yourself
]

{ #category : 'interfaces' }
CGThatGameWeaponModTypes >> weaponGadget [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Weapon Gadget';
		yourself
]

{ #category : 'modification types' }
CGThatGameWeaponModTypes >> weaponGadgetMod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Weapon Gadget Modification';
		addSocketInterface: #weaponGadget;
		yourself
]
