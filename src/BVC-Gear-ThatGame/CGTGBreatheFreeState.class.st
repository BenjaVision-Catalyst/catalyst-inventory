Class {
	#name : 'CGTGBreatheFreeState',
	#superclass : 'Object',
	#instVars : [
		'charge',
		'lastMovementAt',
		'speedBonusUntil'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'instance creation' }
CGTGBreatheFreeState class >> empty [
	^ self new
		initializeCharge: 0
		lastMovementAt: nil
		speedBonusUntil: nil
]

{ #category : 'testing' }
CGTGBreatheFreeState >> hasCharge [
	^ charge >= 1
]

{ #category : 'testing' }
CGTGBreatheFreeState >> hasSpeedBonusAt: aTime [
	^ speedBonusUntil notNil and: [ aTime < speedBonusUntil ]
]

{ #category : 'initialization' }
CGTGBreatheFreeState >> initializeCharge: anAmount lastMovementAt: aTime speedBonusUntil: anExpiry [
	charge ifNotNil: [ self error: 'Breathe Free state is already initialized' ].
	charge := anAmount.
	lastMovementAt := aTime.
	speedBonusUntil := anExpiry.
	^ self
]

{ #category : 'transitions' }
CGTGBreatheFreeState >> recordMovement: anEvent capacity: aCapacity [
	| rate |
	(lastMovementAt notNil and: [ anEvent startsAt < lastMovementAt ])
		ifTrue: [ self error: 'Confirmed movement intervals cannot overlap' ].
	rate := anEvent mode
			caseOf: {[ #stationary ] -> [ 0 ].
					[ #moving ] -> [ 4 ].
					[ #sprinting ] -> [ 8 ]}.
	^ self class new
		initializeCharge: (charge + (anEvent duration * rate) min: aCapacity)
		lastMovementAt: anEvent time
		speedBonusUntil: speedBonusUntil
]

{ #category : 'transitions' }
CGTGBreatheFreeState >> refreshSpeedBonusAt: aTime [
	^ self class new
		initializeCharge: charge
		lastMovementAt: lastMovementAt
		speedBonusUntil: aTime + 10
]

{ #category : 'transitions' }
CGTGBreatheFreeState >> spendCharge [
	^ self class new
		initializeCharge: charge - 1
		lastMovementAt: lastMovementAt
		speedBonusUntil: speedBonusUntil
]
