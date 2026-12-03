Class {
	#name : 'CGTGWalkerHarris',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'named vests' }
CGTGWalkerHarris >> chainkiller [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Chainkiller'
			brand: #walkerHarris
			talent: #perfectHeadhunter.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named backpacks' }
CGTGWalkerHarris >> matador [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Matador'
			brand: #walkerHarris
			talent: #perfectAdrenalineRush.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootDarkZone);
		yourself
]

{ #category : 'talents' }
CGTGWalkerHarris >> perfectAdrenalineRush [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Adrenaline Rush';
		comment: 'An enemy within 10 metres grants 23% of your maximum armor as bonus armor in PvE, up to 3 stacks. Each stack lasts 5 seconds and each enemy has a 5-second cooldown. In PvP, the range is 10 metres, the grant is 10%, the cap is 2 stacks, and each duration and cooldown is 4 seconds.';
		scope: 'Equipped backpack';
		addGameplayRule: #perfectAdrenalineRushRule;
		relatedTo: #adrenalineRush;
		yourself
]

{ #category : 'talent rules' }
CGTGWalkerHarris >> perfectAdrenalineRushRule [
	<gameplayRuleSpec>
	^ CGTGBackpackArmorTalents new
		armorRule: CGTGAdrenalineRushRule
		pve: #(0.23 5 3 10)
		pvp: #(0.10 4 2 10)
]

{ #category : 'talents' }
CGTGWalkerHarris >> perfectHeadhunter [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Headhunter';
		comment: 'After a headshot defeat, the next hit gains 150% of the killing blow’s damage within 30 seconds in PvE, or 50% within 8 seconds in PvP. The bonus is capped at 800% of Weapon Damage in PvE and 300% in PvP, rising to 1250% and 450% respectively above 150% Headshot Damage.';
		scope: 'Equipped chest';
		addGameplayRule: #perfectHeadhunterRule;
		relatedTo: #headhunter;
		yourself
]

{ #category : 'talent rules' }
CGTGWalkerHarris >> perfectHeadhunterRule [
	<gameplayRuleSpec>
	^ CGTGWeaponAndArmorTalents new headhunterPveFraction: 1.50 pvpFraction: 0.50
]

{ #category : 'brand sets' }
CGTGWalkerHarris >> walkerHarris [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Walker, Harris & Co.'
		configureCore: [ :piece | self addWeaponDamageCoreTo: piece ])
		bonusAt: 1
			with: {CGSetStatSpec
						groupBonus: 0.06
						to: #weaponDamage
						group: #weaponDamageGroup};
		bonusAt: 2 with: {CGSetStatSpec flat: 0.05 to: #damageToArmour};
		bonusAt: 3 with: {CGSetStatSpec flat: 0.1 to: #healthDamage};
		yourself
]
