Class {
	#name : 'CGTGExoticBackpackTalents',
	#superclass : 'CFObject',
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'catalog building' }
CGTGExoticBackpackTalents >> acostaBagRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(gadgetTier)
		build: [ :tier | 
			CGTGAcostaBagRule new
				gadgetTier: tier;
				yourself ]
]

{ #category : 'catalog building' }
CGTGExoticBackpackTalents >> combatMedic [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Combat Medic';
		comment: 'In PvE, manual revive speed increases by 80%, Weakened duration decreases by 50%, and Hive Efficiency increases by 45%. Both participants take 50% less damage during a revive and for five seconds after a Hive revive or ten seconds after a manual revive. In PvP these values are 75%, 30%, and 30%, with 30% damage resistance and protection for three seconds after a Hive revive or five seconds after a manual revive. A successful revive grants one Gadget Tier for five seconds in PvE or six in PvP below tier six. At tier six a PvE revive grants 15 seconds of Overcharge.';
		scope: 'Equipped backpack';
		addGameplayRule: #combatMedicRule;
		addGameplayRule: #combatMedicPassives;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticBackpackTalents >> combatMedicRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(gadgetTier damageTaken)
		build: [ :tier :incoming | 
			CGTGCombatMedicRule new
				gadgetTier: tier;
				damageTaken: incoming;
				yourself ]
]

{ #category : 'catalog building' }
CGTGExoticBackpackTalents >> harrierPride [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Harrier Pride';
		comment: 'Defeats and groups of three hits dealt grant red stacks. Groups of three hits taken grant blue stacks. Red grants 0.5% Weapon Damage and blue 0.5% Damage Resistance per stack. In PvP, hit groups require two hits, and red grants 0.4% Weapon Damage and blue 0.3% Damage Resistance. At 80 combined stacks in PvE or 60 in PvP, convert the stacks to 0.5% Damage Resistance per red and 0.5% Weapon Damage per blue. The converted bonus lasts until the next conversion.';
		scope: 'Equipped backpack';
		addGameplayRule: #harrierPrideRule;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticBackpackTalents >> harrierPrideRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup damageTaken)
		build: [ :damage :group :incoming | 
			CGTGHarrierPrideRule new
				weaponDamage: damage
					group: group
					damageTaken: incoming;
				yourself ]
]

{ #category : 'catalog building' }
CGTGExoticBackpackTalents >> killConfirmed [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Kill Confirmed';
		comment: 'Enemies you defeat drop trophies. Collecting one grants 5% Weapon Damage per offensive core, 10% Bonus Armor per defensive core, and 5% Gadget Efficiency per utility core for ten seconds. In PvP it grants 4%, 6%, and 2% respectively for eight seconds. Each trophy also grants a stack worth 1% Weapon Damage, 1% Gadget Efficiency, and 0.1% Armour Regeneration Rate. The long bonus lasts 300 seconds with up to 30 stacks in PvE, or 120 seconds with up to 15 stacks in PvP.';
		scope: 'Equipped backpack';
		addGameplayRule: #mementoRule;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticBackpackTalents >> mementoRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup armourRegenerationRate weaponDamageBonus armour utility gadgetEfficiency gadgetHaste statusEffects gadgetDamage gadgetRepair gadgetDuration gadgetHealth gadgetBonusGroup gadgetDurabilityGroup)
		build: [ :weaponDamage :weaponGroup :regenRate :red :blue :yellow :efficiency :haste :status :gadgetDamage :repair :duration :health :gadgetBonus :durability | 
			CGTGMementoRule new
				weaponDamage: weaponDamage
					group: weaponGroup
					regenRate: regenRate;
				offenseCore: red
					armorCore: blue
					utilityCore: yellow;
				efficiency: (CGTGStatBonusProfile
						flat: {efficiency.
								haste.
								status}
						grouped: {gadgetDamage -> gadgetBonus.
								repair -> gadgetBonus.
								duration -> durability.
								health -> durability}
						scope: CGStatScope unrestricted);
				yourself ]
]

{ #category : 'catalog building' }
CGTGExoticBackpackTalents >> oneInTheHandTwoInTheBag [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'One in the Hand… Two in the Bag';
		comment: 'Throwing a grenade refunds that grenade and grants one Gadget Tier for 15 seconds in PvE or 10 seconds in PvP. At tier six it grants 15 seconds of Overcharge in PvE. Cooldown is 60 seconds. In PvE it adds one Armour Kit, three grenades, 25% Ammunition Capacity, 10% Gadget Repair, and 10% Status Effects. In PvP it adds two Armour Kits, three grenades, 20% Ammunition Capacity, 10% Gadget Repair, and 6% Status Effects.';
		scope: 'Equipped backpack';
		addGameplayRule: #acostaBagRule;
		addGameplayRule: #acostaBagPassives;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticBackpackTalents >> resourceful [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Resourceful';
		comment: 'Counts as one additional piece toward every brand or classified set that already has an equipped piece. It can advance several sets in the same loadout.';
		scope: 'Equipped backpack';
		addGameplayRule: #resourcefulRule;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticBackpackTalents >> resourcefulRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec references: #() build: [ CGTGResourcefulRule new ]
]
