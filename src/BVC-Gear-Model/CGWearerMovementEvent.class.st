Class {
	#name : 'CGWearerMovementEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'sprinting'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGWearerMovementEvent class >> confirmedFor: aWearer sprinting: isSprinting at: aTime [
	(aWearer notNil and: [ #(true false) includes: isSprinting ])
		ifFalse: [ self error: 'Expected a wearer and confirmed sprinting state' ].
	^ (self
		confirmed: #wearerMovementChanged
		source: aWearer
		target: nil
		at: aTime) initializeSprinting: isSprinting
]

{ #category : 'accessing' }
CGWearerMovementEvent >> factAt: aName [
	aName == #sprinting ifTrue: [ ^ sprinting ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGWearerMovementEvent >> initializeSprinting: isSprinting [
	sprinting := isSprinting.
	^ self
]
