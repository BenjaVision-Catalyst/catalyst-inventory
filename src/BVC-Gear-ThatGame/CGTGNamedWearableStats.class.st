"
Binds the named wearable attributes to the game's stat calculations.
"
Class {
	#name : 'CGTGNamedWearableStats',
	#superclass : 'CFObject',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'stat calculations' }
CGTGNamedWearableStats >> damageToTargetsOutOfCoverStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #damageToTargetsOutOfCover
		groups: #()
		caps: #()
]

{ #category : 'attributes' }
CGTGNamedWearableStats >> gadgetHealthBonus [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Gadget Health Bonus';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGTGNamedWearableStats >> reducedThreat [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Reduced Threat';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGTGNamedWearableStats >> scannerPulseHaste [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Scanner Pulse Haste';
		unit: #fraction;
		yourself
]

{ #category : 'equipment contributions' }
CGTGNamedWearableStats >> wearableArmourOnKillRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #armourOnKill
		to: #armourOnKill
		operation: #flat
		group: nil
		scope: CGStatScope unrestricted
]

{ #category : 'equipment contributions' }
CGTGNamedWearableStats >> wearableArmourRegenerationRateRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #armourRegenerationRate
		to: #armourRegenerationRate
		operation: #flat
		group: nil
		scope: CGStatScope unrestricted
]

{ #category : 'equipment contributions' }
CGTGNamedWearableStats >> wearableDamageToArmourRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #damageToArmour
		to: #damageToArmour
		operation: #flat
		group: nil
		scope: CGArmorDamageStatScope unrestricted
]

{ #category : 'equipment contributions' }
CGTGNamedWearableStats >> wearableGadgetHealthRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #gadgetHealthBonus
		to: #gadgetHealth
		operation: #groupBonus
		group: #gadgetDurabilityGroup
		scope: CGStatScope unrestricted
]

{ #category : 'equipment contributions' }
CGTGNamedWearableStats >> wearableHealthDamageRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #healthDamage
		to: #healthDamage
		operation: #flat
		group: nil
		scope: CGHealthDamageStatScope unrestricted
]

{ #category : 'equipment contributions' }
CGTGNamedWearableStats >> wearableOptimalRangeRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #optimalRangeBonus
		to: #optimalRange
		operation: #groupBonus
		group: #wearableRangeGroup
		scope: CGStatScope unrestricted
]

{ #category : 'equipment contributions' }
CGTGNamedWearableStats >> wearableOutOfCoverDamageRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #damageToTargetsOutOfCover
		to: #damageToTargetsOutOfCover
		operation: #flat
		group: nil
		scope: CGOutOfCoverTargetStatScope unrestricted
]

{ #category : 'calculation groups' }
CGTGNamedWearableStats >> wearableRangeGroup [
	<calculationGroupDefinition>
	^ CGCalculationGroup new
		label: 'Wearable Range Bonuses';
		yourself
]

{ #category : 'equipment contributions' }
CGTGNamedWearableStats >> wearableReducedThreatRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(reducedThreat threat threatGroup)
		build: [ :reduction :threat :group | 
			CGTGThreatReductionRule new
				reduction: reduction
					threat: threat
					group: group;
				yourself ]
]

{ #category : 'equipment contributions' }
CGTGNamedWearableStats >> wearableScannerHasteRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #(scannerPulseHaste gadgetHaste)
		build: [ :scannerHaste :gadgetHaste | 
			CGTGScannerPulseHasteRule new
				attribute: scannerHaste haste: gadgetHaste;
				yourself ])
		linking: #(pulseScanner)
			configure: [ :rule :scanner | rule scannerPulse: scanner ];
		yourself
]
