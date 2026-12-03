Class {
	#name : 'CGDamageAppliedEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'damage',
		'defeated'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGDamageAppliedEvent class >> confirmedDamage: aMagnitude to: aTarget from: aSource defeated: isDefeated at: aTime cause: aCause [
	aTarget ifNil: [ self error: 'Expected the target of the confirmed damage' ].
	^ (self
		confirmed: #damageApplied
		source: aSource
		target: aTarget
		at: aTime
		cause: aCause) initializeDamage: aMagnitude defeated: isDefeated
]

{ #category : 'accessing' }
CGDamageAppliedEvent >> confirmationTarget [
	^ self target
]

{ #category : 'accessing' }
CGDamageAppliedEvent >> defeatedEnemy [
	^ defeated ifTrue: [ self target ]
]

{ #category : 'accessing' }
CGDamageAppliedEvent >> factAt: aName [
	aName == #damage ifTrue: [ ^ damage ].
	aName == #defeatedTarget ifTrue: [ ^ defeated ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGDamageAppliedEvent >> initializeDamage: aMagnitude defeated: isDefeated [
	CGAttributeValue validateMagnitude: aMagnitude.
	(aMagnitude >= 0 and: [ #(true false) includes: isDefeated ])
		ifFalse: [ self error: 'Expected confirmed damage and a defeat flag' ].
	damage := aMagnitude.
	defeated := isDefeated.
	^ self
]
