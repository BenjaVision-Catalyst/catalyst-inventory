Class {
	#name : 'CGTGAiraldiHoldings',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'brand sets' }
CGTGAiraldiHoldings >> airaldiHoldings [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Airaldi Holdings'
		configureCore: [ :piece | self addWeaponDamageCoreTo: piece ])
		bonusAt: 1
			pve: (self weaponDamage: 0.12 for: #marksmanRifle)
			pvp: (self weaponDamage: 0.06 for: #marksmanRifle);
		bonusAt: 2
			pve: {CGSetStatSpec flat: 0.26 to: #headshotDamage}
			pvp: {CGSetStatSpec flat: 0.1 to: #headshotDamage};
		bonusAt: 3
			pve: {CGSetStatSpec flat: 0.05 to: #damageToArmour}
			pvp: {CGSetStatSpec flat: 0.06 to: #damageToArmour};
		yourself
]

{ #category : 'talents' }
CGTGAiraldiHoldings >> perfectFocus [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Focus';
		comment: 'While aiming through a scope of at least 8×, each full second increases Total Weapon Damage by 6% in PvE or 10% in PvP, up to 60%.';
		scope: 'Equipped chest';
		addGameplayRule: #perfectFocusRule;
		relatedTo: #focus;
		yourself
]

{ #category : 'talent rules' }
CGTGAiraldiHoldings >> perfectFocusRule [
	<gameplayRuleSpec>
	^ CGTGTriggeredChestTalents new
		focusPveRate: 0.06
		pvpRate: 0.10
		cap: 0.60
]

{ #category : 'named vests' }
CGTGAiraldiHoldings >> pristineExample [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Pristine Example'
			brand: #airaldiHoldings
			talent: #perfectFocus.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]
