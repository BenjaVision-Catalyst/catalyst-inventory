Class {
	#name : 'CGPartyWeaponLoadout',
	#superclass : 'CFObject',
	#instVars : [
		'actor',
		'weapon',
		'magazineCapacity'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGPartyWeaponLoadout class >> actor: anActor weapon: aWeapon magazineCapacity: aCount [
	^ self new
		initializeActor: anActor
		weapon: aWeapon
		magazineCapacity: aCount
]

{ #category : 'accessing' }
CGPartyWeaponLoadout >> actor [
	^ actor
]

{ #category : 'initialization' }
CGPartyWeaponLoadout >> initializeActor: anActor weapon: aWeapon magazineCapacity: aCount [
	(anActor notNil and: [ aWeapon notNil and: [ aWeapon item isWeapon ] ])
		ifFalse: [ self error: 'Expected a confirmed party member and their active weapon' ].
	(aCount isInteger and: [ aCount > 0 ])
		ifFalse: [ self error: 'Expected a positive confirmed magazine capacity' ].
	actor := anActor.
	weapon := aWeapon.
	magazineCapacity := aCount.
	^ self
]

{ #category : 'accessing' }
CGPartyWeaponLoadout >> magazineCapacity [
	^ magazineCapacity
]

{ #category : 'accessing' }
CGPartyWeaponLoadout >> weapon [
	^ weapon
]
