"
Authors weapon talents that grant timed bonuses to the wearer’s gadgets.
"
Class {
	#name : 'CGTGHeadshotGadgetTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'talents' }
CGTGHeadshotGadgetTalents >> perfectReformation [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Reformation';
		comment: 'Headshots grant 80% Gadget Repair to equipped gadgets for 15 seconds. The first headshot sets the expiry for that window.';
		scope: 'Equipped gadgets';
		addGameplayRule: #perfectReformationRule;
		relatedTo: #reformation;
		yourself
]

{ #category : 'gameplay rules' }
CGTGHeadshotGadgetTalents >> perfectReformationRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(gadgetRepair gadgetBonusGroup)
		build: [ :attribute :group | 
			(CGTGTimedGadgetBonusRule
				contributions: {CGStatContribution
							groupBonus: 0.80
							to: attribute
							group: group
							scope: CGStatScope unrestricted})
				triggerEvent: #weaponHit;
				conditions: {CGEventCondition fact: #headshot equals: true};
				durationSeconds: 15;
				refreshesOnTrigger: false;
				yourself ]
]

{ #category : 'talents' }
CGTGHeadshotGadgetTalents >> perfectSpike [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Spike';
		comment: 'Headshots grant 25% Gadget Damage to equipped gadgets for 15 seconds. Each headshot refreshes the bonus.';
		scope: 'Equipped gadgets';
		addGameplayRule: #perfectSpikeRule;
		relatedTo: #spike;
		yourself
]

{ #category : 'gameplay rules' }
CGTGHeadshotGadgetTalents >> perfectSpikeRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(gadgetDamage gadgetBonusGroup)
		build: [ :attribute :group | 
			(CGTGTimedGadgetBonusRule
				contributions: {CGStatContribution
							groupBonus: 0.25
							to: attribute
							group: group
							scope: CGStatScope unrestricted})
				triggerEvent: #weaponHit;
				conditions: {CGEventCondition fact: #headshot equals: true};
				durationSeconds: 15;
				refreshesOnTrigger: true;
				yourself ]
]

{ #category : 'talents' }
CGTGHeadshotGadgetTalents >> reformation [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Reformation';
		comment: 'Headshots grant 60% Gadget Repair to equipped gadgets for 15 seconds. The first headshot sets the expiry for that window.';
		scope: 'Equipped gadgets';
		addGameplayRule: #reformationRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGHeadshotGadgetTalents >> reformationRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(gadgetRepair gadgetBonusGroup)
		build: [ :attribute :group | 
			(CGTGTimedGadgetBonusRule
				contributions: {CGStatContribution
							groupBonus: 0.60
							to: attribute
							group: group
							scope: CGStatScope unrestricted})
				triggerEvent: #weaponHit;
				conditions: {CGEventCondition fact: #headshot equals: true};
				durationSeconds: 15;
				refreshesOnTrigger: false;
				yourself ]
]

{ #category : 'talents' }
CGTGHeadshotGadgetTalents >> spike [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Spike';
		comment: 'Headshots grant 20% Gadget Damage to equipped gadgets for 15 seconds. Each headshot refreshes the bonus.';
		scope: 'Equipped gadgets';
		addGameplayRule: #spikeRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGHeadshotGadgetTalents >> spikeRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(gadgetDamage gadgetBonusGroup)
		build: [ :attribute :group | 
			(CGTGTimedGadgetBonusRule
				contributions: {CGStatContribution
							groupBonus: 0.20
							to: attribute
							group: group
							scope: CGStatScope unrestricted})
				triggerEvent: #weaponHit;
				conditions: {CGEventCondition fact: #headshot equals: true};
				durationSeconds: 15;
				refreshesOnTrigger: true;
				yourself ]
]
