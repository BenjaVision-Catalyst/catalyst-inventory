Class {
	#name : 'CGIncomingExplosionEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'damage'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGIncomingExplosionEvent class >> confirmedDamage: aDamage from: aSource to: aWearer at: aTime [
	CGAttributeValue validateMagnitude: aDamage.
	(aDamage > 0 and: [ aSource notNil and: [ aWearer notNil ] ])
		ifFalse: [ self error: 'Expected positive explosive damage, a source and its recipient' ].
	^ (self
		confirmed: #incomingExplosion
		source: aSource
		target: aWearer
		at: aTime) initializeDamage: aDamage
]

{ #category : 'accessing' }
CGIncomingExplosionEvent >> factAt: aName [
	aName == #damage ifTrue: [ ^ damage ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGIncomingExplosionEvent >> initializeDamage: aDamage [
	damage := aDamage.
	^ self
]
