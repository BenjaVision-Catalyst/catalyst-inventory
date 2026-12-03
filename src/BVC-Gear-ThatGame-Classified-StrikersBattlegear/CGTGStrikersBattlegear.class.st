Class {
	#name : 'CGTGStrikersBattlegear',
	#superclass : 'CGTGClassifiedGear',
	#category : 'BVC-Gear-ThatGame-Classified-StrikersBattlegear',
	#package : 'BVC-Gear-ThatGame-Classified-StrikersBattlegear'
}

{ #category : 'catalog building' }
CGTGStrikersBattlegear >> pressTheAdvantage [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Press the Advantage';
		comment: 'Raises the Striker''s Gamble cap from 100 to 200 stacks. Above 100, stacks decay by three per second in PvE or five in PvP.';
		scope: 'Striker''s Battlegear chest';
		yourself
]

{ #category : 'catalog building' }
CGTGStrikersBattlegear >> riskManagement [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Risk Management';
		comment: 'Raises the Striker''s Gamble amplifier per stack from 0.65% to 0.9% in PvE and from 0.35% to 0.5% in PvP.';
		scope: 'Striker''s Battlegear backpack';
		yourself
]

{ #category : 'catalog building' }
CGTGStrikersBattlegear >> strikersBattlegear [
	<itemSetDefinition>
	^ (self
		classifiedNamed: 'Striker''s Battlegear'
		configureCore: [ :piece | self addWeaponDamageCoreTo: piece ])
		bonusAt: 2 with: {CGSetStatSpec flat: 0.15 to: #weaponHandling};
		bonusAt: 3
			with: {CGSetStatSpec
						groupBonus: 0.15
						to: #rateOfFire
						group: #weaponTalentGroup};
		bonusAt: 4 talents: #(strikersGamble);
		upgrade: #pressTheAdvantage
			forType: #chest
			atPieces: 4;
		upgrade: #riskManagement
			forType: #backpack
			atPieces: 4;
		lootFrom: #(lootLightZone lootDarkZone);
		yourself
]

{ #category : 'catalog building' }
CGTGStrikersBattlegear >> strikersGamble [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Striker''s Gamble';
		comment: 'Confirmed weapon hits add a stack up to 100. Each stack adds 0.65% in PvE or 0.35% in PvP to the Striker damage amplifier. Up to 50 stacks decay by one per second. Above 50 and through 100, two stacks decay per second.';
		scope: 'Four Striker''s Battlegear pieces';
		addGameplayRule: #strikersGambleRule;
		yourself
]

{ #category : 'catalog building' }
CGTGStrikersBattlegear >> strikersGambleRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGStrikersGambleRule new
				weaponDamage: damage;
				yourself ])
		linking: #(pressTheAdvantage riskManagement)
			configure: [ :rule :chest :backpack | rule pressTheAdvantage: chest riskManagement: backpack ];
		yourself
]
