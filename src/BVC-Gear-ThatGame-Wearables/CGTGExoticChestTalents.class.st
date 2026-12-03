Class {
	#name : 'CGTGExoticChestTalents',
	#superclass : 'CFObject',
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'catalog building' }
CGTGExoticChestTalents >> ablativeNanoPlating [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Ablative Nano-Plating';
		comment: 'When your armor or an ally’s armor breaks, the actor who lost armor gains bonus armor based on your maximum armor. PvE grants 80% for ten seconds with a 45-second cooldown per recipient. PvP grants 30% for five seconds with a 30-second cooldown per recipient. A defeat with your active specialization’s signature weapon clears the cooldowns.';
		scope: 'Equipped chest';
		addGameplayRule: #ablativeNanoPlatingRule;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticChestTalents >> ablativeNanoPlatingRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec references: #() build: [ CGTGAblativeNanoPlatingRule new ]
]

{ #category : 'catalog building' }
CGTGExoticChestTalents >> bleedingEdge [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Bleeding Edge';
		comment: 'Weapon hits against enemies within 15 metres in PvE or 12 metres in PvP apply Bleed. For one through five nearby bleeding enemies, the wearer repairs 3%, 6%, 12%, 24%, or 48% of maximum armor per second in PvE, or 2%, 4%, 8%, 16%, or 32% in PvP.';
		scope: 'Equipped chest';
		addGameplayRule: #bleedingEdgeRule;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticChestTalents >> bleedingEdgeRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(armourRegenerationRate)
		build: [ :regeneration | 
			CGTGBleedingEdgeRule new
				armorRegen: regeneration;
				yourself ]
]

{ #category : 'catalog building' }
CGTGExoticChestTalents >> bond [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Bond';
		comment: 'In PvE a nearby ally within ten metres grants the wearer and allies 30% Critical Hit Damage, 15% Gadget Efficiency, and 2% Armour Regeneration Rate. With an owned gadget within ten metres, the wearer gains 15% Critical Hit Damage, 7.5% Gadget Efficiency, and 1% Armour Regeneration Rate. PvP uses six metres for both ranges and grants 25%, 6%, and 0.5% for an ally or 10%, 8%, and 0.5% for a gadget. The ally profile takes priority.';
		scope: 'Equipped chest';
		addGameplayRule: #bondRule;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticChestTalents >> bondRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(criticalHitDamage armourRegenerationRate gadgetEfficiency gadgetHaste statusEffects gadgetDamage gadgetRepair gadgetDuration gadgetHealth gadgetBonusGroup gadgetDurabilityGroup)
		build: [ :critical :regeneration :efficiency :haste :status :damage :repair :duration :health :gadgetBonus :durability | 
			CGTGBondRule new
				criticalDamage: critical
					armorRegen: regeneration
					efficiency: (CGTGStatBonusProfile
							flat: {efficiency.
									haste.
									status}
							grouped: {damage -> gadgetBonus.
									repair -> gadgetBonus.
									duration -> durability.
									health -> durability}
							scope: CGStatScope unrestricted);
				yourself ]
]

{ #category : 'catalog building' }
CGTGExoticChestTalents >> challenger [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Challenger';
		comment: 'Reduces incoming damage from an enemy within 20 metres by 25% in PvE. In PvP it reduces incoming damage from an enemy within 14 metres by 20%.';
		scope: 'Equipped chest';
		addGameplayRule: #challengerRule;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticChestTalents >> challengerRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(damageTaken)
		build: [ :incoming | 
			CGTGChallengerRule new
				damageTaken: incoming;
				yourself ]
]

{ #category : 'catalog building' }
CGTGExoticChestTalents >> grenadeDamage [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Grenade Damage';
		unit: #points;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticChestTalents >> grenadeDamageGroup [
	<calculationGroupDefinition>
	^ CGCalculationGroup new
		label: 'Grenade Damage Bonuses';
		yourself
]

{ #category : 'catalog building' }
CGTGExoticChestTalents >> grenadeDamageStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #grenadeDamage
		groups: #(grenadeDamageGroup)
		caps: #()
]

{ #category : 'catalog building' }
CGTGExoticChestTalents >> hoarder [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Hoarder';
		comment: 'Adds three grenade slots. Grenade radius increases by 50% in PvE or 30% in PvP, and grenade damage increases by 35% in PvE or 22% in PvP. Each additional enemy in the blast adds 25 percentage points of Grenade Damage. Regenerates one grenade every 30 seconds while carrying fewer than two.';
		scope: 'Equipped chest';
		addGameplayRule: #hoarderRule;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticChestTalents >> hoarderRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(grenadeCapacity grenadeRadius grenadeDamage grenadeDamageGroup)
		build: [ :capacity :radius :damage :group | 
			CGTGHoarderRule new
				capacity: capacity
					radius: radius
					damage: damage
					group: group;
				yourself ]
]
