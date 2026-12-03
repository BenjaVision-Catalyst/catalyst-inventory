Class {
	#name : 'CGTGHotshot',
	#superclass : 'CGTGClassifiedGear',
	#category : 'BVC-Gear-ThatGame-Classified-Hotshot',
	#package : 'BVC-Gear-ThatGame-Classified-Hotshot'
}

{ #category : 'catalog building' }
CGTGHotshot >> headache [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Headache';
		comment: 'Consecutive Marksman Rifle headshots prepare a next-headshot amplifier, then restore armor, then refill the magazine. From the fourth headshot onward, headshot kills grant all three rewards. The next headshot deals 80% more damage in PvE or 20% more in PvP. Armor rewards restore 10% of maximum armor in PvE or 6% in PvP. At full armor, this grants bonus armor up to 50% or 30%, respectively. A missed headshot resets the cycle.';
		scope: 'Four Hotshot pieces';
		addGameplayRule: #headacheRule;
		yourself
]

{ #category : 'catalog building' }
CGTGHotshot >> headacheRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGHeadacheRule new
				weaponDamage: damage;
				yourself ])
		linking: #(marksmanRifle standTall lucky)
			configure: [ :rule :type :chest :backpack | 
				rule
					marksmanRifle: type
					standTall: chest
					lucky: backpack ];
		yourself
]

{ #category : 'catalog building' }
CGTGHotshot >> hotshot [
	<itemSetDefinition>
	^ (self
		classifiedNamed: 'Hotshot'
		configureCore: [ :piece | self addWeaponDamageCoreTo: piece ])
		bonusAt: 2
			pve: (self weaponDamage: 0.30 for: #marksmanRifle)
			pvp: (self weaponDamage: 0.10 for: #marksmanRifle);
		bonusAt: 3
			pve: {CGSetStatSpec flat: 0.30 to: #headshotDamage.
					CGSetStatSpec flat: 0.30 to: #weaponHandling}
			pvp: {CGSetStatSpec flat: 0.14 to: #headshotDamage.
					CGSetStatSpec flat: 0.30 to: #weaponHandling};
		bonusAt: 4 talents: #(headache);
		upgrade: #standTall
			forType: #chest
			atPieces: 4;
		upgrade: #lucky
			forType: #backpack
			atPieces: 4;
		lootFrom: #(lootLightZone lootDarkZone);
		yourself
]

{ #category : 'catalog building' }
CGTGHotshot >> lucky [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Lucky';
		comment: 'Headache allows one missed headshot per cycle before it resets.';
		scope: 'Hotshot backpack';
		yourself
]

{ #category : 'catalog building' }
CGTGHotshot >> standTall [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Stand Tall';
		comment: 'Raises the Headache bonus armor cap from 50% to 100% in PvE and from 30% to 60% in PvP.';
		scope: 'Hotshot chest';
		yourself
]
