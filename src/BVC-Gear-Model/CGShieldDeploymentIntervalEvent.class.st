Class {
	#name : 'CGShieldDeploymentIntervalEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'startsAt'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGShieldDeploymentIntervalEvent class >> confirmedFor: aShield withWeapon: aWeapon since: startTime at: endTime [
	(aShield notNil and: [ aShield item isGadget and: [ aShield type isShield ] ])
		ifFalse: [ self error: 'Expected a carried Shield' ].
	(aWeapon notNil and: [ aWeapon item isWeapon ])
		ifFalse: [ self error: 'Expected a carried weapon' ].
	^ (self
		confirmed: #shieldDeploymentInterval
		source: aShield
		target: aWeapon
		at: endTime) initializeSince: startTime
]

{ #category : 'accessing' }
CGShieldDeploymentIntervalEvent >> duration [
	^ self time - startsAt
]

{ #category : 'initialization' }
CGShieldDeploymentIntervalEvent >> initializeSince: aTime [
	CGGameplayEvent validateTime: aTime.
	(startsAt isNil and: [ aTime <= self time ])
		ifFalse: [ self error: 'Expected an ordered deployment interval' ].
	startsAt := aTime.
	^ self
]

{ #category : 'accessing' }
CGShieldDeploymentIntervalEvent >> startsAt [
	^ startsAt
]
