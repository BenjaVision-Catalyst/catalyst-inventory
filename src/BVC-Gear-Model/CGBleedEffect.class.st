Class {
	#name : 'CGBleedEffect',
	#superclass : 'CGGameplayEffect',
	#instVars : [
		'armorDamageFraction'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGBleedEffect class >> on: anActor armorDamageFraction: aFraction overSeconds: aDuration [
	^ (self
		applyStatus: #bleed
		to: anActor
		forSeconds: aDuration) initializeArmorDamageFraction: aFraction
]

{ #category : 'accessing' }
CGBleedEffect >> armorDamageFraction [
	^ armorDamageFraction
]

{ #category : 'initialization' }
CGBleedEffect >> initializeArmorDamageFraction: aFraction [
	CGAttributeValue validateMagnitude: aFraction.
	(armorDamageFraction isNil and: [ aFraction >= 0 ])
		ifFalse: [ self error: 'Expected a nonnegative armor damage fraction' ].
	armorDamageFraction := aFraction.
	^ self
]
