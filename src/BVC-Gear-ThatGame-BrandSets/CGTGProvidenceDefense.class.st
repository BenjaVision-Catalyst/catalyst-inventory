Class {
	#name : 'CGTGProvidenceDefense',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'talents' }
CGTGProvidenceDefense >> perfectGlassCannon [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Glass Cannon';
		comment: 'All damage you deal is amplified by 30% in PvE and 25% in PvP. All damage you take is amplified by 60% in PvE and 50% in PvP.';
		scope: 'Equipped chest';
		addGameplayRule: #perfectGlassCannonRule;
		relatedTo: #glassCannon;
		yourself
]

{ #category : 'talent rules' }
CGTGProvidenceDefense >> perfectGlassCannonRule [
	<gameplayRuleSpec>
	^ CGTGChestTalents new glassCannonPve: #(1.30 1.60) pvp: #(1.25 1.50)
]

{ #category : 'talents' }
CGTGProvidenceDefense >> perfectVigilance [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Vigilance';
		comment: 'Increases Total Weapon Damage by 25%. Taking damage disables the bonus for 3 seconds.';
		scope: 'Equipped backpack';
		addGameplayRule: #perfectVigilanceRule;
		relatedTo: #vigilance;
		yourself
]

{ #category : 'talent rules' }
CGTGProvidenceDefense >> perfectVigilanceRule [
	<gameplayRuleSpec>
	^ CGTGBackpackDamageTalents new vigilanceSuppressedFor: 3
]

{ #category : 'brand sets' }
CGTGProvidenceDefense >> providenceDefense [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Providence Defense'
		configureCore: [ :piece | self addWeaponDamageCoreTo: piece ])
		bonusAt: 1
			pve: {CGSetStatSpec flat: 0.13 to: #headshotDamage}
			pvp: {CGSetStatSpec flat: 0.06 to: #headshotDamage};
		bonusAt: 2 with: {CGSetStatSpec flat: 0.08 to: #criticalHitChance};
		bonusAt: 3
			pve: {CGSetStatSpec flat: 0.13 to: #criticalHitDamage}
			pvp: {CGSetStatSpec flat: 0.2 to: #criticalHitDamage};
		yourself
]

{ #category : 'named backpacks' }
CGTGProvidenceDefense >> theGift [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'The Gift'
			brand: #providenceDefense
			talent: #perfectVigilance.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootDarkZone);
		yourself
]

{ #category : 'named vests' }
CGTGProvidenceDefense >> theSacrifice [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'The Sacrifice'
			brand: #providenceDefense
			talent: #perfectGlassCannon.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]
