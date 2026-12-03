Class {
	#name : 'CGTGExoticGloves',
	#superclass : 'CGTGExoticWearableGear',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'gear definitions' }
CGTGExoticGloves >> bloodyKnuckles [
	<itemDefinition>
	^ self offensiveGlovesNamed: 'Bloody Knuckles' talent: #overTheTop
]

{ #category : 'gear definitions' }
CGTGExoticGloves >> btsuDatagloves [
	<itemDefinition>
	| piece |
	piece := self exoticNamed: 'BTSU Datagloves' type: #gloves.
	piece addFixed: #utility magnitude: 1.
	piece
		addMinor: #gadgetHaste
		minimum: 0.06
		maximum: 0.12.
	piece
		addMinor: #gadgetRepairBonus
		minimum: 0.078
		maximum: 0.20.
	piece addTalent: #transferenceOverclock.
	^ piece
]

{ #category : 'gear definitions' }
CGTGExoticGloves >> exodusGloves [
	<itemDefinition>
	^ self offensiveGlovesNamed: 'Exodus Gloves' talent: #smokeScreen
]

{ #category : 'gear definitions' }
CGTGExoticGloves >> offensiveGlovesNamed: aLabel talent: aTalent [
	| piece |
	piece := self exoticNamed: aLabel type: #gloves.
	self addWeaponDamageCoreTo: piece.
	piece
		addMinor: #criticalHitChance
		minimum: 0.012
		maximum: 0.06.
	piece
		addMinor: #criticalHitDamage
		minimum: 0.06
		maximum: 0.12.
	piece addTalent: aTalent.
	^ piece
]

{ #category : 'gear definitions' }
CGTGExoticGloves >> overdogs [
	<itemDefinition>
	^ self offensiveGlovesNamed: 'Overdogs' talent: #weakestLink
]

{ #category : 'gear definitions' }
CGTGExoticGloves >> ruggedGauntlets [
	<itemDefinition>
	^ self offensiveGlovesNamed: 'Rugged Gauntlets' talent: #ironGrip
]
