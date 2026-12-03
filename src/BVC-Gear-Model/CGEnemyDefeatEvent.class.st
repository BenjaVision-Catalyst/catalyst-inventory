Class {
	#name : 'CGEnemyDefeatEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'nearbyEnemies'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGEnemyDefeatEvent class >> confirmed: anEnemy at: aTime nearby: observations [
	^ self
		confirmed: anEnemy
		at: aTime
		nearby: observations
		cause: nil
]

{ #category : 'instance creation' }
CGEnemyDefeatEvent class >> confirmed: anEnemy at: aTime nearby: observations cause: anEffect [
	anEnemy ifNil: [ self error: 'Expected the defeated enemy' ].
	^ (self
		confirmed: #enemyDefeated
		source: nil
		target: anEnemy
		at: aTime
		cause: anEffect) initializeNearbyEnemies: observations
]

{ #category : 'accessing' }
CGEnemyDefeatEvent >> confirmationTarget [
	^ self target
]

{ #category : 'accessing' }
CGEnemyDefeatEvent >> defeatedEnemy [
	^ self target
]

{ #category : 'initialization' }
CGEnemyDefeatEvent >> initializeNearbyEnemies: observations [
	(observations isNil or: [ observations respondsTo: #distancesFrom: ])
		ifFalse: [ self error: 'Expected confirmed enemy distances' ].
	nearbyEnemies := observations.
	^ self
]

{ #category : 'accessing' }
CGEnemyDefeatEvent >> nearbyEnemiesOf: anActor [
	^ nearbyEnemies ifNotNil: [ nearbyEnemies distancesFrom: anActor ]
]
