Class {
	#name : 'CGWeaponCrosshairEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'startedAt'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGWeaponCrosshairEvent class >> confirmedFor: aWeapon target: anEnemy since: startTime at: endTime [
	(aWeapon notNil and: [ aWeapon item isWeapon and: [ anEnemy notNil ] ])
		ifFalse: [ self error: 'Expected a carried weapon and scoped enemy' ].
	^ (self
		confirmed: #weaponCrosshairDwell
		source: aWeapon
		target: anEnemy
		at: endTime) initializeStartedAt: startTime
]

{ #category : 'accessing' }
CGWeaponCrosshairEvent >> duration [
	^ self time - startedAt
]

{ #category : 'initialization' }
CGWeaponCrosshairEvent >> initializeStartedAt: aTime [
	CGGameplayEvent validateTime: aTime.
	(startedAt isNil and: [ aTime <= self time ])
		ifFalse: [ self error: 'Expected an ordered scoped crosshair interval' ].
	startedAt := aTime.
	^ self
]

{ #category : 'accessing' }
CGWeaponCrosshairEvent >> startedAt [
	^ startedAt
]
