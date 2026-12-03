Class {
	#name : 'CGTGUzinaGetica',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'named vests' }
CGTGUzinaGetica >> closer [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Closer'
			brand: #uzinaGetica
			talent: #perfectSpotter.
	self addArmourCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'talents' }
CGTGUzinaGetica >> perfectSpotter [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Spotter';
		comment: 'Amplifies Weapon Damage and Gadget Damage against pulsed enemies by 20% in PvE and 15% in PvP.';
		scope: 'Equipped chest';
		addGameplayRule: #perfectSpotterRule;
		relatedTo: #spotter;
		yourself
]

{ #category : 'talent rules' }
CGTGUzinaGetica >> perfectSpotterRule [
	<gameplayRuleSpec>
	^ CGTGChestTalents new spotterPve: 1.20 pvp: 1.15
]

{ #category : 'talents' }
CGTGUzinaGetica >> perfectlyOpportunistic [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Opportunistic';
		comment: 'Hitting an enemy with a Shotgun or Marksman Rifle amplifies the damage it takes from all sources by 15% for 5 seconds.';
		scope: 'Equipped backpack';
		addGameplayRule: #perfectlyOpportunisticRule;
		relatedTo: #opportunistic;
		yourself
]

{ #category : 'talent rules' }
CGTGUzinaGetica >> perfectlyOpportunisticRule [
	<gameplayRuleSpec>
	^ CGTGBackpackSupportTalents new opportunisticFactor: 1.15
]

{ #category : 'named backpacks' }
CGTGUzinaGetica >> theSetup [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'The Setup'
			brand: #uzinaGetica
			talent: #perfectlyOpportunistic.
	self addArmourCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'brand sets' }
CGTGUzinaGetica >> uzinaGetica [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Uzina Getica'
		configureCore: [ :piece | self addArmourCoreTo: piece ])
		bonusAt: 1
			pve: {CGSetStatSpec
						groupBonus: 0.05
						to: #armour
						group: #totalArmourGroup}
			pvp: {CGSetStatSpec
						groupBonus: 0.07
						to: #armour
						group: #totalArmourGroup};
		bonusAt: 2
			pve: {CGSetStatSpec flat: 0.1 to: #armourOnKill}
			pvp: {CGSetStatSpec flat: 0.12 to: #armourOnKill};
		bonusAt: 3
			pve: {CGSetStatSpec flat: 0.3 to: #hazardProtection}
			pvp: {CGSetStatSpec flat: 0.4 to: #hazardProtection};
		yourself
]
