"
Declares attributes and stat calculations used by wearable gear.
"
Class {
	#name : 'CGTGGearStats',
	#superclass : 'CFObject',
	#category : 'BVC-Gear-ThatGame-SharedDefinitions',
	#package : 'BVC-Gear-ThatGame-SharedDefinitions'
}

{ #category : 'attributes' }
CGTGGearStats >> ammoCapacity [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Ammunition Capacity';
		unit: #rounds;
		yourself
]

{ #category : 'calculation groups' }
CGTGGearStats >> ammoCapacityGroup [
	<calculationGroupDefinition>
	^ CGCalculationGroup new
		label: 'Ammunition Capacity Bonuses';
		yourself
]

{ #category : 'stat calculations' }
CGTGGearStats >> ammoCapacityStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #ammoCapacity
		groups: #(ammoCapacityGroup)
		caps: #()
]

{ #category : 'stat calculations' }
CGTGGearStats >> armourOnKillStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #armourOnKill
		groups: #()
		caps: #()
]

{ #category : 'attributes' }
CGTGGearStats >> armourRegeneration [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Armour Regeneration';
		unit: #pointsPerSecond;
		yourself
]

{ #category : 'attributes' }
CGTGGearStats >> armourRegenerationRate [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Armour Regeneration Rate';
		unit: #fraction;
		yourself
]

{ #category : 'stat calculations' }
CGTGGearStats >> armourRegenerationRateStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #armourRegenerationRate
		groups: #()
		caps: #()
]

{ #category : 'stat calculations' }
CGTGGearStats >> armourRegenerationStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #armourRegeneration
		groups: #()
		caps: #()
]

{ #category : 'stat calculations' }
CGTGGearStats >> armourStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #armour
		groups: #(totalArmourGroup)
		caps: #()
]

{ #category : 'catalog building' }
CGTGGearStats >> bleedDamageStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #bleedDamage
		groups: #()
		caps: #()
]

{ #category : 'catalog building' }
CGTGGearStats >> bleedDurationStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #bleedDuration
		groups: #()
		caps: #()
]

{ #category : 'catalog building' }
CGTGGearStats >> burnBonusGroup [
	<calculationGroupDefinition>
	^ CGCalculationGroup new
		label: 'Burn Bonuses';
		yourself
]

{ #category : 'catalog building' }
CGTGGearStats >> burnDamageStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #burnDamage
		groups: #(burnBonusGroup)
		caps: #()
]

{ #category : 'catalog building' }
CGTGGearStats >> burnDurationStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #burnDuration
		groups: #(burnBonusGroup)
		caps: #()
]

{ #category : 'stat calculations' }
CGTGGearStats >> damageToArmourStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #damageToArmour
		groups: #()
		caps: #()
]

{ #category : 'attributes' }
CGTGGearStats >> explosiveDamage [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Explosive Damage';
		unit: #points;
		yourself
]

{ #category : 'calculation groups' }
CGTGGearStats >> explosiveDamageGroup [
	<calculationGroupDefinition>
	^ CGCalculationGroup new
		label: 'Explosive Damage Bonuses';
		yourself
]

{ #category : 'stat calculations' }
CGTGGearStats >> explosiveDamageStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #explosiveDamage
		groups: #(explosiveDamageGroup)
		caps: #()
]

{ #category : 'attributes' }
CGTGGearStats >> explosiveResistance [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Explosive Resistance';
		unit: #fraction;
		yourself
]

{ #category : 'stat calculations' }
CGTGGearStats >> explosiveResistanceStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #explosiveResistance
		groups: #()
		caps: #()
]

{ #category : 'attributes' }
CGTGGearStats >> gadgetDamageBonus [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Gadget Damage Bonus';
		unit: #fraction;
		yourself
]

{ #category : 'calculation groups' }
CGTGGearStats >> gadgetDurabilityGroup [
	<calculationGroupDefinition>
	^ CGCalculationGroup new
		label: 'Gadget Duration and Health Bonuses';
		yourself
]

{ #category : 'attributes' }
CGTGGearStats >> gadgetDuration [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Gadget Duration';
		unit: #seconds;
		yourself
]

{ #category : 'stat calculations' }
CGTGGearStats >> gadgetDurationStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #gadgetDuration
		groups: #(gadgetDurabilityGroup)
		caps: #()
]

{ #category : 'attributes' }
CGTGGearStats >> gadgetEfficiency [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Gadget Efficiency';
		unit: #fraction;
		yourself
]

{ #category : 'stat calculations' }
CGTGGearStats >> gadgetEfficiencyStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #gadgetEfficiency
		groups: #()
		caps: #()
]

{ #category : 'stat calculations' }
CGTGGearStats >> gadgetHasteStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #gadgetHaste
		groups: #()
		caps: #()
]

{ #category : 'attributes' }
CGTGGearStats >> gadgetHealth [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Gadget Health';
		unit: #points;
		yourself
]

{ #category : 'stat calculations' }
CGTGGearStats >> gadgetHealthStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #gadgetHealth
		groups: #(gadgetDurabilityGroup)
		caps: #()
]

{ #category : 'catalog building' }
CGTGGearStats >> gadgetRangeStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #gadgetRange
		groups: #()
		caps: #()
]

{ #category : 'attributes' }
CGTGGearStats >> gadgetRepairBonus [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Gadget Repair Bonus';
		unit: #fraction;
		yourself
]

{ #category : 'equipment contributions' }
CGTGGearStats >> gearArmourRegenerationRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #armourRegeneration
		to: #armourRegeneration
		operation: #flat
		group: nil
		scope: CGStatScope unrestricted
]

{ #category : 'equipment contributions' }
CGTGGearStats >> gearArmourRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #armour
		to: #armour
		operation: #flat
		group: nil
		scope: CGStatScope unrestricted
]

{ #category : 'equipment contributions' }
CGTGGearStats >> gearCriticalHitChanceRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #criticalHitChance
		to: #criticalHitChance
		operation: #flat
		group: nil
		scope: CGStatScope unrestricted
]

{ #category : 'equipment contributions' }
CGTGGearStats >> gearCriticalHitDamageRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #criticalHitDamage
		to: #criticalHitDamage
		operation: #flat
		group: nil
		scope: CGStatScope unrestricted
]

{ #category : 'equipment contributions' }
CGTGGearStats >> gearExplosiveResistanceRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #explosiveResistance
		to: #explosiveResistance
		operation: #flat
		group: nil
		scope: CGStatScope unrestricted
]

{ #category : 'equipment contributions' }
CGTGGearStats >> gearGadgetDamageBonusRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #gadgetDamageBonus
		to: #gadgetDamage
		operation: #groupBonus
		group: #gadgetBonusGroup
		scope: CGStatScope unrestricted
]

{ #category : 'equipment contributions' }
CGTGGearStats >> gearGadgetHasteRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #gadgetHaste
		to: #gadgetHaste
		operation: #flat
		group: nil
		scope: CGStatScope unrestricted
]

{ #category : 'equipment contributions' }
CGTGGearStats >> gearGadgetRepairBonusRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #gadgetRepairBonus
		to: #gadgetRepair
		operation: #groupBonus
		group: #gadgetBonusGroup
		scope: CGStatScope unrestricted
]

{ #category : 'equipment contributions' }
CGTGGearStats >> gearHazardProtectionRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #hazardProtection
		to: #hazardProtection
		operation: #flat
		group: nil
		scope: CGStatScope unrestricted
]

{ #category : 'equipment contributions' }
CGTGGearStats >> gearHeadshotDamageRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #headshotDamage
		to: #headshotDamage
		operation: #flat
		group: nil
		scope: CGStatScope unrestricted
]

{ #category : 'equipment contributions' }
CGTGGearStats >> gearHealthRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #health
		to: #health
		operation: #flat
		group: nil
		scope: CGStatScope unrestricted
]

{ #category : 'catalog building' }
CGTGGearStats >> gearIncomingRepairRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #incomingRepair
		to: #incomingRepair
		operation: #flat
		group: nil
		scope: CGStatScope unrestricted
]

{ #category : 'equipment contributions' }
CGTGGearStats >> gearStatusEffectsRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #statusEffects
		to: #statusEffects
		operation: #flat
		group: nil
		scope: CGStatScope unrestricted
]

{ #category : 'equipment contributions' }
CGTGGearStats >> gearUtilityRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #utility
		to: #gadgetTier
		operation: #flat
		group: nil
		scope: CGStatScope unrestricted
]

{ #category : 'equipment contributions' }
CGTGGearStats >> gearWeaponDamageBonusRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #weaponDamageBonus
		to: #weaponDamage
		operation: #groupBonus
		group: #weaponDamageGroup
		scope: CGStatScope unrestricted
]

{ #category : 'equipment contributions' }
CGTGGearStats >> gearWeaponHandlingRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #weaponHandling
		to: #weaponHandling
		operation: #flat
		group: nil
		scope: CGStatScope unrestricted
]

{ #category : 'stat calculations' }
CGTGGearStats >> healthDamageStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #healthDamage
		groups: #()
		caps: #()
]

{ #category : 'catalog building' }
CGTGGearStats >> healthOnKillStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #healthOnKill
		groups: #()
		caps: #()
]

{ #category : 'stat calculations' }
CGTGGearStats >> healthStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #health
		groups: #(totalHealthGroup)
		caps: #()
]

{ #category : 'catalog building' }
CGTGGearStats >> incomingRepair [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Incoming Repair';
		unit: #fraction;
		yourself
]

{ #category : 'catalog building' }
CGTGGearStats >> incomingRepairStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #incomingRepair
		groups: #()
		caps: #()
]

{ #category : 'calculation groups' }
CGTGGearStats >> magazineSizeGroup [
	<calculationGroupDefinition>
	^ CGCalculationGroup new
		label: 'Magazine Size Bonuses';
		yourself
]

{ #category : 'attributes' }
CGTGGearStats >> protectionFromElites [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Protection from Elites';
		unit: #fraction;
		yourself
]

{ #category : 'stat calculations' }
CGTGGearStats >> protectionFromElitesStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #protectionFromElites
		groups: #()
		caps: #()
]

{ #category : 'attributes' }
CGTGGearStats >> pulseResistance [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Pulse Resistance';
		unit: #fraction;
		yourself
]

{ #category : 'stat calculations' }
CGTGGearStats >> pulseResistanceStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #pulseResistance
		groups: #()
		caps: #()
]

{ #category : 'attributes' }
CGTGGearStats >> statusEffects [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Status Effects';
		unit: #fraction;
		yourself
]

{ #category : 'stat calculations' }
CGTGGearStats >> statusEffectsStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #statusEffects
		groups: #()
		caps: #()
]

{ #category : 'calculation groups' }
CGTGGearStats >> threatGroup [
	<calculationGroupDefinition>
	^ CGCalculationGroup new
		label: 'Threat Bonuses';
		yourself
]

{ #category : 'calculation groups' }
CGTGGearStats >> totalArmourGroup [
	<calculationGroupDefinition>
	^ CGCalculationGroup new
		label: 'Total Armour Bonuses';
		yourself
]

{ #category : 'catalog building' }
CGTGGearStats >> totalHealthGroup [
	<calculationGroupDefinition>
	^ CGCalculationGroup new
		label: 'Total Health Bonuses';
		yourself
]
