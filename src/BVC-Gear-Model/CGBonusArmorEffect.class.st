Class {
	#name : 'CGBonusArmorEffect',
	#superclass : 'CGGameplayEffect',
	#instVars : [
		'armorCapFraction'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGBonusArmorEffect class >> on: anActor armorFraction: aFraction cappedAt: aCap [
	CGAttributeValue validateMagnitude: aFraction.
	CGAttributeValue validateMagnitude: aCap.
	(anActor notNil and: [ aFraction > 0 and: [ aCap >= aFraction ] ])
		ifFalse: [ self error: 'Expected an actor and a positive armor grant within its cap' ].
	^ (self
		kind: #grantBonusArmor
		target: anActor
		value: aFraction
		confirms: #bonusArmorGranted) initializeArmorCapFraction: aCap
]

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
CGBonusArmorEffect >> armorCapFraction [
	^ armorCapFraction
]

{ #category : 'accessing' }
CGBonusArmorEffect >> armorFraction [
	^ self value
]

{ #category : 'initialization' }
CGBonusArmorEffect >> initializeArmorCapFraction: aFraction [
	armorCapFraction := aFraction.
	^ self
]
