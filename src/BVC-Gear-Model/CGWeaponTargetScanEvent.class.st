Class {
	#name : 'CGWeaponTargetScanEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'nearbyEnemies',
		'targetSample'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGWeaponTargetScanEvent class >> confirmedFor: aWeapon enemies: someDistances sample: aSample at: aTime [
	(aWeapon notNil and: [ aWeapon item isWeapon ])
		ifFalse: [ self error: 'Expected a carried weapon' ].
	^ (self
		confirmed: #weaponTargetScan
		source: aWeapon
		target: nil
		at: aTime) initializeEnemies: someDistances sample: aSample
]

{ #category : 'validating' }
CGWeaponTargetScanEvent class >> validateTargetSample: aSample [
	aSample
		ifNotNil: [ CGAttributeValue validateMagnitude: aSample.
			(aSample >= 0 and: [ aSample < 1 ])
				ifFalse: [ self error: 'Expected a target sample from zero up to one' ] ]
]

{ #category : 'accessing' }
CGWeaponTargetScanEvent >> factAt: aName [
	aName == #nearbyEnemies
		ifTrue: [ ^ nearbyEnemies collect: [ :entry | entry key -> entry value ] ].
	aName == #targetSample ifTrue: [ ^ targetSample ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGWeaponTargetScanEvent >> initializeEnemies: someDistances sample: aSample [
	nearbyEnemies
		ifNotNil: [ self error: 'The confirmed target scan is already initialized' ].
	self class validateTargetSample: aSample.
	nearbyEnemies := CGNearbyEnemies validatedDistances: someDistances.
	targetSample := aSample.
	^ self
]
