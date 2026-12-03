Class {
	#name : 'CGTGNegotiatorsDilemma',
	#superclass : 'CGTGClassifiedGear',
	#category : 'BVC-Gear-ThatGame-Classified-NegotiatorsDilemma',
	#package : 'BVC-Gear-ThatGame-Classified-NegotiatorsDilemma'
}

{ #category : 'catalog building' }
CGTGNegotiatorsDilemma >> criticalMeasures [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Critical Measures';
		comment: 'Raises Crowd Control shared damage from 60% to 112% of the confirmed hit in PvE, and from 35% to 70% in PvP.';
		scope: 'Negotiator''s Dilemma backpack';
		yourself
]

{ #category : 'catalog building' }
CGTGNegotiatorsDilemma >> crowdControl [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Crowd Control';
		comment: 'Weapon critical hits mark up to three enemies for 20 seconds in PvE or ten in PvP. A critical hit on an already marked enemy deals 60% of its confirmed damage to each other marked enemy in PvE, or 35% to each within 12 metres of the hit target in PvP. Each marked death grants 10% Critical Hit Damage up to ten times in PvE, or 2% up to fifteen times in PvP. The bonuses end with combat.';
		scope: 'Four Negotiator''s Dilemma pieces';
		addGameplayRule: #crowdControlRule;
		yourself
]

{ #category : 'catalog building' }
CGTGNegotiatorsDilemma >> crowdControlRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #(criticalHitDamage)
		build: [ :damage | 
			CGTGCrowdControlRule new
				criticalHitDamage: damage;
				yourself ])
		linking: #(targetRichEnvironment criticalMeasures)
			configure: [ :rule :chest :backpack | rule targetRichEnvironment: chest criticalMeasures: backpack ];
		yourself
]

{ #category : 'catalog building' }
CGTGNegotiatorsDilemma >> negotiatorsDilemma [
	<itemSetDefinition>
	^ (self
		classifiedNamed: 'Negotiator''s Dilemma'
		configureCore: [ :piece | self addWeaponDamageCoreTo: piece ])
		bonusAt: 2 with: {CGSetStatSpec flat: 0.15 to: #criticalHitChance};
		bonusAt: 3 with: {CGSetStatSpec flat: 0.20 to: #criticalHitDamage};
		bonusAt: 4 talents: #(crowdControl);
		upgrade: #targetRichEnvironment
			forType: #chest
			atPieces: 4;
		upgrade: #criticalMeasures
			forType: #backpack
			atPieces: 4;
		lootFrom: #(lootLightZone lootDarkZone);
		yourself
]

{ #category : 'catalog building' }
CGTGNegotiatorsDilemma >> targetRichEnvironment [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Target Rich Environment';
		comment: 'Raises the Crowd Control mark cap from three to five targets in PvE or four in PvP.';
		scope: 'Negotiator''s Dilemma chest';
		yourself
]
