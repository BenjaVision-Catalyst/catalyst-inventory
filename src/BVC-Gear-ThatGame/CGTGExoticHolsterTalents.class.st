"
Declares the rules and display text for Exotic holster talents.
"
Class {
	#name : 'CGTGExoticHolsterTalents',
	#superclass : 'CFObject',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'talents' }
CGTGExoticHolsterTalents >> alternatingCurrent [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Alternating Current';
		comment: 'The first equipped gadget gains one stack of 3% Gadget Damage per second, up to 10 stacks. At cap, the stacks stay with the gadget for 10 seconds before moving to the other equipped gadget. The stacks continue alternating every 10 seconds.';
		scope: 'Equipped holster';
		addGameplayRule: #alternatingCurrentRule;
		yourself
]

{ #category : 'talent rules' }
CGTGExoticHolsterTalents >> alternatingCurrentRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(gadgetDamage gadgetBonusGroup)
		build: [ :damage :group | 
			CGTGAlternatingCurrentRule new
				gadgetDamage: damage group: group;
				yourself ]
]

{ #category : 'talents' }
CGTGExoticHolsterTalents >> bobAndWeave [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Bob and Weave';
		comment: 'During cover-to-cover movement, each full metre travelled repairs 5% of maximum armor in PvE or 3% in PvP. Damage taken during the move is repaired over 10 seconds.';
		scope: 'Equipped holster';
		addGameplayRule: #bobAndWeaveRule;
		yourself
]

{ #category : 'talent rules' }
CGTGExoticHolsterTalents >> bobAndWeaveRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec references: #() build: [ CGTGBobAndWeaveRule new ]
]

{ #category : 'talents' }
CGTGExoticHolsterTalents >> counter [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Counter';
		comment: 'Weapon swaps alternate between two bonuses. In PvE the first grants 20% Rate of Fire and Weapon Damage, and the second grants 50% Magazine Capacity and Reload Speed. In PvP the first grants 10% Rate of Fire and Weapon Damage, and the second grants 25% Magazine Capacity and 50% Reload Speed. The bonus lasts 12 seconds in PvE or 10 in PvP, or until the next swap. Drawing an Auxiliary weapon ends the bonus without advancing the sequence.';
		scope: 'Equipped holster';
		addGameplayRule: #counterRule;
		yourself
]

{ #category : 'talent rules' }
CGTGExoticHolsterTalents >> counterRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup rateOfFire weaponTalentGroup magazineCapacity magazineSizeGroup reloadSpeed)
		build: [ :damage :damageGroup :fireRate :fireGroup :capacity :capacityGroup :reload | 
			CGTGCounterRule new
				weaponDamage: damage
					group: damageGroup
					rateOfFire: fireRate
					group: fireGroup
					magazine: capacity
					group: capacityGroup
					reloadSpeed: reload;
				yourself ]
]

{ #category : 'talents' }
CGTGExoticHolsterTalents >> defibrillator [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Defibrillator';
		comment: 'Halves the duration of incoming Shock. A deployed Shield grants 100% Melee Damage. Using St. Elmo''s Engine grants a further 100% Melee Damage, and its next melee hit applies Shock with a 15-second cooldown. With both equipped and the Shield deployed, the Shock also reaches enemies within 5 metres of the target.';
		scope: 'Equipped holster';
		addGameplayRule: #defibrillatorRule;
		yourself
]

{ #category : 'talent rules' }
CGTGExoticHolsterTalents >> defibrillatorRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #(meleeDamage wearableMeleeDamageGroup)
		build: [ :damage :group | 
			CGTGDefibrillatorRule new
				meleeDamage: damage group: group;
				yourself ])
		linking: #(stElmosEngine) configure: [ :rule :rifle | rule rifle: rifle ];
		yourself
]

{ #category : 'talents' }
CGTGExoticHolsterTalents >> dragonsGlare [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Dragon''s Glare';
		comment: 'While in combat, applies Burn to the closest enemy within 20 metres. Cooldown is 35 seconds.';
		scope: 'Equipped holster';
		addGameplayRule: #dragonsGlareRule;
		yourself
]

{ #category : 'talent rules' }
CGTGExoticHolsterTalents >> dragonsGlareRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec references: #() build: [ CGTGDragonsGlareRule new ]
]

{ #category : 'talents' }
CGTGExoticHolsterTalents >> quickDraw [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Quick Draw';
		comment: 'Your holstered pistol gains one stack every 0.3 seconds, up to 100. Drawing it prepares the bonus for its first shot. The shot spends the stacks. If it hits an enemy, it deals 10% additional weapon damage per stack and counts as a headshot.';
		scope: 'Equipped holster';
		addGameplayRule: #quickDrawRule;
		yourself
]

{ #category : 'talent rules' }
CGTGExoticHolsterTalents >> quickDrawRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGQuickDrawRule new
				weaponDamage: damage;
				yourself ])
		linking: #(pistol) configure: [ :rule :pistol | rule pistolType: pistol ];
		yourself
]
