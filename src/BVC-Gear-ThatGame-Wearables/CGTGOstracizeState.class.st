Class {
	#name : 'CGTGOstracizeState',
	#superclass : 'CFObject',
	#instVars : [
		'period',
		'roster',
		'markedEnemy',
		'expiresAt',
		'combatMode'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'instance creation' }
CGTGOstracizeState class >> period: aPeriod mode: aMode enemies: someEnemies mark: anEnemy until: aDeadline [
	^ self new
		initializePeriod: aPeriod
		mode: aMode
		enemies: someEnemies
		mark: anEnemy
		until: aDeadline
]

{ #category : 'gameplay' }
CGTGOstracizeState >> activeMarkAt: aTime inMode: aMode [
	^ (markedEnemy notNil and: [ combatMode == aMode and: [ aTime < expiresAt ] ])
		ifTrue: [ markedEnemy ]
]

{ #category : 'accessing' }
CGTGOstracizeState >> combatMode [
	^ combatMode
]

{ #category : 'accessing' }
CGTGOstracizeState >> enemies [
	^ roster
]

{ #category : 'accessing' }
CGTGOstracizeState >> expiresAt [
	^ expiresAt
]

{ #category : 'initialization' }
CGTGOstracizeState >> initializePeriod: aPeriod mode: aMode enemies: someEnemies mark: anEnemy until: aDeadline [
	period := aPeriod.
	combatMode := aMode.
	roster := someEnemies.
	markedEnemy := anEnemy.
	expiresAt := aDeadline
]

{ #category : 'accessing' }
CGTGOstracizeState >> markedEnemy [
	^ markedEnemy
]

{ #category : 'accessing' }
CGTGOstracizeState >> period [
	^ period
]
