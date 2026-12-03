"
Authors the fixed talents of Exotic Assault Rifles.
"
Class {
	#name : 'CGTGExoticAssaultRifleTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-AssaultRifles',
	#package : 'BVC-Gear-ThatGame-AssaultRifles'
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

{ #category : 'talents' }
CGTGExoticAssaultRifleTalents >> bigGameHunter [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Big Game Hunter';
		comment: 'Scoped shots use semi-automatic fire and deal 4.5 times Weapon Damage. Headshots add 6% Headshot Damage per stack up to 25 stacks. At cap, 10 stacks decay every 4 seconds. A headshot delays the next decay.';
		scope: 'Equipped weapon';
		addGameplayRule: #bigGameHunterRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGExoticAssaultRifleTalents >> bigGameHunterRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage headshotDamage)
		build: [ :weaponDamage :headshotDamage | 
			CGTGBigGameHunterRule new
				damage: weaponDamage headshotDamage: headshotDamage;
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

{ #category : 'gameplay rules' }
CGTGExoticAssaultRifleTalents >> eagleAccuracyRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(accuracy)
		build: [ :accuracy | 
			CGTGEagleStrikeRule
				contributions: {CGStatContribution
							flat: 0.01
							to: accuracy
							scope: CGStatScope equippedItem} ]
]

{ #category : 'talents' }
CGTGExoticAssaultRifleTalents >> eagleStrike [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Eagle Strike';
		comment: 'Continuous fire adds Accuracy up to 30%. Headshot defeats grant Tenacity for 15 seconds. Body hits raise the amount of damage delayed by 1 percentage point and headshots raise it by 5, from 40% up to 80%. Each defeat during Tenacity removes one third of the deferred damage.';
		scope: 'Equipped weapon';
		addGameplayRule: #eagleAccuracyRule;
		addGameplayRule: #tenacityRule;
		yourself
]

{ #category : 'talents' }
CGTGExoticAssaultRifleTalents >> perturb [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perturb';
		comment: 'While holstered, this weapon reduces Threat from shooting by 50%. Drawing it after 10 seconds holstered grants 25% Rate of Fire, 30% Weapon Damage and double Threat for 20 seconds. Holstering ends those bonuses.';
		scope: 'Equipped weapon';
		addGameplayRule: #perturbRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGExoticAssaultRifleTalents >> perturbRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup rateOfFire weaponTalentGroup threat)
		build: [ :damage :damageGroup :rate :rateGroup :threat | 
			(CGTGPerturbRule
				contributions: {CGStatContribution
							groupBonus: 0.30
							to: damage
							group: damageGroup
							scope: CGStatScope equippedItem.
						CGStatContribution
							groupBonus: 0.25
							to: rate
							group: rateGroup
							scope: CGStatScope equippedItem.
						CGStatContribution
							amplifier: 2
							to: threat
							scope: CGStatScope equippedItem})
				threat: threat;
				yourself ]
]

{ #category : 'gameplay rules' }
CGTGExoticAssaultRifleTalents >> tenacityRule [
	<gameplayRuleDefinition>
	^ CGTGTenacityRule new
]

{ #category : 'talents' }
CGTGExoticAssaultRifleTalents >> unnerve [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Unnerve';
		comment: 'Defeats mark enemies within 20 metres of the defeated target. Marks last 10 seconds and stack up to 5 on each target. This weapon amplifies damage by 15% per mark.';
		scope: 'Equipped weapon';
		addGameplayRule: #unnerveRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGExoticAssaultRifleTalents >> unnerveRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGUnnerveRule new
				attribute: damage;
				magnitude: 0.15;
				yourself ]
]
