Class {
	#name : 'CGCombatEnemy',
	#superclass : 'CFObject',
	#instVars : [
		'actor',
		'role',
		'playerAgent'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGCombatEnemy class >> actor: anActor role: aRole playerAgent: isPlayerAgent [
	(anActor notNil
		and: [ aRole isSymbol and: [ isPlayerAgent == true or: [ isPlayerAgent == false ] ] ])
		ifFalse: [ self error: 'Expected an enemy actor, combat role and player-agent flag' ].
	^ self new
		initializeActor: anActor
		role: aRole
		playerAgent: isPlayerAgent
]

{ #category : 'accessing' }
CGCombatEnemy >> actor [
	^ actor
]

{ #category : 'initialization' }
CGCombatEnemy >> initializeActor: anActor role: aRole playerAgent: isPlayerAgent [
	actor := anActor.
	role := aRole.
	playerAgent := isPlayerAgent
]

{ #category : 'accessing' }
CGCombatEnemy >> isPlayerAgent [
	^ playerAgent
]

{ #category : 'accessing' }
CGCombatEnemy >> role [
	^ role
]
