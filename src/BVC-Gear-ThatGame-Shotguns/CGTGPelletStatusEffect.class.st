Class {
	#name : 'CGTGPelletStatusEffect',
	#superclass : 'CGGameplayEffect',
	#instVars : [
		'pelletHitFraction'
	],
	#category : 'BVC-Gear-ThatGame-Shotguns',
	#package : 'BVC-Gear-ThatGame-Shotguns'
}

{ #category : 'instance creation' }
CGTGPelletStatusEffect class >> apply: aStatus to: anEnemy pelletHitFraction: aFraction [
	^ (self
		kind: #applyStatus
		target: anEnemy
		value: aStatus
		confirms: #statusApplied) initializePelletHitFraction: aFraction
]

{ #category : 'accessing' }
CGTGPelletStatusEffect >> durationForBase: baseSeconds [
	CGAttributeValue validateMagnitude: baseSeconds.
	baseSeconds > 0
		ifFalse: [ self error: 'Expected a positive base status duration' ].
	^ baseSeconds * pelletHitFraction
]

{ #category : 'initialization' }
CGTGPelletStatusEffect >> initializePelletHitFraction: aFraction [
	CGAttributeValue validateMagnitude: aFraction.
	(pelletHitFraction isNil and: [ aFraction > 0 and: [ aFraction <= 1 ] ])
		ifFalse: [ self error: 'Expected a positive pellet hit fraction' ].
	pelletHitFraction := aFraction.
	^ self
]

{ #category : 'accessing' }
CGTGPelletStatusEffect >> pelletHitFraction [
	^ pelletHitFraction
]
