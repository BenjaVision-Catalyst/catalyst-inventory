Class {
	#name : 'CGTGUrbanLookout',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'talents' }
CGTGUrbanLookout >> perfectProtectedReload [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Protected Reload';
		comment: 'Gain bonus armor equal to 40% of your maximum armor while reloading in PvE or 15% in PvP. Each other ally gains up to 30% or 12% respectively while they reload, based on the number of armor cores you have equipped.';
		scope: 'Equipped chest';
		addGameplayRule: #perfectProtectedReloadRule;
		relatedTo: #protectedReload;
		yourself
]

{ #category : 'talent rules' }
CGTGUrbanLookout >> perfectProtectedReloadRule [
	<gameplayRuleSpec>
	^ CGTGTeamSupportTalents new protectedReloadPve: #(0.40 0.30) pvp: #(0.15 0.12)
]

{ #category : 'named vests' }
CGTGUrbanLookout >> sleight [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Sleight'
			brand: #urbanLookout
			talent: #perfectProtectedReload.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'brand sets' }
CGTGUrbanLookout >> urbanLookout [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Urban Lookout'
		configureCore: [ :piece | self addWeaponDamageCoreTo: piece ])
		bonusAt: 1
			pve: {CGSetStatSpec flat: 0.05 to: #weaponHandling}
			pvp: {CGSetStatSpec flat: 0.1 to: #weaponHandling};
		bonusAt: 2
			pve: (self weaponDamage: 0.24 for: #marksmanRifle)
			pvp: (self weaponDamage: 0.1 for: #marksmanRifle);
		bonusAt: 3
			pve: {CGSetStatSpec
						groupBonus: 0.45
						to: #gadgetDuration
						group: #gadgetDurabilityGroup}
			pvp: {CGSetStatSpec
						groupBonus: 0.3
						to: #gadgetDuration
						group: #gadgetDurabilityGroup};
		yourself
]
