"
Provides shared authoring for named wearable pieces with individually specified slots.
"
Class {
	#name : 'CGTGNamedWearableGear',
	#superclass : 'CGTGBrandGear',
	#category : 'BVC-Gear-ThatGame-SharedDefinitions',
	#package : 'BVC-Gear-ThatGame-SharedDefinitions'
}

{ #category : 'gear core' }
CGTGNamedWearableGear >> addPresetWeaponDamageCoreTo: aPiece [
	aPiece addPresetMajor: #weaponDamageBonus magnitude: 0.15
]

{ #category : 'catalog building' }
CGTGNamedWearableGear >> backpackNamed: aLabel brand: aBrand talent: aTalent [
	^ (self pieceNamed: aLabel type: #backpack)
		comment: 'A named brand backpack that always comes with its listed talent.';
		setMembership: aBrand;
		allowedTiers: {CGItemTier highEnd};
		addTalent: aTalent;
		yourself
]

{ #category : 'named gear' }
CGTGNamedWearableGear >> named: aLabel type: aTypeName brand: aBrand [
	^ (self gearNamed: aLabel type: aTypeName)
		comment: 'A named piece of wearable equipment.';
		allowedTiers: {CGItemTier highEnd};
		setMembership: aBrand;
		yourself
]

{ #category : 'catalog building' }
CGTGNamedWearableGear >> vestNamed: aLabel brand: aBrand talent: aTalent [
	^ (self pieceNamed: aLabel type: #chest)
		comment: 'A named brand vest that always comes with its listed talent.';
		setMembership: aBrand;
		allowedTiers: {CGItemTier highEnd};
		addTalent: aTalent;
		yourself
]
