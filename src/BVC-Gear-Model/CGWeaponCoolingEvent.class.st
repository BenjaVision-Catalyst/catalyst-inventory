"
A confirmed amount of weapon cooling while idle.
"
Class {
	#name : 'CGWeaponCoolingEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'heatLost'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGWeaponCoolingEvent class >> confirmedFor: weapon heatLost: anAmount at: aTime [
	CGAttributeValue validateMagnitude: anAmount.
	(anAmount >= 0 and: [ weapon notNil ])
		ifFalse: [ self error: 'Expected a source weapon and nonnegative cooling' ].
	^ (self
		confirmed: #weaponCooled
		source: weapon
		target: nil
		at: aTime) initializeHeatLost: anAmount
]

{ #category : 'facts' }
CGWeaponCoolingEvent >> factAt: aName [
	^ aName == #heatLost ifTrue: [ heatLost ]
]

{ #category : 'initialization' }
CGWeaponCoolingEvent >> initializeHeatLost: anAmount [
	heatLost := anAmount.
	^ self
]
