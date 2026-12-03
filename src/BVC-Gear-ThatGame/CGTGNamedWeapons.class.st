"
Shared authoring for ThatGame High-End named weapons.
"
Class {
	#name : 'CGTGNamedWeapons',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'authoring' }
CGTGNamedWeapons >> namedWeaponOfType: aTypeName [
	^ CGItemSpec new
		itemClass: CGWeapon;
		type: aTypeName;
		allowedTiers: {CGItemTier highEnd};
		yourself
]
