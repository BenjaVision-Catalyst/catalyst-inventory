"
Authors how the documented weapon modification values contribute to ThatGame stats.
"
Class {
	#name : 'CGTGWeaponModStats',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-Modifications',
	#package : 'BVC-Gear-ThatGame-Modifications'
}

{ #category : 'calculations' }
CGTGWeaponModStats >> accuracyStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #accuracy
		groups: #()
		caps: #()
]

{ #category : 'modifiers' }
CGTGWeaponModStats >> attachmentAccuracyRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #accuracy
		to: #accuracy
		operation: #flat
		group: nil
		scope: CGStatScope equippedItem
]

{ #category : 'modifiers' }
CGTGWeaponModStats >> attachmentCriticalHitChanceRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #criticalHitChance
		to: #criticalHitChance
		operation: #flat
		group: nil
		scope: CGStatScope equippedItem
]

{ #category : 'modifiers' }
CGTGWeaponModStats >> attachmentCriticalHitDamageRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #criticalHitDamage
		to: #criticalHitDamage
		operation: #flat
		group: nil
		scope: CGStatScope equippedItem
]

{ #category : 'modifiers' }
CGTGWeaponModStats >> attachmentHeadshotDamageRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #headshotDamage
		to: #headshotDamage
		operation: #flat
		group: nil
		scope: CGStatScope equippedItem
]

{ #category : 'modifiers' }
CGTGWeaponModStats >> attachmentMagazineCapacityRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #magazineCapacity
		to: #magazineCapacity
		operation: #flat
		group: nil
		scope: CGStatScope equippedItem
]

{ #category : 'definitions' }
CGTGWeaponModStats >> attachmentMeleeDamageRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #meleeDamageBonus
		to: #meleeDamage
		operation: #groupBonus
		group: #weaponAttachmentGroup
		scope: CGStatScope equippedItem
]

{ #category : 'modifiers' }
CGTGWeaponModStats >> attachmentRangeRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #optimalRangeBonus
		to: #optimalRange
		operation: #groupBonus
		group: #weaponAttachmentGroup
		scope: CGStatScope equippedItem
]

{ #category : 'modifiers' }
CGTGWeaponModStats >> attachmentRateOfFireRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #rateOfFireBonus
		to: #rateOfFire
		operation: #groupBonus
		group: #weaponAttachmentGroup
		scope: CGStatScope equippedItem
]

{ #category : 'modifiers' }
CGTGWeaponModStats >> attachmentReloadSpeedRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #reloadSpeed
		to: #reloadSpeed
		operation: #flat
		group: nil
		scope: CGStatScope equippedItem
]

{ #category : 'modifiers' }
CGTGWeaponModStats >> attachmentStabilityRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #stability
		to: #stability
		operation: #flat
		group: nil
		scope: CGStatScope equippedItem
]

{ #category : 'gameplay rules' }
CGTGWeaponModStats >> attachmentSwapSpeedRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #swapSpeed
		to: #swapSpeed
		operation: #flat
		group: nil
		scope: CGStatScope equippedItem
]

{ #category : 'modifiers' }
CGTGWeaponModStats >> attachmentWeaponHandlingRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #weaponHandling
		to: #weaponHandling
		operation: #flat
		group: nil
		scope: CGStatScope equippedItem
]

{ #category : 'calculations' }
CGTGWeaponModStats >> criticalHitChanceStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #criticalHitChance
		groups: #()
		caps: #()
]

{ #category : 'calculations' }
CGTGWeaponModStats >> criticalHitDamageStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #criticalHitDamage
		groups: #()
		caps: #()
]

{ #category : 'calculations' }
CGTGWeaponModStats >> headshotDamageStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #headshotDamage
		groups: #()
		caps: #()
]

{ #category : 'definitions' }
CGTGWeaponModStats >> meleeDamageStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #meleeDamage
		groups: #(weaponAttachmentGroup)
		caps: #()
]

{ #category : 'calculations' }
CGTGWeaponModStats >> optimalRangeStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #optimalRange
		groups: #(weaponAttachmentGroup weaponTalentGroup wearableRangeGroup)
		caps: #()
]

{ #category : 'calculations' }
CGTGWeaponModStats >> rateOfFireStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #rateOfFire
		groups: #(weaponAttachmentGroup weaponTalentGroup)
		caps: #()
]

{ #category : 'calculations' }
CGTGWeaponModStats >> reloadSpeedStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #reloadSpeed
		groups: #()
		caps: #()
]

{ #category : 'calculations' }
CGTGWeaponModStats >> stabilityStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #stability
		groups: #()
		caps: #()
]

{ #category : 'stat rules' }
CGTGWeaponModStats >> swapSpeedStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #swapSpeed
		groups: #()
		caps: #()
]

{ #category : 'calculations' }
CGTGWeaponModStats >> weaponAttachmentGroup [
	<calculationGroupDefinition>
	^ CGCalculationGroup new
		label: 'Weapon Attachment Bonus';
		yourself
]

{ #category : 'calculations' }
CGTGWeaponModStats >> weaponHandlingStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #weaponHandling
		groups: #()
		caps: #()
]
