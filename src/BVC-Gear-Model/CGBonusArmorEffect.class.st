Class {
	#name : 'CGBonusArmorEffect',
	#superclass : 'CGGameplayEffect',
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGBonusArmorEffect class >> on: anActor armorFraction: aFraction forSeconds: aDuration [
	CGAttributeValue validateMagnitude: aFraction.
	(anActor notNil and: [ aFraction > 0 ])
		ifFalse: [ self error: 'Expected an actor and positive bonus armor' ].
	^ (self
		kind: #grantBonusArmor
		target: anActor
		value: aFraction
		confirms: #bonusArmorGranted) initializeDurationSeconds: aDuration
]

{ #category : 'accessing' }
CGBonusArmorEffect >> armorFraction [
	^ self value
]
