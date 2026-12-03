Class {
	#name : 'CGTGEmberEngine',
	#superclass : 'CGTGClassifiedGear',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'catalog building' }
CGTGEmberEngine >> burnDamage [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Burn Damage';
		unit: #points;
		yourself
]

{ #category : 'catalog building' }
CGTGEmberEngine >> burnDamageStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #burnDamage
		groups: #()
		caps: #()
]

{ #category : 'catalog building' }
CGTGEmberEngine >> emberEngine [
	<itemSetDefinition>
	^ (self
		classifiedNamed: 'Ember Engine'
		configureCore: [ :piece | self addUtilityCoreTo: piece ])
		bonusAt: 2 with: {CGSetStatSpec flat: 0.08 to: #gadgetEfficiency};
		bonusAt: 3 with: {CGSetStatSpec flat: 0.30 to: #statusEffects};
		bonusAt: 4 talents: #(spontaneousCombustion);
		upgrade: #flashpoint
			forType: #chest
			atPieces: 4;
		upgrade: #whiteHot
			forType: #backpack
			atPieces: 4;
		yourself
]

{ #category : 'catalog building' }
CGTGEmberEngine >> flashpoint [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Flashpoint';
		comment: 'With four Ember Engine pieces and the set''s chest equipped, the chance of applying Burn rises to 60% in PvE or 10% in PvP.';
		scope: 'Ember Engine chest';
		yourself
]

{ #category : 'catalog building' }
CGTGEmberEngine >> spontaneousCombustion [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Spontaneous Combustion';
		comment: 'An enemy status application has a 40% chance of also applying Burn in PvE or 6% in PvP. An initially applied Burn makes the target take 25% more Burn damage in PvE or 10% more in PvP for the duration of that Burn. In PvP, Pulse itself cannot trigger the talent. Secondary effects such as EMP or Confuse can.';
		scope: 'Four Ember Engine pieces';
		addGameplayRule: #spontaneousCombustionRule;
		yourself
]

{ #category : 'catalog building' }
CGTGEmberEngine >> spontaneousCombustionRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #(burnDamage)
		build: [ :damage | 
			CGTGSpontaneousCombustionRule new
				burnDamage: damage;
				yourself ])
		linking: #(flashpoint whiteHot)
			configure: [ :rule :chest :backpack | rule chestTalent: chest backpackTalent: backpack ];
		yourself
]

{ #category : 'catalog building' }
CGTGEmberEngine >> whiteHot [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'White Hot';
		comment: 'With four Ember Engine pieces and the set''s backpack equipped, the Burn damage debuff lasts 50% longer in PvE or 10% longer in PvP.';
		scope: 'Ember Engine backpack';
		yourself
]
