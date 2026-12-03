"
Provides shared authoring for named wearable pieces with individually specified slots.
"
Class {
	#name : 'CGTGNamedWearableGear',
	#superclass : 'CGTGBrandGear',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'gear core' }
CGTGNamedWearableGear >> addPresetWeaponDamageCoreTo: aPiece [
	aPiece addPresetMajor: #weaponDamageBonus magnitude: 0.15
]

{ #category : 'named gear' }
CGTGNamedWearableGear >> named: aLabel type: aTypeName brand: aBrand [
	^ (self gearNamed: aLabel type: aTypeName)
		comment: 'A named piece of wearable equipment.';
		allowedTiers: {CGItemTier highEnd};
		setMembership: aBrand;
		yourself
]
