"
Requests that the host load a selected special ammunition type into an auxiliary weapon.
"
Class {
	#name : 'CGSpecialAmmoGrant',
	#superclass : 'CGGameplayEffect',
	#instVars : [
		'rounds'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGSpecialAmmoGrant class >> to: aWeapon ammo: anAmmoType rounds: aCount [
	(anAmmoType notNil and: [ aCount isInteger and: [ aCount > 0 ] ])
		ifFalse: [ self error: 'Expected special ammunition and a positive round count' ].
	^ (self
		kind: #grantSpecialAmmo
		target: aWeapon
		value: anAmmoType
		confirms: #specialAmmoGranted) initializeRounds: aCount
]

{ #category : 'initialization' }
CGSpecialAmmoGrant >> initializeRounds: aCount [
	rounds := aCount.
	^ self
]

{ #category : 'accessing' }
CGSpecialAmmoGrant >> rounds [
	^ rounds
]
