Class {
	#name : 'CGWeaponFocusEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'targetingWearer'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGWeaponFocusEvent class >> confirmedFor: aWeapon enemy: anEnemy targetingWearer: aBoolean at: aTime [
	(aWeapon notNil and: [ aWeapon item isWeapon and: [ anEnemy notNil ] ])
		ifFalse: [ self error: 'Expected an observed enemy and carried weapon' ].
	^ (self
		confirmed: #weaponEnemyFocusObserved
		source: aWeapon
		target: anEnemy
		at: aTime) initializeTargetingWearer: aBoolean
]

{ #category : 'accessing' }
CGWeaponFocusEvent >> factAt: aName [
	aName == #targetingWearer ifTrue: [ ^ targetingWearer ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGWeaponFocusEvent >> initializeTargetingWearer: aBoolean [
	(targetingWearer isNil and: [ #(true false) includes: aBoolean ])
		ifFalse: [ self error: 'Expected observed enemy focus' ].
	targetingWearer := aBoolean.
	^ self
]
