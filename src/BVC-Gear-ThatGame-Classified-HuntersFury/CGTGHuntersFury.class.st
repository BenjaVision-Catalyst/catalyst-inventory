Class {
	#name : 'CGTGHuntersFury',
	#superclass : 'CGTGClassifiedGear',
	#category : 'BVC-Gear-ThatGame-Classified-HuntersFury',
	#package : 'BVC-Gear-ThatGame-Classified-HuntersFury'
}

{ #category : 'catalog building' }
CGTGHuntersFury >> apexPredator [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Apex Predator';
		comment: 'Amplifies Weapon Damage against enemies within 15 metres by 20% in PvE or 15% in PvP. A weapon kill within that range disorients other enemies within five metres of the defeated enemy and adds a ten-second damage stack. Up to five stacks each multiply Weapon Damage by 1.05 in PvE or 1.04 in PvP.';
		scope: 'Four Hunter''s Fury pieces';
		addGameplayRule: #apexPredatorRule;
		yourself
]

{ #category : 'catalog building' }
CGTGHuntersFury >> apexPredatorRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGApexPredatorRule new
				weaponDamage: damage;
				yourself ])
		linking: #(endlessHunger overwhelmingForce)
			configure: [ :rule :chest :backpack | rule endlessHunger: chest overwhelmingForce: backpack ];
		yourself
]

{ #category : 'catalog building' }
CGTGHuntersFury >> endlessHunger [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Endless Hunger';
		comment: 'Increases the Apex Predator damage stack window from ten to thirty seconds.';
		scope: 'Hunter''s Fury chest';
		yourself
]

{ #category : 'catalog building' }
CGTGHuntersFury >> huntersFury [
	<itemSetDefinition>
	^ (self
		classifiedNamed: 'Hunter''s Fury'
		configureCore: [ :piece | self addWeaponDamageCoreTo: piece ])
		bonusAt: 2
			with: (self weaponDamage: 0.15 for: #shotgun)
					, (self weaponDamage: 0.15 for: #submachineGun);
		bonusAt: 3
			with: {CGSetStatSpec flat: 0.20 to: #armourOnKill.
					CGSetStatSpec flat: 0.50 to: #healthOnKill};
		bonusAt: 4 talents: #(apexPredator);
		upgrade: #endlessHunger
			forType: #chest
			atPieces: 4;
		upgrade: #overwhelmingForce
			forType: #backpack
			atPieces: 4;
		lootFrom: #(lootLightZone lootDarkZone);
		yourself
]

{ #category : 'catalog building' }
CGTGHuntersFury >> overwhelmingForce [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Overwhelming Force';
		comment: 'Increases the Apex Predator disorient radius from five to ten metres around the defeated enemy.';
		scope: 'Hunter''s Fury backpack';
		yourself
]
