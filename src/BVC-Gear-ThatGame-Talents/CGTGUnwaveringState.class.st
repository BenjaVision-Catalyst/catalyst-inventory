"
The active Unwavering window or shared swap-away lockout.
"
Class {
	#name : 'CGTGUnwaveringState',
	#superclass : 'CFObject',
	#instVars : [
		'weapon',
		'buffUntil',
		'lockoutUntil'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'instance creation' }
CGTGUnwaveringState class >> activeFor: aWeapon until: aTime [
	^ self new
		initializeWeapon: aWeapon
		buffUntil: aTime
		lockoutUntil: nil
]

{ #category : 'instance creation' }
CGTGUnwaveringState class >> lockedUntil: aTime [
	^ self new
		initializeWeapon: nil
		buffUntil: nil
		lockoutUntil: aTime
]

{ #category : 'testing' }
CGTGUnwaveringState >> canActivateAt: aTime [
	^ lockoutUntil isNil or: [ aTime >= lockoutUntil ]
]

{ #category : 'initialization' }
CGTGUnwaveringState >> initializeWeapon: aWeapon buffUntil: buffExpiry lockoutUntil: lockoutExpiry [
	weapon := aWeapon.
	buffUntil := buffExpiry.
	lockoutUntil := lockoutExpiry.
	^ self
]

{ #category : 'testing' }
CGTGUnwaveringState >> isActiveFor: aWeapon at: aTime [
	^ weapon == aWeapon and: [ buffUntil notNil and: [ aTime < buffUntil ] ]
]
