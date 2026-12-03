Class {
	#name : 'CGTGRoyalWorks',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'named backpacks' }
CGTGRoyalWorks >> bulldog [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Bulldog'
			brand: #royalWorks
			talent: #perfectComposure.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'talents' }
CGTGRoyalWorks >> perfectComposure [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Composure';
		comment: 'Increases Total Weapon Damage by 20% while in cover.';
		scope: 'Equipped backpack';
		addGameplayRule: #perfectComposureRule;
		relatedTo: #composure;
		yourself
]

{ #category : 'talent rules' }
CGTGRoyalWorks >> perfectComposureRule [
	<gameplayRuleSpec>
	^ CGTGBackpackCombatTalents new composureBonus: 0.20
]

{ #category : 'talents' }
CGTGRoyalWorks >> perfectGunslinger [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Gunslinger';
		comment: 'Swapping weapons increases Total Weapon Damage by 28% for 5 seconds in PvE or by 20% for 4 seconds in PvP. Swapping while the bonus is active removes it and prevents it from reactivating for the same duration.';
		scope: 'Equipped chest';
		addGameplayRule: #perfectGunslingerRule;
		relatedTo: #gunslinger;
		yourself
]

{ #category : 'talent rules' }
CGTGRoyalWorks >> perfectGunslingerRule [
	<gameplayRuleSpec>
	^ CGTGChestTalents new gunslingerPve: 0.28 pvp: 0.20
]

{ #category : 'named vests' }
CGTGRoyalWorks >> robin [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Robin'
			brand: #royalWorks
			talent: #perfectGunslinger.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'brand sets' }
CGTGRoyalWorks >> royalWorks [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Royal Works'
		configureCore: [ :piece | self addWeaponDamageCoreTo: piece ])
		bonusAt: 1 with: {CGSetStatSpec flat: 0.05 to: #weaponHandling};
		bonusAt: 2
			pve: (self weaponDamage: 0.24 for: #lightMachineGun)
			pvp: (self weaponDamage: 0.12 for: #lightMachineGun);
		bonusAt: 3
			pve: {CGSetStatSpec flat: 0.5 to: #accuracy}
			pvp: {CGSetStatSpec flat: 0.4 to: #accuracy};
		yourself
]
