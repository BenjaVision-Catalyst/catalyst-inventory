Class {
	#name : 'CGTGExoticBackpacks',
	#superclass : 'CGTGExoticWearableGear',
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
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
		lootFrom: #lootFactionLockboxes
			requiringBlueprint: false
			weight: 0.03;
		yourself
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
		lootFrom: #(lootYear6Season3ClimaxBoss);
		lootFrom: #lootYear6Season3MasterClimaxFirstCompletion
			requiringBlueprint: false
			weight: 1;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticBackpacks >> harrierPrideBackpack [
	<itemDefinition>
	| piece |
	piece := self exoticNamed: 'Harrier Pride' type: #backpack.
	self addAllCoresTo: piece.
	piece addTalent: #harrierPride.
	^ piece
		lootFrom: #(lootMissionExoticRewards);
		yourself
]

{ #category : 'catalog building' }
CGTGExoticBackpacks >> memento [
	<itemDefinition>
	| piece |
	piece := self exoticNamed: 'Memento' type: #backpack.
	self addAllCoresTo: piece.
	piece addTalent: #killConfirmed.
	^ piece
		lootFrom: #(lootMissionExoticRewards lootSeason3RewardTrack);
		yourself
]

{ #category : 'catalog building' }
CGTGExoticBackpacks >> ninjaBikeMessengerBackpack [
	<itemDefinition>
	| piece |
	piece := self exoticNamed: 'NinjaBike Messenger Backpack' type: #backpack.
	self addAllCoresTo: piece.
	piece addTalent: #resourceful.
	^ piece
		lootFrom: #(lootMissionExoticRewards lootSeason11RewardTrack);
		yourself
]
