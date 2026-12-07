"
A shared calculation group whose percentage bonuses are added before applying its factor.
"
Class {
	#name : 'CGCalculationGroup',
	#superclass : 'CGLabelledCatalogDefinition',
	#classVars : [
		'LegacyCatalogKeys'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'private' }
CGCalculationGroup class >> legacyCatalogKeys [
	"Historical labels for snapshots written before calculation groups had catalog keys."

	^ LegacyCatalogKeys
		ifNil: [ LegacyCatalogKeys := Dictionary
					newFromPairs: {'Ammunition Capacity Bonuses'.
							#ammoCapacityGroup.
							'Burn Bonuses'.
							#burnBonusGroup.
							'Explosive Damage Bonuses'.
							#explosiveDamageGroup.
							'Gadget Bonus'.
							#gadgetBonusGroup.
							'Gadget Duration and Health Bonuses'.
							#gadgetDurabilityGroup.
							'Grenade Damage Bonuses'.
							#grenadeDamageGroup.
							'Magazine Size Bonuses'.
							#magazineSizeGroup.
							'Movement Speed Bonuses'.
							#movementSpeedGroup.
							'Threat Bonuses'.
							#threatGroup.
							'Total Armour Bonuses'.
							#totalArmourGroup.
							'Total Gadget Damage'.
							#totalGadgetDamageGroup.
							'Total Gadget Repair'.
							#totalGadgetRepairGroup.
							'Total Health Bonuses'.
							#totalHealthGroup.
							'Total Weapon Damage'.
							#totalWeaponDamageGroup.
							'Weapon Attachment Bonus'.
							#weaponAttachmentGroup.
							'Weapon Damage'.
							#weaponDamageGroup.
							'Weapon Talent Bonus'.
							#weaponTalentGroup.
							'Wearable Range Bonuses'.
							#wearableRangeGroup} ]
]

{ #category : 'private' }
CGCalculationGroup >> legacyStatIdentityKey [
	^ self class legacyCatalogKeys at: self label ifAbsent: [ nil ]
]

{ #category : 'catalog authoring' }
CGCalculationGroup >> registerInCatalog: aCatalog [
	^ aCatalog registerCalculationGroup: self
]
