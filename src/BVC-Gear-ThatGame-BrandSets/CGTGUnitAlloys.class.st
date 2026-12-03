Class {
	#name : 'CGTGUnitAlloys',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'named vests' }
CGTGUnitAlloys >> equalizer [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Equalizer'
			brand: #unitAlloys
			talent: #perfectObliterate.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'talents' }
CGTGUnitAlloys >> perfectObliterate [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Obliterate';
		comment: 'Critical hits against enemies add 1% Total Weapon Damage for 10 seconds per hit. Stacks up to 24 times in PvE and 20 times in PvP.';
		scope: 'Equipped chest';
		addGameplayRule: #perfectObliterateRule;
		relatedTo: #obliterate;
		yourself
]

{ #category : 'talent rules' }
CGTGUnitAlloys >> perfectObliterateRule [
	<gameplayRuleSpec>
	^ CGTGChestTalents new obliteratePveCap: 24 pvpCap: 20
]

{ #category : 'brand sets' }
CGTGUnitAlloys >> unitAlloys [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Unit Alloys'
		configureCore: [ :piece | self addWeaponDamageCoreTo: piece ])
		bonusAt: 1
			with: {CGSetStatSpec
						groupBonus: 0.05
						to: #rateOfFire
						group: #weaponTalentGroup};
		bonusAt: 2 with: (self weaponDamage: 0.24 for: #assaultRifle);
		bonusAt: 3
			with: {CGSetStatSpec
						groupBonus: 0.5
						to: #magazineCapacity
						group: #magazineSizeGroup};
		yourself
]
