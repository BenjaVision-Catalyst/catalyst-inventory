Class {
	#name : 'CGTGHardWired',
	#superclass : 'CGTGClassifiedGear',
	#category : 'BVC-Gear-ThatGame-Classified-HardWired',
	#package : 'BVC-Gear-ThatGame-Classified-HardWired'
}

{ #category : 'catalogue' }
CGTGHardWired >> feedbackLoop [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Feedback Loop';
		comment: 'Using or cancelling a gadget shortens the other gadget''s cooldown by 30 seconds and increases total gadget damage and repair by 10% for 20 seconds in PvE. In PvP the reduction is 15 seconds and the bonus is 8% for 12 seconds. The trigger cooldown is 10 seconds in PvE and 16 seconds in PvP.';
		scope: 'Four Hard Wired pieces';
		addGameplayRule: #feedbackLoopRule;
		yourself
]

{ #category : 'catalogue' }
CGTGHardWired >> feedbackLoopRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #(gadgetDamage totalGadgetDamageGroup gadgetRepair totalGadgetRepairGroup)
		build: [ :damage :damageGroup :repair :repairGroup | 
			CGTGFeedbackLoopRule new
				gadgetDamage: damage
					group: damageGroup
					gadgetRepair: repair
					group: repairGroup;
				yourself ])
		linking: #(positiveReinforcement shortCircuit)
			configure: [ :rule :chest :backpack | rule positiveReinforcement: chest shortCircuit: backpack ];
		yourself
]

{ #category : 'catalogue' }
CGTGHardWired >> hardWired [
	<itemSetDefinition>
	^ (self
		classifiedNamed: 'Hard Wired'
		configureCore: [ :piece | self addUtilityCoreTo: piece ])
		bonusAt: 2 with: {CGSetStatSpec flat: 0.15 to: #gadgetHaste};
		bonusAt: 3
			with: {CGSetStatSpec
						groupBonus: 0.15
						to: #gadgetDamage
						group: #gadgetBonusGroup.
					CGSetStatSpec
						groupBonus: 0.30
						to: #gadgetRepair
						group: #gadgetBonusGroup};
		bonusAt: 4 talents: #(feedbackLoop);
		upgrade: #positiveReinforcement
			forType: #chest
			atPieces: 4;
		upgrade: #shortCircuit
			forType: #backpack
			atPieces: 4;
		lootFrom: #(lootLightZone lootDarkZone);
		yourself
]

{ #category : 'catalogue' }
CGTGHardWired >> positiveReinforcement [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Positive Reinforcement';
		comment: 'With four Hard Wired pieces and the set''s chest equipped, Feedback Loop increases total gadget damage and repair by 25% in PvE or 16% in PvP.';
		scope: 'Hard Wired chest';
		yourself
]

{ #category : 'catalogue' }
CGTGHardWired >> shortCircuit [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Short Circuit';
		comment: 'With four Hard Wired pieces and the set''s backpack equipped, Feedback Loop can trigger every five seconds in PvE or eight seconds in PvP.';
		scope: 'Hard Wired backpack';
		yourself
]
