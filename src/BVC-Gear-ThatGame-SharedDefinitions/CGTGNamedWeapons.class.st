"
Shared authoring for ThatGame High-End named weapons.
"
Class {
	#name : 'CGTGNamedWeapons',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-SharedDefinitions',
	#package : 'BVC-Gear-ThatGame-SharedDefinitions'
}

{ #category : 'authoring' }
CGTGNamedWeapons >> namedWeaponOfType: aTypeName [
	^ CGItemSpec new
		itemClass: CGWeapon;
		type: aTypeName;
		allowedTiers: {CGItemTier highEnd};
		yourself
]
