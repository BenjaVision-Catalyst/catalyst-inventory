Class {
	#name : 'CGTGAlpsSummit',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'brand sets' }
CGTGAlpsSummit >> alpsSummit [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Alps Summit Armaments'
		configureCore: [ :piece | self addUtilityCoreTo: piece ])
		bonusAt: 1
			with: {CGSetStatSpec
						groupBonus: 0.18
						to: #gadgetRepair
						group: #gadgetBonusGroup};
		bonusAt: 2
			with: {CGSetStatSpec
						groupBonus: 0.3
						to: #gadgetDuration
						group: #gadgetDurabilityGroup};
		bonusAt: 3 with: {CGSetStatSpec flat: 0.3 to: #gadgetHaste};
		yourself
]

{ #category : 'named gear' }
CGTGAlpsSummit >> motherlyLove [
	<itemDefinition>
	| piece |
	piece := self
			named: 'Motherly Love'
			type: #gloves
			brand: #alpsSummit.
	self addUtilityCoreTo: piece.
	piece addPresetMinor: #gadgetHealthBonus magnitude: 0.25.
	self addBasicMinorTo: piece excluding: nil.
	piece addGameplayRule: #wearableGadgetHealthRule.
	^ piece
		lootFrom: #(lootCraftingRewards);
		yourself
]

{ #category : 'named backpacks' }
CGTGAlpsSummit >> percussiveMaintenance [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Percussive Maintenance'
			brand: #alpsSummit
			talent: #perfectTechSupport.
	self addUtilityCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'talents' }
CGTGAlpsSummit >> perfectTechSupport [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Tech Support';
		comment: 'Defeating an enemy with a gadget increases Total Gadget Damage by 25% for 27 seconds in PvE or 16% for 12 seconds in PvP.';
		scope: 'Equipped backpack';
		addGameplayRule: #perfectTechSupportRule;
		relatedTo: #techSupport;
		yourself
]

{ #category : 'talent rules' }
CGTGAlpsSummit >> perfectTechSupportRule [
	<gameplayRuleSpec>
	^ CGTGBackpackDamageTalents new
		gadgetDamageFor: CGTGGadgetDefeatGearBonusRule
		pve: #(0.25 27)
		pvp: #(0.16 12)
]
