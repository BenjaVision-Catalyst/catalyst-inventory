Class {
	#name : 'CGTGHanaU',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'named backpacks' }
CGTGHanaU >> forceMultiplier [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Force Multiplier'
			brand: #hanaU
			talent: #perfectCombinedArms.
	self addUtilityCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'brand sets' }
CGTGHanaU >> hanaU [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Hana-U Corporation'
		configureCore: [ :piece | self addUtilityCoreTo: piece ])
		bonusAt: 1 with: {CGSetStatSpec flat: 0.1 to: #gadgetHaste};
		bonusAt: 2
			with: {CGSetStatSpec
						groupBonus: 0.13
						to: #gadgetDamage
						group: #gadgetBonusGroup};
		bonusAt: 3
			with: {CGSetStatSpec
						groupBonus: 0.18
						to: #weaponDamage
						group: #weaponDamageGroup};
		yourself
]

{ #category : 'talents' }
CGTGHanaU >> perfectCombinedArms [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Combined Arms';
		comment: 'Hitting an enemy with a weapon increases Total Gadget Damage by 30% for 3 seconds in PvE or 16% for 4 seconds in PvP.';
		scope: 'Equipped backpack';
		addGameplayRule: #perfectCombinedArmsRule;
		relatedTo: #combinedArms;
		yourself
]

{ #category : 'talent rules' }
CGTGHanaU >> perfectCombinedArmsRule [
	<gameplayRuleSpec>
	^ CGTGBackpackDamageTalents new
		gadgetDamageFor: CGTGWeaponHitGearBonusRule
		pve: #(0.30 3)
		pvp: #(0.16 4)
]
