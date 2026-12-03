Class {
	#name : 'CGTGGolanGear',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'named backpacks' }
CGTGGolanGear >> anarchistsCookbook [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Anarchist''s Cookbook'
			brand: #golanGear
			talent: #perfectlyWicked.
	self addArmourCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone lootDarkZone lootVivianConleyStoryBoss);
		yourself
]

{ #category : 'brand sets' }
CGTGGolanGear >> golanGear [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Golan Gear Ltd'
		configureCore: [ :piece | self addArmourCoreTo: piece ])
		bonusAt: 1
			pve: {CGSetStatSpec flat: 0.2 to: #explosiveResistance}
			pvp: {CGSetStatSpec flat: 0.3 to: #explosiveResistance};
		bonusAt: 2
			pve: {CGSetStatSpec flat: 0.015 to: #armourRegenerationRate}
			pvp: {CGSetStatSpec flat: 0.005 to: #armourRegenerationRate};
		bonusAt: 3
			with: {CGSetStatSpec
						groupBonus: 1.5
						to: #threat
						group: #threatGroup};
		yourself
]

{ #category : 'named vests' }
CGTGGolanGear >> hunterKiller [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Hunter-Killer'
			brand: #golanGear
			talent: #perfectIntimidate.
	self addArmourCoreTo: piece.
	^ piece
		lootFrom: #(lootOffWhiteCache lootCassieMendoza);
		yourself
]

{ #category : 'talents' }
CGTGGolanGear >> perfectIntimidate [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Intimidate';
		comment: 'While you have bonus armor, gain three stacks per full second up to ten stacks in PvE or twelve in PvP. Against enemies within 10 metres, stack a 4% Weapon Damage multiplier in PvE or a 2% multiplier in PvP. Lose all stacks when your bonus armor is gone.';
		scope: 'Equipped chest';
		addGameplayRule: #perfectIntimidateRule;
		relatedTo: #intimidate;
		yourself
]

{ #category : 'talent rules' }
CGTGGolanGear >> perfectIntimidateRule [
	<gameplayRuleSpec>
	^ CGTGWeaponAndArmorTalents new intimidatePveCap: 10 pvpCap: 12
]

{ #category : 'talents' }
CGTGGolanGear >> perfectlyWicked [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Wicked';
		comment: 'Applying a status effect to an enemy increases Total Weapon Damage by 18% for 27 seconds.';
		scope: 'Equipped backpack';
		addGameplayRule: #perfectlyWickedRule;
		relatedTo: #wicked;
		yourself
]

{ #category : 'talent rules' }
CGTGGolanGear >> perfectlyWickedRule [
	<gameplayRuleSpec>
	^ CGTGBackpackDamageTalents new statusWeaponDamageFor: 27
]
