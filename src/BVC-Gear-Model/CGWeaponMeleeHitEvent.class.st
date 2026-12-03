Class {
	#name : 'CGWeaponMeleeHitEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'elite'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGWeaponMeleeHitEvent class >> confirmedFrom: aWeapon target: anEnemy elite: isElite at: aTime [
	(aWeapon notNil and: [ aWeapon item isWeapon and: [ anEnemy notNil ] ])
		ifFalse: [ self error: 'Expected a weapon and the enemy struck in melee' ].
	^ (self
		confirmed: #weaponMeleeHit
		source: aWeapon
		target: anEnemy
		at: aTime) initializeElite: isElite
]

{ #category : 'accessing' }
CGWeaponMeleeHitEvent >> factAt: aName [
	aName == #elite ifTrue: [ ^ elite ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGWeaponMeleeHitEvent >> initializeElite: aBoolean [
	(elite isNil and: [ #(true false) includes: aBoolean ])
		ifFalse: [ self error: 'Expected a confirmed enemy classification' ].
	elite := aBoolean.
	^ self
]
