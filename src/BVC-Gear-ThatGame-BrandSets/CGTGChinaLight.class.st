Class {
	#name : 'CGTGChinaLight',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'brand sets' }
CGTGChinaLight >> chinaLight [
	<itemSetDefinition>
	^ (self
		brandNamed: 'China Light Industries'
		configureCore: [ :piece | self addUtilityCoreTo: piece ])
		bonusAt: 1
			with: {CGSetStatSpec
						groupBonus: 0.15
						to: #explosiveDamage
						group: #explosiveDamageGroup};
		bonusAt: 2
			pve: {CGSetStatSpec flat: 0.2 to: #statusEffects}
			pvp: {CGSetStatSpec flat: 0.08 to: #statusEffects};
		bonusAt: 3
			pve: {CGSetStatSpec flat: 0.3 to: #gadgetHaste}
			pvp: {CGSetStatSpec flat: 0.2 to: #gadgetHaste};
		yourself
]

{ #category : 'talents' }
CGTGChinaLight >> perfectShockAndAwe [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Shock and Awe';
		comment: 'Applying a status effect to an enemy increases Total Gadget Damage and Total Gadget Repair by 20% for 27 seconds in PvE or 12% for 20 seconds in PvP.';
		scope: 'Equipped backpack';
		addGameplayRule: #perfectShockAndAweRule;
		relatedTo: #shockAndAwe;
		yourself
]

{ #category : 'talent rules' }
CGTGChinaLight >> perfectShockAndAweRule [
	<gameplayRuleSpec>
	^ CGTGBackpackDamageTalents new
		gadgetDamageAndRepairPve: #(0.20 27)
		pvp: #(0.12 20)
]

{ #category : 'named backpacks' }
CGTGChinaLight >> strategicAlignment [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Strategic Alignment'
			brand: #chinaLight
			talent: #perfectShockAndAwe.
	self addUtilityCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]
