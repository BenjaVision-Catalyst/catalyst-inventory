Class {
	#name : 'CGTGAegis',
	#superclass : 'CGTGClassifiedGear',
	#category : 'BVC-Gear-ThatGame-Classified-Aegis',
	#package : 'BVC-Gear-ThatGame-Classified-Aegis'
}

{ #category : 'catalog building' }
CGTGAegis >> aegis [
	<itemSetDefinition>
	^ (self
		classifiedNamed: 'Aegis'
		configureCore: [ :piece | self addArmourCoreTo: piece ])
		bonusAt: 2
			pve: {CGSetStatSpec
						groupBonus: 0.70
						to: #health
						group: #totalHealthGroup}
			pvp: {CGSetStatSpec
						groupBonus: 1
						to: #health
						group: #totalHealthGroup};
		bonusAt: 3
			pve: {CGSetStatSpec
						groupBonus: 0.15
						to: #armour
						group: #totalArmourGroup}
			pvp: {CGSetStatSpec
						groupBonus: 0.21
						to: #armour
						group: #totalArmourGroup};
		bonusAt: 4 talents: #(stoic);
		upgrade: #deceit
			forType: #chest
			atPieces: 4;
		upgrade: #polyethylenePlating
			forType: #backpack
			atPieces: 4;
		lootFrom: #(lootLightZone lootDarkZone);
		yourself
]

{ #category : 'catalog building' }
CGTGAegis >> deceit [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Deceit';
		comment: 'With four Aegis pieces and the set''s chest equipped, enemies targeting your deployed Decoy also count towards Stoic.';
		scope: 'Aegis chest';
		yourself
]

{ #category : 'catalog building' }
CGTGAegis >> polyethylenePlating [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Polyethylene Plating';
		comment: 'With four Aegis pieces and the set''s backpack equipped, Stoic grants 5% Damage Resistance per enemy in PvE or 7% per enemy in PvP.';
		scope: 'Aegis backpack';
		yourself
]

{ #category : 'catalog building' }
CGTGAegis >> stoic [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Stoic';
		comment: 'Each enemy targeting you adds 4% Damage Resistance in PvE. In PvP, each enemy firing at you adds 5%. Multiply the result using the number of agents in your group as the decimal part of the multiplier.';
		scope: 'Four Aegis pieces';
		addGameplayRule: #stoicRule;
		yourself
]

{ #category : 'catalog building' }
CGTGAegis >> stoicRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #(damageTaken)
		build: [ :damage | 
			CGTGStoicRule new
				damageTaken: damage;
				yourself ])
		linking: #(decoy deceit polyethylenePlating)
			configure: [ :rule :type :chest :backpack | 
				rule
					decoyType: type
					chestTalent: chest
					backpackTalent: backpack ];
		yourself
]
