"
Declares the six Exotic holster equipment layouts.
"
Class {
	#name : 'CGTGExoticHolsters',
	#superclass : 'CGTGExoticWearableGear',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'exotic holsters' }
CGTGExoticHolsters >> centurionScabbard [
	<itemDefinition>
	| piece |
	piece := self exoticNamed: 'Centurion Scabbard' type: #holster.
	self addWeaponDamageCoreTo: piece.
	piece
		addMinor: #criticalHitChance
		minimum: 0.012
		maximum: 0.06.
	piece
		addMinor: #weaponHandling
		minimum: 0
		maximum: 0.08.
	piece addTalent: #counter.
	^ piece
]

{ #category : 'exotic holsters' }
CGTGExoticHolsters >> dodgeCityGunslingersHolster [
	<itemDefinition>
	| piece |
	piece := self exoticNamed: 'Dodge City Gunslinger''s Holster' type: #holster.
	self addWeaponDamageCoreTo: piece.
	piece
		addMinor: #weaponHandling
		minimum: 0
		maximum: 0.08.
	piece
		addMinor: #headshotDamage
		minimum: 0.013
		maximum: 0.1.
	piece addTalent: #quickDraw.
	^ piece
]

{ #category : 'exotic holsters' }
CGTGExoticHolsters >> imperialDynasty [
	<itemDefinition>
	| piece |
	piece := self exoticNamed: 'Imperial Dynasty' type: #holster.
	self addUtilityCoreTo: piece.
	piece
		addMinor: #statusEffects
		minimum: 0.05
		maximum: 0.1.
	piece
		addMinor: #hazardProtection
		minimum: 0.05
		maximum: 0.1.
	piece addTalent: #dragonsGlare.
	^ piece
]

{ #category : 'exotic holsters' }
CGTGExoticHolsters >> nimbleHolster [
	<itemDefinition>
	| piece |
	piece := self exoticNamed: 'Nimble Holster' type: #holster.
	self addWeaponDamageCoreTo: piece.
	piece
		addMinor: #criticalHitChance
		minimum: 0.012
		maximum: 0.06.
	piece
		addMinor: #criticalHitDamage
		minimum: 0.06
		maximum: 0.12.
	piece addTalent: #bobAndWeave.
	^ piece
]

{ #category : 'exotic holsters' }
CGTGExoticHolsters >> shockerPunch [
	<itemDefinition>
	| piece |
	piece := self exoticNamed: 'Shocker Punch' type: #holster.
	self addArmourCoreTo: piece.
	piece
		addMinor: #explosiveResistance
		minimum: 0.01
		maximum: 0.1.
	piece
		addMinor: #hazardProtection
		minimum: 0.05
		maximum: 0.1.
	piece addTalent: #defibrillator.
	^ piece
]

{ #category : 'exotic holsters' }
CGTGExoticHolsters >> waveform [
	<itemDefinition>
	| piece |
	piece := self exoticNamed: 'Waveform' type: #holster.
	self addUtilityCoreTo: piece.
	piece
		addMinor: #gadgetDamageBonus
		minimum: 0
		maximum: 0.1.
	piece
		addMinor: #gadgetHaste
		minimum: 0
		maximum: 0.12.
	piece addTalent: #alternatingCurrent.
	^ piece
]
