"
A confirmed weapon shot with its hit and cover facts.
"
Class {
	#name : 'CGWeaponShotEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'hit',
		'inCover'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGWeaponShotEvent class >> confirmedFrom: aWeapon target: aTarget hit: didHit inCover: wasInCover at: aTime [
	^ (self
		confirmed: #weaponShot
		source: aWeapon
		target: aTarget
		at: aTime) initializeHit: didHit inCover: wasInCover
]

{ #category : 'accessing' }
CGWeaponShotEvent >> hit [
	^ hit
]

{ #category : 'accessing' }
CGWeaponShotEvent >> inCover [
	^ inCover
]

{ #category : 'initialization' }
CGWeaponShotEvent >> initializeHit: didHit inCover: wasInCover [
	((#(true false) includes: didHit) and: [ #(true false) includes: wasInCover ])
		ifFalse: [ self error: 'A confirmed shot needs hit and cover facts' ].
	hit := didHit.
	inCover := wasInCover.
	^ self
]

{ #category : 'weapon events' }
CGWeaponShotEvent >> missedFromCover [
	^ hit == false and: [ inCover == true ]
]
