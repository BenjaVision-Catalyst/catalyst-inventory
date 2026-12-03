Class {
	#name : 'CGTGRichterKaiser',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'brand sets' }
CGTGRichterKaiser >> richterKaiser [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Richter & Kaiser GmbH'
		configureCore: [ :piece | self addUtilityCoreTo: piece ])
		bonusAt: 1 with: {CGSetStatSpec flat: 0.1 to: #gadgetHaste};
		bonusAt: 2 with: {CGSetStatSpec flat: 0.4 to: #explosiveResistance};
		bonusAt: 3
			with: {CGSetStatSpec
						groupBonus: 0.52
						to: #gadgetRepair
						group: #gadgetBonusGroup};
		yourself
]
