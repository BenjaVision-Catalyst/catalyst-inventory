Class {
	#name : 'CGTGExoticBackpacks',
	#superclass : 'CGTGExoticWearableGear',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'catalog building' }
CGTGExoticBackpacks >> acostasGoBag [
	<itemDefinition>
	| piece |
	piece := self exoticNamed: 'Acosta''s Go-Bag' type: #backpack.
	self addUtilityCoreTo: piece.
	piece
		addMinor: #gadgetDamageBonus
		minimum: 0.013
		maximum: 0.10.
	piece
		addMinor: #gadgetHaste
		minimum: 0.06
		maximum: 0.12.
	piece addTalent: #oneInTheHandTwoInTheBag.
	^ piece
]

{ #category : 'catalog building' }
CGTGExoticBackpacks >> addAllCoresTo: piece [
	self
		addWeaponDamageCoreTo: piece;
		addArmourCoreTo: piece;
		addUtilityCoreTo: piece
]

{ #category : 'catalog building' }
CGTGExoticBackpacks >> birdiesQuickFixPack [
	<itemDefinition>
	| piece |
	piece := self exoticNamed: 'Birdie''s Quick Fix Pack' type: #backpack.
	self addUtilityCoreTo: piece.
	piece
		addMinor: #gadgetHaste
		minimum: 0.06
		maximum: 0.12.
	piece
		addMinor: #gadgetRepairBonus
		minimum: 0.078
		maximum: 0.20.
	piece addTalent: #combatMedic.
	^ piece
]

{ #category : 'catalog building' }
CGTGExoticBackpacks >> harrierPrideBackpack [
	<itemDefinition>
	| piece |
	piece := self exoticNamed: 'Harrier Pride' type: #backpack.
	self addAllCoresTo: piece.
	piece addTalent: #harrierPride.
	^ piece
]

{ #category : 'catalog building' }
CGTGExoticBackpacks >> memento [
	<itemDefinition>
	| piece |
	piece := self exoticNamed: 'Memento' type: #backpack.
	self addAllCoresTo: piece.
	piece addTalent: #killConfirmed.
	^ piece
]

{ #category : 'catalog building' }
CGTGExoticBackpacks >> ninjaBikeMessengerBackpack [
	<itemDefinition>
	| piece |
	piece := self exoticNamed: 'NinjaBike Messenger Backpack' type: #backpack.
	self addAllCoresTo: piece.
	piece addTalent: #resourceful.
	^ piece
]
