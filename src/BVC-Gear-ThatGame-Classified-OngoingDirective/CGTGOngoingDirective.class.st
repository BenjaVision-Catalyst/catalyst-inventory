Class {
	#name : 'CGTGOngoingDirective',
	#superclass : 'CGTGClassifiedGear',
	#category : 'BVC-Gear-ThatGame-Classified-OngoingDirective',
	#package : 'BVC-Gear-ThatGame-Classified-OngoingDirective'
}

{ #category : 'catalog building' }
CGTGOngoingDirective >> ongoingDirective [
	<itemSetDefinition>
	^ (self
		classifiedNamed: 'Ongoing Directive'
		configureCore: [ :piece | self addWeaponDamageCoreTo: piece ])
		bonusAt: 2 with: {CGSetStatSpec flat: 0.15 to: #statusEffects};
		bonusAt: 3 with: {CGSetStatSpec flat: 0.30 to: #reloadSpeed};
		bonusAt: 4 talents: #(rulesOfEngagement);
		upgrade: #parabellumRounds
			forType: #chest
			atPieces: 4;
		upgrade: #traumaSpecialist
			forType: #backpack
			atPieces: 4;
		lootFrom: #(lootLightZone lootDarkZone);
		yourself
]

{ #category : 'catalog building' }
CGTGOngoingDirective >> parabellumRounds [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Parabellum Rounds';
		comment: 'Raises the wearer''s Hollow-Point Ammo amplification from 40% to 60% in PvE and from 20% to 38% in PvP. The party still receives the base amplification.';
		scope: 'Ongoing Directive chest';
		yourself
]

{ #category : 'catalog building' }
CGTGOngoingDirective >> rulesOfEngagement [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Rules of Engagement';
		comment: 'Shooting a status-affected enemy marks them for ten seconds. Killing a marked enemy with your weapon grants a magazine of Hollow-Point Ammo for that weapon and half a magazine for each ally''s active weapon. Hollow-Point Ammo adds 40% Weapon Damage in PvE or 20% in PvP and applies Bleed on a hit.';
		scope: 'Four Ongoing Directive pieces';
		addGameplayRule: #rulesOfEngagementRule;
		yourself
]

{ #category : 'catalog building' }
CGTGOngoingDirective >> rulesOfEngagementRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #(weaponDamage magazineCapacityStat bleedDamage bleedDuration)
		build: [ :damage :magazine :bleed :duration | 
			CGTGRulesOfEngagement new
				weaponDamage: damage
					magazineCapacity: magazine
					bleedDamage: bleed
					bleedDuration: duration;
				yourself ])
		linking: #(parabellumRounds traumaSpecialist)
			configure: [ :rule :chest :backpack | rule parabellumRounds: chest traumaSpecialist: backpack ];
		yourself
]

{ #category : 'catalog building' }
CGTGOngoingDirective >> traumaSpecialist [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Trauma Specialist';
		comment: 'Increases the wearer''s Bleed duration by 50% and Bleed damage by 100% in PvE. The increases are 20% duration and 50% damage in PvP.';
		scope: 'Ongoing Directive backpack';
		yourself
]
