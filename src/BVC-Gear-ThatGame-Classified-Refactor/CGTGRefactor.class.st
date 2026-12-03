Class {
	#name : 'CGTGRefactor',
	#superclass : 'CGTGClassifiedGear',
	#category : 'BVC-Gear-ThatGame-Classified-Refactor',
	#package : 'BVC-Gear-ThatGame-Classified-Refactor'
}

{ #category : 'catalog building' }
CGTGRefactor >> addRefactorCoreTo: aPiece [
	(#(mask chest) includes: aPiece type)
		ifTrue: [ self addUtilityCoreTo: aPiece ]
		ifFalse: [ self addArmourCoreTo: aPiece ]
]

{ #category : 'catalog building' }
CGTGRefactor >> increasedInterest [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Increased Interest';
		comment: 'Raises Return to Sender to 25% wearer repair and 35% ally repair in PvE, and 15% wearer repair and 20% ally repair in PvP.';
		scope: 'Refactor chest';
		yourself
]

{ #category : 'catalog building' }
CGTGRefactor >> overEngineered [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Over-engineered';
		comment: 'At full armor, Return to Sender grants the wearer bonus armor up to 80% of their maximum armor. Allies receive regular repairs.';
		scope: 'Refactor backpack';
		yourself
]

{ #category : 'catalog building' }
CGTGRefactor >> refactor [
	<itemSetDefinition>
	^ (self
		classifiedNamed: 'Refactor'
		configureCore: [ :piece | self addRefactorCoreTo: piece ])
		bonusAt: 2 with: {CGSetStatSpec flat: 0.15 to: #statusEffects};
		bonusAt: 3
			with: {CGSetStatSpec
						groupBonus: 0.25
						to: #gadgetDamage
						group: #gadgetBonusGroup};
		bonusAt: 4 talents: #(returnToSender);
		upgrade: #increasedInterest
			forType: #chest
			atPieces: 4;
		upgrade: #overEngineered
			forType: #backpack
			atPieces: 4;
		lootFrom: #(lootLightZone lootDarkZone);
		yourself
]

{ #category : 'catalog building' }
CGTGRefactor >> returnToSender [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Return to Sender';
		comment: 'Confirmed damage by your equipped gadgets repairs your armor by 10% of the damage in PvE or 5% in PvP. It also repairs each ally within 45 metres for 20% in PvE, or each ally within 30 metres for 10% in PvP.';
		scope: 'Four Refactor pieces';
		addGameplayRule: #returnToSenderRule;
		yourself
]

{ #category : 'catalog building' }
CGTGRefactor >> returnToSenderRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec references: #() build: [ CGTGReturnToSenderRule new ])
		linking: #(increasedInterest overEngineered)
			configure: [ :rule :chest :backpack | rule increasedInterest: chest overEngineered: backpack ];
		yourself
]
