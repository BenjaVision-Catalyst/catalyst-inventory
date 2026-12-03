Class {
	#name : 'CGTGTruePatriot',
	#superclass : 'CGTGClassifiedGear',
	#category : 'BVC-Gear-ThatGame-Classified-TruePatriot',
	#package : 'BVC-Gear-ThatGame-Classified-TruePatriot'
}

{ #category : 'catalog building' }
CGTGTruePatriot >> patriotRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #(weaponDamage gadgetDamage meleeDamage grenadeDamage)
		build: [ :weapon :gadget :melee :grenade | 
			CGTGPatriotRule new
				damageAttributes: {weapon.
						gadget.
						melee.
						grenade};
				yourself ])
		linking: #(wavingTheFlag patrioticBoost)
			configure: [ :rule :chest :backpack | rule wavingTheFlag: chest patrioticBoost: backpack ];
		yourself
]

{ #category : 'catalog building' }
CGTGTruePatriot >> patrioticBoost [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Patriotic Boost';
		comment: 'Raises Red, White and Blue to 30% increased enemy damage taken, 5% armor repair and 20% reduced enemy damage in PvE. In PvP the corresponding effects are 10%, 2% and 10%.';
		scope: 'True Patriot backpack';
		yourself
]

{ #category : 'catalog building' }
CGTGTruePatriot >> redWhiteAndBlue [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Red, White and Blue';
		comment: 'Weapon hits apply the current flag, rotating every two seconds. In PvE Red amplifies damage taken by 15%, White allows one 2% armor repair per second for you and your allies, and Blue reduces enemy damage by 10%. PvP uses 6%, 1%, and 6%. A Full Flag death causes an explosion within five metres in PvE or six in PvP, based on the wearer''s total health and armor. Named enemies produce a smaller explosion.';
		scope: 'Four True Patriot pieces';
		addGameplayRule: #patriotRule;
		yourself
]

{ #category : 'catalog building' }
CGTGTruePatriot >> truePatriot [
	<itemSetDefinition>
	^ (self
		classifiedNamed: 'True Patriot'
		configureCore: [ :piece | self addArmourCoreTo: piece ])
		bonusAt: 2 with: {CGSetStatSpec flat: 0.15 to: #weaponHandling};
		bonusAt: 3
			with: {CGSetStatSpec
						groupBonus: 0.30
						to: #magazineCapacity
						group: #magazineSizeGroup};
		bonusAt: 4 talents: #(redWhiteAndBlue);
		upgrade: #wavingTheFlag
			forType: #chest
			atPieces: 4;
		upgrade: #patrioticBoost
			forType: #backpack
			atPieces: 4;
		lootFrom: #(lootLightZone lootDarkZone);
		yourself
]

{ #category : 'catalog building' }
CGTGTruePatriot >> wavingTheFlag [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Waving the Flag';
		comment: 'Shortens each Red, White and Blue phase from two seconds to one in PvE or 1.4 seconds in PvP.';
		scope: 'True Patriot chest';
		yourself
]
