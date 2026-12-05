Class {
	#name : 'CGTGExoticMasks',
	#superclass : 'CGTGExoticWearableGear',
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'catalog building' }
CGTGExoticMasks >> catalyst [
	<itemDefinition>
	| piece |
	piece := self exoticNamed: 'Catalyst' type: #mask.
	self addWeaponDamageCoreTo: piece.
	piece
		addMinor: #hazardProtection
		minimum: 0.05
		maximum: 0.1.
	piece
		addMinor: #statusEffects
		minimum: 0.05
		maximum: 0.1.
	piece addTalent: #chemicalAgent.
	^ piece
		lootFrom: #(lootLm21MarauderAtArmyTerminal lootBrooklynOpenWorldNamedBosses);
		yourself
]

{ #category : 'catalog building' }
CGTGExoticMasks >> catharsis [
	<itemDefinition>
	| piece |
	piece := self exoticNamed: 'Catharsis' type: #mask.
	self addArmourCoreTo: piece.
	piece
		addMinor: #incomingRepair
		minimum: 0.078
		maximum: 0.2.
	piece
		addMinor: #armourRegeneration
		minimum: 1689
		maximum: 4925.
	piece addTalent: #viciousCycle.
	piece addGameplayRule: #gearIncomingRepairRule.
	^ piece
		lootFrom: #(lootMissionExoticRewards lootSeason9RewardTrack);
		yourself
]

{ #category : 'catalog building' }
CGTGExoticMasks >> coyotesMask [
	<itemDefinition>
	| piece |
	piece := self exoticNamed: 'Coyote’s Mask' type: #mask.
	self addWeaponDamageCoreTo: piece.
	piece
		addMinor: #criticalHitChance
		minimum: 0.012
		maximum: 0.06.
	piece
		addMinor: #criticalHitDamage
		minimum: 0.06
		maximum: 0.12.
	piece addTalent: #packInstincts.
	^ piece
		lootFrom: #(lootCoyoteAtJeffersonTradeCentre lootSeason1RewardTrack);
		yourself
]

{ #category : 'catalog building' }
CGTGExoticMasks >> investor [
	<itemDefinition>
	| piece minorMaximums |
	piece := self
			exoticNamed: 'Investor'
			type: #mask
			withModSocket: false.
	piece
		addMajorPool: #gearCoreAttributes
		bounds: {#weaponDamageBonus -> #(0.015 0.15).
				#armour -> #(16594 170000).
				#utility -> #(1 1)}.
	minorMaximums := self minorAttributeMaximums
			reject: [ :entry | #(headshotDamage health gadgetRepairBonus) includes: entry key ].
	3
		timesRepeat: [ piece
				addMinorPool: #gearMinorAttributes
				maximums: minorMaximums
				excludingMajor: true ].
	piece addTalent: #slotted.
	^ piece
		lootFrom: #(lootMissionExoticRewards);
		yourself
]

{ #category : 'catalog building' }
CGTGExoticMasks >> tinkerer [
	<itemDefinition>
	| piece |
	piece := self exoticNamed: 'Tinkerer' type: #mask.
	self addWeaponDamageCoreTo: piece.
	piece
		addMinor: #criticalHitChance
		minimum: 0.012
		maximum: 0.06.
	piece
		addMinor: #criticalHitDamage
		minimum: 0.06
		maximum: 0.12.
	piece addTalent: #abridged.
	^ piece
		lootFrom: #(lootYear7Season1ClimaxBoss);
		lootFrom: #lootYear7Season1MasterClimaxFirstCompletion
			requiringBlueprint: false
			weight: 1;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticMasks >> vile [
	<itemDefinition>
	| piece |
	piece := self exoticNamed: 'Vile' type: #mask.
	self addUtilityCoreTo: piece.
	piece
		addMinor: #statusEffects
		minimum: 0.05
		maximum: 0.1.
	piece
		addMinor: #hazardProtection
		minimum: 0.05
		maximum: 0.1.
	piece addTalent: #toxicDelivery.
	^ piece
		lootFrom: #(lootMissionExoticRewards lootSeason3RewardTrack);
		yourself
]
