Class {
	#name : 'CGTGShinyMonkey',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'named backpacks' }
CGTGShinyMonkey >> axel [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Axel'
			brand: #shinyMonkey
			talent: #perfectEnergize.
	self addUtilityCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named gear' }
CGTGShinyMonkey >> grease [
	<itemDefinition>
	| piece |
	piece := self
			named: 'Grease'
			type: #kneepads
			brand: #shinyMonkey.
	self addUtilityCoreTo: piece.
	piece addPresetMinor: #statusEffects magnitude: 0.16.
	self addBasicMinorTo: piece excluding: nil.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'talents' }
CGTGShinyMonkey >> perfectEnergize [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Energize';
		comment: 'Using an armor kit grants +1 Gadget Tier for 15 seconds. At Gadget Tier 6, it grants Overcharge for 15 seconds instead. Cooldown is 30 seconds.';
		scope: 'Equipped backpack';
		addGameplayRule: #perfectEnergizeRule;
		relatedTo: #energize;
		yourself
]

{ #category : 'talent rules' }
CGTGShinyMonkey >> perfectEnergizeRule [
	<gameplayRuleSpec>
	^ CGTGBackpackSupportTalents new energizeCooldown: 30
]

{ #category : 'brand sets' }
CGTGShinyMonkey >> shinyMonkey [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Shiny Monkey'
		configureCore: [ :piece | self addUtilityCoreTo: piece ])
		bonusAt: 1
			with: {CGSetStatSpec
						groupBonus: 0.15
						to: #gadgetDuration
						group: #gadgetDurabilityGroup};
		bonusAt: 2 with: (self gadgetEfficiency: 0.05);
		bonusAt: 3
			with: {CGSetStatSpec
						groupBonus: 0.52
						to: #gadgetRepair
						group: #gadgetBonusGroup};
		yourself
]
