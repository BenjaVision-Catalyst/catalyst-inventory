"
Shared authoring for ThatGame Exotic weapons and locked fittings.
"
Class {
	#name : 'CGTGExoticWeapons',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-SharedDefinitions',
	#package : 'BVC-Gear-ThatGame-SharedDefinitions'
}

{ #category : 'authoring' }
CGTGExoticWeapons >> exoticWeaponOfType: aTypeName [
	^ CGItemSpec new
		itemClass: CGWeapon;
		type: aTypeName;
		allowedTiers: {CGItemTier exotic};
		yourself
]

{ #category : 'modification authoring' }
CGTGExoticWeapons >> factoryAttachmentOfType: aTypeName [
	^ CGItemSpec new
		itemClass: CGMod;
		type: aTypeName;
		configure: [ :attachment | attachment reusable: false ];
		yourself
]
