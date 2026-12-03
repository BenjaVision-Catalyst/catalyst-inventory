Class {
	#name : 'CGTGBadgerTuff',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'brand sets' }
CGTGBadgerTuff >> badgerTuff [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Badger Tuff'
		configureCore: [ :piece | self addArmourCoreTo: piece ])
		bonusAt: 1
			pve: (self weaponDamage: 0.12 for: #shotgun)
			pvp: (self weaponDamage: 0.1 for: #shotgun);
		bonusAt: 2
			pve: {CGSetStatSpec flat: 0.1 to: #armourOnKill}
			pvp: {CGSetStatSpec flat: 0.12 to: #armourOnKill};
		bonusAt: 3
			pve: {CGSetStatSpec
						groupBonus: 0.15
						to: #armour
						group: #totalArmourGroup}
			pvp: {CGSetStatSpec
						groupBonus: 0.14
						to: #armour
						group: #totalArmourGroup};
		yourself
]

{ #category : 'talents' }
CGTGBadgerTuff >> perfectUnbreakable [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Unbreakable';
		comment: 'When your armor is depleted, repair 100% of maximum armor with a 55-second cooldown in PvE, or 35% with a 30-second cooldown in PvP.';
		scope: 'Equipped chest';
		addGameplayRule: #perfectUnbreakableRule;
		relatedTo: #unbreakable;
		yourself
]

{ #category : 'talent rules' }
CGTGBadgerTuff >> perfectUnbreakableRule [
	<gameplayRuleDefinition>
	^ CGTGUnbreakableRule new
		pve: #(1 55) pvp: #(0.35 30);
		yourself
]

{ #category : 'named vests' }
CGTGBadgerTuff >> zeroFs [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Zero F’s'
			brand: #badgerTuff
			talent: #perfectUnbreakable.
	self addArmourCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]
