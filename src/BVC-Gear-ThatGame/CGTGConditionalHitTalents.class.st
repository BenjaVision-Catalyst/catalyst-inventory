"
Authors Breadbasket and Precision Strike.
"
Class {
	#name : 'CGTGConditionalHitTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'talents' }
CGTGConditionalHitTalents >> breadbasket [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Breadbasket';
		comment: 'Body hits add 55% Headshot Damage to your next headshot, up to 3 stacks. Each stack lasts 10 seconds and the next headshot consumes all stacks.';
		scope: 'Equipped weapon';
		addGameplayRule: #breadbasketRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGConditionalHitTalents >> breadbasketRule [
	<gameplayRuleSpec>
	^ self breadbasketRuleWithBonus: 0.55 maximumStacks: 3
]

{ #category : 'gameplay rules' }
CGTGConditionalHitTalents >> breadbasketRuleWithBonus: aBonus maximumStacks: aCount [
	^ CGGameplayRuleSpec
		references: #(headshotDamage)
		build: [ :damage | 
			(CGTGBreadbasketRule
				contributions: {CGStatContribution
							flat: aBonus
							to: damage
							scope: CGStatScope equippedItem})
				triggerEvent: #weaponHit;
				conditions: {CGEventCondition fact: #headshot equals: false};
				durationSeconds: 10;
				maximumStacks: aCount;
				refreshesStackExpiry: false;
				yourself ]
]

{ #category : 'talents' }
CGTGConditionalHitTalents >> perfectBreadbasket [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Breadbasket';
		comment: 'Body hits add 70% Headshot Damage to your next headshot, up to 2 stacks. Each stack lasts 10 seconds and the next headshot consumes all stacks.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectBreadbasketRule;
		relatedTo: #breadbasket;
		yourself
]

{ #category : 'gameplay rules' }
CGTGConditionalHitTalents >> perfectBreadbasketRule [
	<gameplayRuleSpec>
	^ self breadbasketRuleWithBonus: 0.70 maximumStacks: 2
]

{ #category : 'talents' }
CGTGConditionalHitTalents >> perfectPrecisionStrike [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Precision Strike';
		comment: 'Defeats beyond 20 metres add a stack, up to 2. A hit at or within 20 metres spends the stacks to amplify damage against enemies in that range by 35% for 5 seconds.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectPrecisionStrikeRule;
		relatedTo: #precisionStrike;
		yourself
]

{ #category : 'gameplay rules' }
CGTGConditionalHitTalents >> perfectPrecisionStrikeRule [
	<gameplayRuleSpec>
	^ self precisionStrikeRuleWithBonus: 0.35 maximumStacks: 2
]

{ #category : 'talents' }
CGTGConditionalHitTalents >> precisionStrike [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Precision Strike';
		comment: 'Defeats beyond 20 metres add a stack, up to 3. A hit at or within 20 metres spends the stacks to amplify damage against enemies in that range by 20% for 5 seconds.';
		scope: 'Equipped weapon';
		addGameplayRule: #precisionStrikeRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGConditionalHitTalents >> precisionStrikeRule [
	<gameplayRuleSpec>
	^ self precisionStrikeRuleWithBonus: 0.20 maximumStacks: 3
]

{ #category : 'gameplay rules' }
CGTGConditionalHitTalents >> precisionStrikeRuleWithBonus: aBonus maximumStacks: aCount [
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGPrecisionStrikeRule new
				attribute: damage;
				magnitude: aBonus;
				rangeMetres: 20
					maximumStacks: aCount
					durationSeconds: 5;
				yourself ]
]
