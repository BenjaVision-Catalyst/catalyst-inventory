"
Defines named holster attributes and their wearable stat contributions.
"
Class {
	#name : 'CGTGHolsterStats',
	#superclass : 'CFObject',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'attributes' }
CGTGHolsterStats >> ammoCapacityBonus [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Ammunition Capacity Bonus';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGTGHolsterStats >> pistolDamageBonus [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Pistol Damage Bonus';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGTGHolsterStats >> shieldHealthBonus [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Shield Health Bonus';
		unit: #fraction;
		yourself
]

{ #category : 'equipment contributions' }
CGTGHolsterStats >> wearableAccuracyRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #accuracy
		to: #accuracy
		operation: #flat
		group: nil
		scope: CGStatScope unrestricted
]

{ #category : 'equipment contributions' }
CGTGHolsterStats >> wearableAmmoCapacityRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #ammoCapacityBonus
		to: #ammoCapacity
		operation: #groupBonus
		group: #ammoCapacityGroup
		scope: CGStatScope unrestricted
]

{ #category : 'calculation groups' }
CGTGHolsterStats >> wearableMeleeDamageGroup [
	<calculationGroupDefinition>
	^ CGCalculationGroup new
		label: 'Wearable Melee Damage Bonuses';
		yourself
]

{ #category : 'equipment contributions' }
CGTGHolsterStats >> wearableMeleeDamageRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #meleeDamageBonus
		to: #meleeDamage
		operation: #groupBonus
		group: #wearableMeleeDamageGroup
		scope: CGStatScope unrestricted
]

{ #category : 'equipment contributions' }
CGTGHolsterStats >> wearablePistolDamageRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #(pistolDamageBonus weaponDamage weaponDamageGroup)
		build: [ :bonus :damage :group | 
			CGAttributeStatModifierRule
				from: bonus
				to: damage
				operation: #groupBonus
				group: group
				scope: CGStatScope unrestricted ])
		linking: #(pistol)
			configure: [ :rule :pistolType | rule scope: (CGStatScope sourceType: pistolType) ];
		yourself
]

{ #category : 'equipment contributions' }
CGTGHolsterStats >> wearableRateOfFireRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #rateOfFireBonus
		to: #rateOfFire
		operation: #groupBonus
		group: #weaponTalentGroup
		scope: CGStatScope unrestricted
]

{ #category : 'equipment contributions' }
CGTGHolsterStats >> wearableShieldHealthRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #shieldHealthBonus
		to: #gadgetHealth
		operation: #groupBonus
		group: #gadgetDurabilityGroup
		scope: CGShieldGadgetStatScope unrestricted
]
