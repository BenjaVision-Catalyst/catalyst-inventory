"
Authors how the documented weapon modification values contribute to ThatGame stats.
"
Class {
	#name : 'CGThatGameWeaponModStats',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'calculations' }
CGThatGameWeaponModStats >> accuracyStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #accuracy
		groups: #()
		caps: #()
]

{ #category : 'modifiers' }
CGThatGameWeaponModStats >> attachmentAccuracyRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #accuracy
		to: #accuracy
		operation: #flat
		group: nil
		scope: CGStatScope equippedItem
]

{ #category : 'modifiers' }
CGThatGameWeaponModStats >> attachmentCriticalHitChanceRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #criticalHitChance
		to: #criticalHitChance
		operation: #flat
		group: nil
		scope: CGStatScope equippedItem
]

{ #category : 'modifiers' }
CGThatGameWeaponModStats >> attachmentCriticalHitDamageRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #criticalHitDamage
		to: #criticalHitDamage
		operation: #flat
		group: nil
		scope: CGStatScope equippedItem
]

{ #category : 'modifiers' }
CGThatGameWeaponModStats >> attachmentHeadshotDamageRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #headshotDamage
		to: #headshotDamage
		operation: #flat
		group: nil
		scope: CGStatScope equippedItem
]

{ #category : 'modifiers' }
CGThatGameWeaponModStats >> attachmentMagazineCapacityRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #magazineCapacity
		to: #magazineCapacity
		operation: #flat
		group: nil
		scope: CGStatScope equippedItem
]

{ #category : 'modifiers' }
CGThatGameWeaponModStats >> attachmentRangeRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #optimalRangeBonus
		to: #optimalRange
		operation: #groupBonus
		group: #weaponAttachmentGroup
		scope: CGStatScope equippedItem
]

{ #category : 'modifiers' }
CGThatGameWeaponModStats >> attachmentRateOfFireRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #rateOfFireBonus
		to: #rateOfFire
		operation: #groupBonus
		group: #weaponAttachmentGroup
		scope: CGStatScope equippedItem
]

{ #category : 'modifiers' }
CGThatGameWeaponModStats >> attachmentReloadSpeedRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #reloadSpeed
		to: #reloadSpeed
		operation: #flat
		group: nil
		scope: CGStatScope equippedItem
]

{ #category : 'modifiers' }
CGThatGameWeaponModStats >> attachmentStabilityRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #stability
		to: #stability
		operation: #flat
		group: nil
		scope: CGStatScope equippedItem
]

{ #category : 'modifiers' }
CGThatGameWeaponModStats >> attachmentWeaponHandlingRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #weaponHandling
		to: #weaponHandling
		operation: #flat
		group: nil
		scope: CGStatScope equippedItem
]

{ #category : 'calculations' }
CGThatGameWeaponModStats >> criticalHitChanceStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #criticalHitChance
		groups: #()
		caps: #()
]

{ #category : 'calculations' }
CGThatGameWeaponModStats >> criticalHitDamageStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #criticalHitDamage
		groups: #()
		caps: #()
]

{ #category : 'calculations' }
CGThatGameWeaponModStats >> headshotDamageStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #headshotDamage
		groups: #()
		caps: #()
]

{ #category : 'calculations' }
CGThatGameWeaponModStats >> optimalRangeStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #optimalRange
		groups: #(weaponAttachmentGroup weaponTalentGroup)
		caps: #()
]

{ #category : 'calculations' }
CGThatGameWeaponModStats >> rateOfFireStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #rateOfFire
		groups: #(weaponAttachmentGroup weaponTalentGroup)
		caps: #()
]

{ #category : 'calculations' }
CGThatGameWeaponModStats >> reloadSpeedStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #reloadSpeed
		groups: #()
		caps: #()
]

{ #category : 'calculations' }
CGThatGameWeaponModStats >> stabilityStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #stability
		groups: #()
		caps: #()
]

{ #category : 'calculations' }
CGThatGameWeaponModStats >> weaponAttachmentGroup [
	<calculationGroupDefinition>
	^ CGCalculationGroup new
		label: 'Weapon Attachment Bonus';
		yourself
]

{ #category : 'calculations' }
CGThatGameWeaponModStats >> weaponHandlingStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #weaponHandling
		groups: #()
		caps: #()
]
