Class {
	#name : 'CGWeaponMovementEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'mode',
		'startsAt'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGWeaponMovementEvent class >> confirmedFrom: aWeapon mode: aMode since: startTime at: endTime [
	(aWeapon notNil and: [ aWeapon item isWeapon ])
		ifFalse: [ self error: 'Expected a carried weapon' ].
	^ (self
		confirmed: #weaponMovement
		source: aWeapon
		target: nil
		at: endTime) initializeMode: aMode since: startTime
]

{ #category : 'accessing' }
CGWeaponMovementEvent >> duration [
	^ self time - startsAt
]

{ #category : 'initialization' }
CGWeaponMovementEvent >> initializeMode: aMode since: aTime [
	CGGameplayEvent validateTime: aTime.
	(startsAt isNil
		and: [ aTime <= self time and: [ #(stationary moving sprinting) includes: aMode ] ])
		ifFalse: [ self error: 'Expected an ordered interval and a valid movement mode' ].
	startsAt := aTime.
	mode := aMode.
	^ self
]

{ #category : 'accessing' }
CGWeaponMovementEvent >> mode [
	^ mode
]

{ #category : 'accessing' }
CGWeaponMovementEvent >> startsAt [
	^ startsAt
]
