Class {
	#name : 'CGHostileRoster',
	#superclass : 'Object',
	#instVars : [
		'rolesByEnemy'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGHostileRoster class >> enemiesAndRoles: someEntries [
	^ self new initializeEnemiesAndRoles: someEntries
]

{ #category : 'initialization' }
CGHostileRoster >> initializeEnemiesAndRoles: someEntries [
	rolesByEnemy
		ifNotNil: [ self error: 'The hostile roster is already initialized' ].
	rolesByEnemy := IdentityDictionary new.
	someEntries
		do: [ :entry | 
			| hostile role |
			hostile := entry key.
			role := entry value.
			(hostile notNil
				and: [ role isSymbol and: [ (rolesByEnemy includesKey: hostile) not ] ])
				ifFalse: [ self error: 'Expected each observed hostile and its confirmed role once' ].
			rolesByEnemy at: hostile put: role ].
	^ self
]

{ #category : 'accessing' }
CGHostileRoster >> roleOf: aHostile [
	^ rolesByEnemy at: aHostile ifAbsent: [ nil ]
]

{ #category : 'accessing' }
CGHostileRoster >> roles [
	^ rolesByEnemy values asArray
]
