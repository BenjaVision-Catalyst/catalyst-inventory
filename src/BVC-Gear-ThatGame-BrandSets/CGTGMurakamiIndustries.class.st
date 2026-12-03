Class {
	#name : 'CGTGMurakamiIndustries',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'named gear' }
CGTGMurakamiIndustries >> emperorsGuard [
	<itemDefinition>
	| piece |
	piece := self
			named: 'Emperor’s Guard'
			type: #kneepads
			brand: #murakamiIndustries.
	self addUtilityCoreTo: piece.
	piece addPresetMinor: #armourRegenerationRate magnitude: 0.01.
	self addBasicMinorTo: piece excluding: nil.
	piece addGameplayRule: #wearableArmourRegenerationRateRule.
	^ piece
		lootFrom: #(lootDarkZone);
		yourself
]

{ #category : 'brand sets' }
CGTGMurakamiIndustries >> murakamiIndustries [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Murakami Industries'
		configureCore: [ :piece | self addUtilityCoreTo: piece ])
		bonusAt: 1
			with: {CGSetStatSpec
						groupBonus: 0.15
						to: #gadgetDuration
						group: #gadgetDurabilityGroup};
		bonusAt: 2
			with: {CGSetStatSpec
						groupBonus: 0.35
						to: #gadgetRepair
						group: #gadgetBonusGroup};
		bonusAt: 3
			with: {CGSetStatSpec
						groupBonus: 0.18
						to: #gadgetDamage
						group: #gadgetBonusGroup};
		yourself
]
