"
Authors the modification types and socket interfaces used by ThatGame weapon modifications.
"
Class {
	#name : 'CGTGWeaponModTypes',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-Modifications',
	#package : 'BVC-Gear-ThatGame-Modifications'
}

{ #category : 'modification types' }
CGTGWeaponModTypes >> ammunitionBeltMod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Ammunition Belt Modification';
		addSocketInterface: #ammunitionBelt;
		yourself
]

{ #category : 'modification types' }
CGTGWeaponModTypes >> anyRailOptic [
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
CGTGWeaponModTypes >> highMagnificationOpticMod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'High-Magnification Optic Modification';
		addSocketInterface: #highMagnificationOpticMount;
		yourself
]

{ #category : 'modification types' }
CGTGWeaponModTypes >> integratedMagazineMod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Integrated Magazine Modification';
		addSocketInterface: #integratedMagazine;
		yourself
]

{ #category : 'modification types' }
CGTGWeaponModTypes >> ironSightsMod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Iron Sights Modification';
		addSocketInterface: #ironSights;
		yourself
]

{ #category : 'modification types' }
CGTGWeaponModTypes >> longOpticsRailMod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Long Optics Rail Modification';
		addSocketInterface: #longOpticsRail;
		yourself
]

{ #category : 'modification types' }
CGTGWeaponModTypes >> longOrShortOptic [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Long or Short Rail Optic';
		addSocketInterface: #longOpticsRail;
		addSocketInterface: #shortOpticsRail;
		yourself
]

{ #category : 'modification types' }
CGTGWeaponModTypes >> longOrShortUnderbarrelMod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Long or Short Underbarrel Modification';
		addSocketInterface: #longUnderbarrelRail;
		addSocketInterface: #shortUnderbarrelRail;
		yourself
]

{ #category : 'modification types' }
CGTGWeaponModTypes >> longUnderbarrelRailMod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Long Underbarrel Rail Modification';
		addSocketInterface: #longUnderbarrelRail;
		yourself
]

{ #category : 'interfaces' }
CGTGWeaponModTypes >> magazine45 [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: '.45 ACP Magazine';
		yourself
]

{ #category : 'modification types' }
CGTGWeaponModTypes >> magazine45Mod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: '.45 ACP Magazine Modification';
		addSocketInterface: #magazine45;
		yourself
]

{ #category : 'modification types' }
CGTGWeaponModTypes >> magazine556Mod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: '5.56 Magazine Modification';
		addSocketInterface: #magazine556;
		yourself
]

{ #category : 'modification types' }
CGTGWeaponModTypes >> magazine762Mod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: '7.62 Magazine Modification';
		addSocketInterface: #magazine762;
		yourself
]

{ #category : 'interfaces' }
CGTGWeaponModTypes >> magazine9mm [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: '9mm Magazine';
		yourself
]

{ #category : 'modification types' }
CGTGWeaponModTypes >> magazine9mmMod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: '9mm Magazine Modification';
		addSocketInterface: #magazine9mm;
		yourself
]

{ #category : 'modification types' }
CGTGWeaponModTypes >> marksman762MagazineMod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Marksman 7.62 Magazine Modification';
		addSocketInterface: #marksman762Magazine;
		yourself
]

{ #category : 'interfaces' }
CGTGWeaponModTypes >> muzzle45 [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: '.45 Muzzle';
		yourself
]

{ #category : 'modification types' }
CGTGWeaponModTypes >> muzzle45Mod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: '.45 Muzzle Modification';
		addSocketInterface: #muzzle45;
		yourself
]

{ #category : 'interfaces' }
CGTGWeaponModTypes >> muzzle556 [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: '5.56 Muzzle';
		yourself
]

{ #category : 'modification types' }
CGTGWeaponModTypes >> muzzle556Mod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: '5.56 Muzzle Modification';
		addSocketInterface: #muzzle556;
		yourself
]

{ #category : 'interfaces' }
CGTGWeaponModTypes >> muzzle762 [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: '7.62 Muzzle';
		yourself
]

{ #category : 'modification types' }
CGTGWeaponModTypes >> muzzle762Mod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: '7.62 Muzzle Modification';
		addSocketInterface: #muzzle762;
		yourself
]

{ #category : 'interfaces' }
CGTGWeaponModTypes >> muzzle9mm [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: '9mm Muzzle';
		yourself
]

{ #category : 'modification types' }
CGTGWeaponModTypes >> muzzle9mmMod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: '9mm Muzzle Modification';
		addSocketInterface: #muzzle9mm;
		yourself
]

{ #category : 'interfaces' }
CGTGWeaponModTypes >> pistolMagazine [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Pistol Magazine';
		yourself
]

{ #category : 'modification types' }
CGTGWeaponModTypes >> pistolMagazineMod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Pistol Magazine Modification';
		addSocketInterface: #pistolMagazine;
		yourself
]

{ #category : 'interfaces' }
CGTGWeaponModTypes >> revolverDrum [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Revolver Drum';
		yourself
]

{ #category : 'modification types' }
CGTGWeaponModTypes >> revolverDrumMod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Revolver Drum Modification';
		addSocketInterface: #revolverDrum;
		yourself
]

{ #category : 'modification types' }
CGTGWeaponModTypes >> shortOrMicroOptic [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Short or Micro Rail Optic';
		addSocketInterface: #shortOpticsRail;
		addSocketInterface: #microOpticsRail;
		yourself
]

{ #category : 'interfaces' }
CGTGWeaponModTypes >> sideMount [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Side Mount';
		yourself
]

{ #category : 'modification types' }
CGTGWeaponModTypes >> tubularMagazineMod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Tubular Magazine Modification';
		addSocketInterface: #tubularMagazine;
		yourself
]

{ #category : 'modification types' }
CGTGWeaponModTypes >> underbarrelOrSideMountMod [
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
CGTGWeaponModTypes >> unresolvedWeaponMod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Weapon Modification with Unspecified Interface';
		yourself
]

{ #category : 'interfaces' }
CGTGWeaponModTypes >> weaponGadget [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Weapon Gadget';
		yourself
]

{ #category : 'modification types' }
CGTGWeaponModTypes >> weaponGadgetMod [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Weapon Gadget Modification';
		addSocketInterface: #weaponGadget;
		yourself
]
