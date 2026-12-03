Class {
	#name : 'CGTGBreakingPoint',
	#superclass : 'CGTGClassifiedGear',
	#category : 'BVC-Gear-ThatGame-Classified-BreakingPoint',
	#package : 'BVC-Gear-ThatGame-Classified-BreakingPoint'
}

{ #category : 'catalog building' }
CGTGBreakingPoint >> breakingPoint [
	<itemSetDefinition>
	^ (self
		classifiedNamed: 'Breaking Point'
		configureCore: [ :piece | self addWeaponDamageCoreTo: piece ])
		bonusAt: 2
			pve: (self weaponDamage: 0.30 for: #rifle)
					, (self weaponDamage: 0.30 for: #marksmanRifle)
			pvp: (self weaponDamage: 0.14 for: #rifle)
					, (self weaponDamage: 0.10 for: #marksmanRifle);
		bonusAt: 3
			pve: {CGSetStatSpec flat: 0.30 to: #headshotDamage.
					CGSetStatSpec flat: 0.30 to: #weaponHandling}
			pvp: {CGSetStatSpec flat: 0.14 to: #headshotDamage.
					CGSetStatSpec flat: 0.15 to: #weaponHandling};
		bonusAt: 4 talents: #(onPoint);
		upgrade: #pointOfNoReturn
			forType: #chest
			atPieces: 4;
		upgrade: #pointOfHonor
			forType: #backpack
			atPieces: 4;
		lootFrom: #(lootLightZone lootDarkZone);
		yourself
]

{ #category : 'catalog building' }
CGTGBreakingPoint >> onPoint [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'On Point';
		comment: 'Rifle and Marksman Rifle hits build stacks up to the magazine capacity while the bonus is inactive. Reloading spends the stacks. In PvE each stack grants 2% Weapon Handling and 4% Weapon Damage for 20 seconds. In PvP each grants 2.5% Weapon Handling and 3.5% Weapon Damage for ten seconds. Reloading during the bonus ends it. The magazine refills when the timer expires. In PvP, switching weapons also clears your progress and refills the outgoing magazine.';
		scope: 'Four Breaking Point pieces';
		addGameplayRule: #onPointRule;
		yourself
]

{ #category : 'catalog building' }
CGTGBreakingPoint >> onPointRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #(weaponDamage weaponHandling weaponDamageGroup)
		build: [ :damage :handling :group | 
			CGTGOnPointRule new
				weaponDamage: damage
					weaponHandling: handling
					group: group;
				yourself ])
		linking: #(rifle marksmanRifle pointOfNoReturn pointOfHonor)
			configure: [ :rule :rifle :marksman :chest :backpack | 
				rule
					eligibleWeapons: {rifle.
							marksman}
					chestTalent: chest
					backpackTalent: backpack ];
		yourself
]

{ #category : 'catalog building' }
CGTGBreakingPoint >> pointOfHonor [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Point of Honor';
		comment: 'With four Breaking Point pieces and the set''s backpack equipped, On Point grants 9% Weapon Damage per stack in PvE or 6% per stack in PvP.';
		scope: 'Breaking Point backpack';
		yourself
]

{ #category : 'catalog building' }
CGTGBreakingPoint >> pointOfNoReturn [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Point of No Return';
		comment: 'With four Breaking Point pieces and the set''s chest equipped, On Point lasts 40 seconds in PvE or 18 seconds in PvP.';
		scope: 'Breaking Point chest';
		yourself
]
