Class {
	#name : 'CGTGExoticMaskTalents',
	#superclass : 'CFObject',
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'catalog building' }
CGTGExoticMaskTalents >> abridged [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Abridged';
		comment: 'In PvE, when both equipped Primary and Secondary weapons are ordinary weapons of the same type, the Secondary weapon also grants its talent to the Primary. Talents triggered by swapping and talents already present on the Primary are excluded.';
		scope: 'Equipped mask';
		addGameplayRule: #abridgedRule;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticMaskTalents >> abridgedRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec references: #() build: [ CGTGAbridgedRule new ]
]

{ #category : 'catalog building' }
CGTGExoticMaskTalents >> chemicalAgent [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Chemical Agent';
		comment: 'Eligible status effects grant Catalysis, up to 12 stacks. Each affected enemy within 25 metres grants one stack per second. Being affected grants two per second. Each stack adds 2% Weapon Damage and 2% Status Effects in PvE or 1.2% Weapon Damage and 0.8% Status Effects in PvP. With no eligible source, stacks decay by one per second after five seconds. At 12 stacks, defeating a status-affected enemy grants 25% Bonus Armor and 20% Reload Speed for five seconds in PvE or 20% Bonus Armor and 20% Reload Speed for four seconds in PvP. Burn does not interrupt aiming.';
		scope: 'Equipped mask';
		addGameplayRule: #chemicalAgentRule;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticMaskTalents >> chemicalAgentRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup statusEffects reloadSpeed)
		build: [ :damage :group :status :reload | 
			CGTGChemicalAgentRule new
				weaponDamage: damage
					group: group
					statusEffects: status
					reloadSpeed: reload;
				yourself ]
]

{ #category : 'catalog building' }
CGTGExoticMaskTalents >> packInstincts [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Pack Instincts';
		comment: 'The last enemy hit grants a bonus to you and your allies. Under 15 m grants 25% Critical Hit Damage in PvE or 18% in PvP. From 15 m to under 25 m grants 10% Critical Hit Chance and Damage in PvE or 8% of each in PvP. At 25 m or farther, gain 25% Critical Hit Chance in PvE or 18% in PvP. Each distance band contributes once per recipient.';
		scope: 'Equipped mask';
		addGameplayRule: #packInstinctsRule;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticMaskTalents >> packInstinctsRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(criticalHitChance criticalHitDamage)
		build: [ :chance :damage | 
			CGTGPackInstinctsRule new
				criticalChance: chance damage: damage;
				yourself ]
]

{ #category : 'catalog building' }
CGTGExoticMaskTalents >> slotted [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Slotted';
		comment: 'Each red minor attribute grants 10% Critical Hit Damage. Each yellow minor grants 5% Gadget Efficiency. Each blue minor grants 1% Armour Regeneration Rate in PvE or 0.5% in PvP.';
		scope: 'Equipped mask';
		addGameplayRule: #slottedRedRule;
		addGameplayRule: #slottedYellowRule;
		addGameplayRule: #slottedBlueRule;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticMaskTalents >> slottedBlueRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(armourRegeneration explosiveResistance hazardProtection armourRegenerationRate)
		build: [ :regeneration :explosive :hazard :regenerationRate | 
			CGTGSlottedRule new
				minorAttributes: {regeneration.
							explosive.
							hazard}
					flatStats: {regenerationRate}
					groupedStats: #();
				pveBonus: 0.01 pvpBonus: 0.005;
				yourself ]
]

{ #category : 'catalog building' }
CGTGExoticMaskTalents >> slottedRedRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(criticalHitChance criticalHitDamage weaponHandling)
		build: [ :chance :damage :handling | 
			CGTGSlottedRule new
				minorAttributes: {chance.
							damage.
							handling}
					flatStats: {damage}
					groupedStats: #();
				bonus: 0.10;
				yourself ]
]

{ #category : 'catalog building' }
CGTGExoticMaskTalents >> slottedYellowRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(gadgetDamageBonus gadgetHaste statusEffects gadgetEfficiency gadgetDamage gadgetRepair gadgetDuration gadgetHealth gadgetBonusGroup gadgetDurabilityGroup)
		build: [ :damageBonus :haste :status :efficiency :damage :repair :duration :health :gadgetBonus :durability | 
			CGTGSlottedRule new
				minorAttributes: {damageBonus.
							haste.
							status}
					flatStats: {efficiency.
							haste.
							status}
					groupedStats: {damage -> gadgetBonus.
							repair -> gadgetBonus.
							duration -> durability.
							health -> durability};
				bonus: 0.05;
				yourself ]
]

{ #category : 'catalog building' }
CGTGExoticMaskTalents >> toxicDelivery [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Toxic Delivery';
		comment: 'Applying a status effect to an enemy deals damage over ten seconds. The total starts at 50% of Concussion Grenade damage in PvE or 20% in PvP and increases with your Status Effects bonus.';
		scope: 'Equipped mask';
		addGameplayRule: #toxicDeliveryRule;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticMaskTalents >> toxicDeliveryRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(statusEffectsStat)
		build: [ :statuses | 
			CGTGToxicDeliveryRule new
				statusEffectsRule: statuses;
				yourself ]
]

{ #category : 'catalog building' }
CGTGExoticMaskTalents >> viciousCycle [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Vicious Cycle';
		comment: 'Damage taken grants one stack, up to 30. Each stack adds 1.5% Weapon Damage in PvE or 1% in PvP. Taking damage at 30 stacks resets the stacks, purges status effects and creates an allied healing cloud. The cloud restores 5% of maximum armor for ten seconds in PvE or 4% for fourteen seconds in PvP.';
		scope: 'Equipped mask';
		addGameplayRule: #viciousCycleRule;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticMaskTalents >> viciousCycleRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup)
		build: [ :damage :group | 
			CGTGViciousCycleRule new
				weaponDamage: damage group: group;
				yourself ]
]
