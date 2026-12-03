Class {
	#name : 'CGTGAcesAndEights',
	#superclass : 'CGTGClassifiedGear',
	#category : 'BVC-Gear-ThatGame-Classified-AcesAndEights',
	#package : 'BVC-Gear-ThatGame-Classified-AcesAndEights'
}

{ #category : 'catalog building' }
CGTGAcesAndEights >> aceInTheSleeve [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Ace in the Sleeve';
		comment: 'With four Aces & Eights pieces and the set''s backpack equipped, a revealed hand grants one additional amplified shot.';
		scope: 'Aces & Eights backpack';
		yourself
]

{ #category : 'catalog building' }
CGTGAcesAndEights >> acesAndEights [
	<itemSetDefinition>
	^ (self
		classifiedNamed: 'Aces & Eights'
		configureCore: [ :piece | self addWeaponDamageCoreTo: piece ])
		bonusAt: 2
			pve: (self weaponDamage: 0.30 for: #marksmanRifle)
					, (self weaponDamage: 0.30 for: #rifle)
			pvp: (self weaponDamage: 0.10 for: #marksmanRifle)
					, (self weaponDamage: 0.14 for: #rifle);
		bonusAt: 3
			pve: {CGSetStatSpec flat: 0.30 to: #headshotDamage.
					CGSetStatSpec flat: 0.30 to: #weaponHandling}
			pvp: {CGSetStatSpec flat: 0.14 to: #headshotDamage.
					CGSetStatSpec flat: 0.15 to: #weaponHandling};
		bonusAt: 4 talents: #(deadMansHand);
		upgrade: #noLimit
			forType: #chest
			atPieces: 4;
		upgrade: #aceInTheSleeve
			forType: #backpack
			atPieces: 4;
		lootFrom: #(lootLightZone lootDarkZone);
		yourself
]

{ #category : 'catalog building' }
CGTGAcesAndEights >> deadMansHand [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Dead Man''s Hand';
		comment: 'Rifle and Marksman Rifle hits flip one card, or two on a headshot. Revealing five cards amplifies upcoming shots by 75% in PvE or 30% in PvP. Four of a Kind grants four amplified shots, Full House three, Aces and Eights two, and any other hand one.';
		scope: 'Four Aces & Eights pieces';
		addGameplayRule: #deadMansHandRule;
		yourself
]

{ #category : 'catalog building' }
CGTGAcesAndEights >> deadMansHandRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGDeadMansHandRule new
				weaponDamage: damage;
				yourself ])
		linking: #(rifle marksmanRifle noLimit aceInTheSleeve)
			configure: [ :rule :rifle :marksman :chest :backpack | 
				rule
					eligibleWeapons: {rifle.
							marksman}
					chestTalent: chest
					backpackTalent: backpack ];
		yourself
]

{ #category : 'catalog building' }
CGTGAcesAndEights >> noLimit [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'No Limit';
		comment: 'With four Aces & Eights pieces and the set''s chest equipped, Dead Man''s Hand amplifies shots by 100% in PvE or 50% in PvP.';
		scope: 'Aces & Eights chest';
		yourself
]
