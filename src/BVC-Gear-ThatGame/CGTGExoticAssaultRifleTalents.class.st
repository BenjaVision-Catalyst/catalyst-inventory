"
Authors the fixed talents of Exotic Assault Rifles.
"
Class {
	#name : 'CGTGExoticAssaultRifleTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'talents' }
CGTGExoticAssaultRifleTalents >> actumEst [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Actum Est';
		comment: 'Enemy hits with this weapon grant one stack. At 100 stacks, the next magazine load fills the magazine with Shock Ammo and consumes the stacks.';
		scope: 'Equipped weapon';
		addGameplayRule: #actumEstRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGExoticAssaultRifleTalents >> actumEstRule [
	<gameplayRuleDefinition>
	^ CGTGActumEstRule new
]

{ #category : 'gameplay rules' }
CGTGExoticAssaultRifleTalents >> adaptiveBodyRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup)
		build: [ :damage :group | 
			(CGTGAdaptiveInstinctsRule
				contributions: {CGStatContribution
							groupBonus: 0.90
							to: damage
							group: group
							scope: CGStatScope equippedItem})
				zone: #body threshold: 65;
				yourself ]
]

{ #category : 'gameplay rules' }
CGTGExoticAssaultRifleTalents >> adaptiveHeadRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(criticalHitChance criticalHitDamage)
		build: [ :chance :damage | 
			(CGTGAdaptiveInstinctsRule
				contributions: {CGStatContribution
							flat: 0.20
							to: chance
							scope: CGStatScope equippedItem.
						CGStatContribution
							flat: 0.50
							to: damage
							scope: CGStatScope equippedItem})
				zone: #head threshold: 30;
				yourself ]
]

{ #category : 'talents' }
CGTGExoticAssaultRifleTalents >> adaptiveInstincts [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Adaptive Instincts';
		comment: '30 head hits grant 20% Critical Hit Chance and 50% Critical Hit Damage. 65 body hits grant 90% Weapon Damage. 20 leg hits grant 150% Reload Speed. Each bonus lasts 45 seconds. Leaving combat refreshes active bonuses.';
		scope: 'Equipped weapon';
		addGameplayRule: #adaptiveHeadRule;
		addGameplayRule: #adaptiveBodyRule;
		addGameplayRule: #adaptiveLegRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGExoticAssaultRifleTalents >> adaptiveLegRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(reloadSpeed)
		build: [ :speed | 
			(CGTGAdaptiveInstinctsRule
				contributions: {CGStatContribution
							flat: 1.50
							to: speed
							scope: CGStatScope equippedItem})
				zone: #leg threshold: 20;
				yourself ]
]

{ #category : 'gameplay rules' }
CGTGExoticAssaultRifleTalents >> caduceusRule [
	<gameplayRuleDefinition>
	^ CGTGCaduceusRule new
]

{ #category : 'talents' }
CGTGExoticAssaultRifleTalents >> caduceusTalent [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Caduceus';
		comment: 'Damaging critical hits repair you and your allies for 1.5% of the damage dealt.';
		scope: 'Equipped weapon';
		addGameplayRule: #caduceusRule;
		yourself
]

{ #category : 'talents' }
CGTGExoticAssaultRifleTalents >> capacitance [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Capacitance';
		comment: 'Enemy hits grant stacks up to 40. Each stack grants 1.5% Gadget Damage. After 5 seconds without a hit, the stacks decay by one per second. Each Gadget Tier grants 7.5% Weapon Damage.';
		scope: 'Equipped weapon';
		addGameplayRule: #capacitanceRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGExoticAssaultRifleTalents >> capacitanceRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup gadgetDamage gadgetBonusGroup)
		build: [ :weapon :weaponGroup :gadget :gadgetGroup | 
			CGTGCapacitanceRule new
				weaponDamage: weapon group: weaponGroup;
				gadgetDamage: gadget group: gadgetGroup;
				yourself ]
]
