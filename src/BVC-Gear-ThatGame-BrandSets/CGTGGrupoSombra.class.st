Class {
	#name : 'CGTGGrupoSombra',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'named vests' }
CGTGGrupoSombra >> doorKickersKnock [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Door-Kicker’s Knock'
			brand: #grupoSombra
			talent: #perfectSpark.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootDarkZone);
		yourself
]

{ #category : 'named backpacks' }
CGTGGrupoSombra >> festiveDelivery [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Festive Delivery'
			brand: #grupoSombra
			talent: #fireworksShow.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootSpecialEventHoarder);
		yourself
]

{ #category : 'talents' }
CGTGGrupoSombra >> fireworksShow [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Fireworks Show';
		comment: 'Replaces Concussion Grenades with Festive Grenades. A Festive Grenade hit triggers explosions on up to two other enemies within 20 metres in PvE or 10 metres in PvP. PvE explosions use the game’s reference explosion damage. PvP explosions deal 15% of the reference explosion damage.';
		scope: 'Equipped backpack';
		addGameplayRule: #fireworksShowRule;
		yourself
]

{ #category : 'talent rules' }
CGTGGrupoSombra >> fireworksShowRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec references: #() build: [ CGTGFireworksShowRule new ]
]

{ #category : 'brand sets' }
CGTGGrupoSombra >> grupoSombra [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Grupo Sombra S.A.'
		configureCore: [ :piece | self addWeaponDamageCoreTo: piece ])
		bonusAt: 1
			pve: {CGSetStatSpec flat: 0.13 to: #criticalHitDamage}
			pvp: {CGSetStatSpec flat: 0.1 to: #criticalHitDamage};
		bonusAt: 2
			pve: {CGSetStatSpec
						groupBonus: 0.2
						to: #explosiveDamage
						group: #explosiveDamageGroup}
			pvp: {CGSetStatSpec
						groupBonus: 0.15
						to: #explosiveDamage
						group: #explosiveDamageGroup};
		bonusAt: 3
			pve: {CGSetStatSpec flat: 0.39 to: #headshotDamage}
			pvp: {CGSetStatSpec flat: 0.14 to: #headshotDamage};
		yourself
]

{ #category : 'talents' }
CGTGGrupoSombra >> perfectSpark [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Spark';
		comment: 'Damaging an enemy with a gadget increases Total Weapon Damage by 18% for 20 seconds in PvE or 12 seconds in PvP.';
		scope: 'Equipped chest';
		addGameplayRule: #perfectSparkRule;
		relatedTo: #spark;
		yourself
]

{ #category : 'talent rules' }
CGTGGrupoSombra >> perfectSparkRule [
	<gameplayRuleSpec>
	^ CGTGTriggeredChestTalents new sparkPve: #(0.18 20) pvp: #(0.18 12)
]
