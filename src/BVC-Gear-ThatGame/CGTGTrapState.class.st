Class {
	#name : 'CGTGTrapState',
	#superclass : 'Object',
	#instVars : [
		'markedEnemies',
		'readyAt'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'instance creation' }
CGTGTrapState class >> empty [
	^ self new initializeMarks: #() readyAt: nil
]

{ #category : 'accessing' }
CGTGTrapState >> asRuleState [
	^ (markedEnemies isEmpty and: [ readyAt isNil ]) ifFalse: [ self ]
]

{ #category : 'accessing' }
CGTGTrapState >> hasMarkOn: anEnemy [
	^ markedEnemies identityIncludes: anEnemy
]

{ #category : 'initialization' }
CGTGTrapState >> initializeMarks: someEnemies readyAt: aTime [
	markedEnemies ifNotNil: [ self error: 'The Trap state is already initialized' ].
	markedEnemies := someEnemies.
	readyAt := aTime.
	^ self
]

{ #category : 'accessing' }
CGTGTrapState >> isCoolingAt: aTime [
	^ readyAt notNil and: [ aTime < readyAt ]
]

{ #category : 'accessing' }
CGTGTrapState >> markedEnemies [
	^ markedEnemies copy
]

{ #category : 'transitions' }
CGTGTrapState >> marking: anEnemy [
	^ self class new
		initializeMarks: (markedEnemies copyWith: anEnemy)
		readyAt: readyAt
]

{ #category : 'accessing' }
CGTGTrapState >> readyAt [
	^ readyAt
]

{ #category : 'transitions' }
CGTGTrapState >> readyAt: aTime [
	^ self class new initializeMarks: markedEnemies readyAt: aTime
]

{ #category : 'transitions' }
CGTGTrapState >> removing: anEnemy [
	^ self class new
		initializeMarks: (markedEnemies reject: [ :target | target == anEnemy ])
		readyAt: readyAt
]
