Class {
	#name : 'CGGadgetDeployedEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'nearbyEnemies'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGGadgetDeployedEvent class >> confirmedFor: aGadget at: aTime nearby: observations [
	(aGadget notNil and: [ aGadget item isGadget ])
		ifFalse: [ self error: 'Expected the deployed gadget' ].
	^ (self
		confirmed: #gadgetDeployed
		source: aGadget
		target: nil
		at: aTime) initializeNearbyEnemies: observations
]

{ #category : 'initialization' }
CGGadgetDeployedEvent >> initializeNearbyEnemies: observations [
	(observations isNil or: [ observations respondsTo: #distancesFrom: ])
		ifFalse: [ self error: 'Expected confirmed enemy distances' ].
	nearbyEnemies := observations.
	^ self
]

{ #category : 'accessing' }
CGGadgetDeployedEvent >> nearbyEnemiesOf: anActor [
	^ nearbyEnemies ifNotNil: [ nearbyEnemies distancesFrom: anActor ]
]
