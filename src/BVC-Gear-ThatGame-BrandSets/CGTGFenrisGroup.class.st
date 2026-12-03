Class {
	#name : 'CGTGFenrisGroup',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'brand sets' }
CGTGFenrisGroup >> fenrisGroup [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Fenris Group AB'
		configureCore: [ :piece | self addWeaponDamageCoreTo: piece ])
		bonusAt: 1 with: (self weaponDamage: 0.12 for: #assaultRifle);
		bonusAt: 2
			pve: {CGSetStatSpec
						groupBonus: 0.32
						to: #magazineCapacity
						group: #magazineSizeGroup}
			pvp: {CGSetStatSpec
						groupBonus: 0.2
						to: #magazineCapacity
						group: #magazineSizeGroup};
		bonusAt: 3 with: {CGSetStatSpec flat: 0.5 to: #stability};
		yourself
]

{ #category : 'named vests' }
CGTGFenrisGroup >> ferociousCalm [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Ferocious Calm'
			brand: #fenrisGroup
			talent: #perfectOverwatch.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootDarkZone);
		yourself
]

{ #category : 'talents' }
CGTGFenrisGroup >> perfectOverwatch [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Overwatch';
		comment: 'After 8 seconds in cover in PvE or 6 seconds in PvP, you and your allies gain 14% or 18% Total Weapon Damage and Gadget Damage respectively. The bonus lasts while you stay in cover or move directly between cover positions.';
		scope: 'Equipped chest';
		addGameplayRule: #perfectOverwatchRule;
		relatedTo: #overwatch;
		yourself
]

{ #category : 'talent rules' }
CGTGFenrisGroup >> perfectOverwatchRule [
	<gameplayRuleSpec>
	^ CGTGTeamSupportTalents new overwatchPve: #(8 0.14) pvp: #(6 0.18)
]
