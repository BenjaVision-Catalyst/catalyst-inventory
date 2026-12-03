"
Declares chest talents for armor-kit, grenade and gadget gameplay.
"
Class {
	#name : 'CGTGConsumableChestTalents',
	#superclass : 'CFObject',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'talents' }
CGTGConsumableChestTalents >> efficient [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Efficient';
		comment: 'After this vest has been equipped for 10 seconds in PvE or 14 seconds in PvP, using an armor kit has a 50% or 35% chance respectively to retain the kit. Specialization armor-kit bonuses increase by 100% in PvE or 30% in PvP.';
		scope: 'Equipped chest';
		addGameplayRule: #efficientRule;
		yourself
]

{ #category : 'talent rules' }
CGTGConsumableChestTalents >> efficientRule [
	<gameplayRuleDefinition>
	^ CGTGEfficientRule new
		pve: #(10 0.50 2) pvp: #(14 0.35 1.30);
		yourself
]

{ #category : 'attributes' }
CGTGConsumableChestTalents >> grenadeRadius [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Grenade Radius';
		unit: #metres;
		yourself
]

{ #category : 'stat calculations' }
CGTGConsumableChestTalents >> grenadeRadiusStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #grenadeRadius
		groups: #()
		caps: #()
]

{ #category : 'talents' }
CGTGConsumableChestTalents >> kineticMomentum [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Kinetic Momentum';
		comment: 'In combat, each active or ready gadget builds up to 15 stacks. Each stack grants 1.5% Total Gadget Damage and 2% Total Gadget Repair in PvE, or 0.8% damage and 2.5% repair in PvP. A gadget loses its stacks when its cooldown starts.';
		scope: 'Equipped chest';
		addGameplayRule: #kineticMomentumRule;
		yourself
]

{ #category : 'talent rules' }
CGTGConsumableChestTalents >> kineticMomentumCap: aCap [
	^ CGGameplayRuleSpec
		references: #(gadgetDamage totalGadgetDamageGroup gadgetRepair totalGadgetRepairGroup)
		build: [ :damage :damageGroup :repair :repairGroup | 
			CGTGKineticMomentumRule new
				gadgetDamage: damage
					group: damageGroup
					repair: repair
					group: repairGroup
					cap: aCap;
				yourself ]
]

{ #category : 'talent rules' }
CGTGConsumableChestTalents >> kineticMomentumRule [
	<gameplayRuleSpec>
	^ self kineticMomentumCap: 15
]

{ #category : 'talents' }
CGTGConsumableChestTalents >> madBomber [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Mad Bomber';
		comment: 'Increases grenade radius by 50%. Aiming a grenade grants 15% bonus armor and holding fire enables grenade cooking in-game. A lethal grenade refunds one grenade. These effects apply in both modes.';
		scope: 'Equipped chest';
		addGameplayRule: #madBomberRule;
		yourself
]

{ #category : 'talent rules' }
CGTGConsumableChestTalents >> madBomberRadiusBonus: aFraction [
	^ CGGameplayRuleSpec
		references: #(grenadeRadius bonusArmour)
		build: [ :radius :armor | 
			CGTGMadBomberRule new
				grenadeRadius: radius
					bonusArmour: armor
					radiusBonus: aFraction;
				yourself ]
]

{ #category : 'talent rules' }
CGTGConsumableChestTalents >> madBomberRule [
	<gameplayRuleSpec>
	^ self madBomberRadiusBonus: 0.50
]

{ #category : 'calculation groups' }
CGTGConsumableChestTalents >> totalGadgetRepairGroup [
	<calculationGroupDefinition>
	^ CGCalculationGroup new
		label: 'Total Gadget Repair';
		yourself
]
