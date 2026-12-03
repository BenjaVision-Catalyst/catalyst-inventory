"
Confirms a completed move to cover with armor and the closest enemy distance.
"
Class {
	#name : 'CGCoverMoveCompletedEvent',
	#superclass : 'CGCoverChangedEvent',
	#instVars : [
		'armor',
		'nearestEnemyMetres'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGCoverMoveCompletedEvent class >> confirmedWithArmor: anArmorSnapshot nearestEnemyMetres: distance allies: otherPlayers combatMode: aMode at: aTime [
	anArmorSnapshot class == CGArmorSnapshot
		ifFalse: [ self error: 'Expected the wearer’s confirmed armor' ].
	^ (self
		confirmedFor: anArmorSnapshot wearer
		state: #inCover
		allies: otherPlayers
		combatMode: aMode
		at: aTime) initializeArmor: anArmorSnapshot nearestEnemyMetres: distance
]

{ #category : 'facts' }
CGCoverMoveCompletedEvent >> factAt: aName [
	aName == #traversalAction ifTrue: [ ^ #coverToCover ].
	aName == #completedCoverMove ifTrue: [ ^ true ].
	aName == #wearerArmor ifTrue: [ ^ armor ].
	aName == #nearestEnemyMetres ifTrue: [ ^ nearestEnemyMetres ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGCoverMoveCompletedEvent >> initializeArmor: anArmorSnapshot nearestEnemyMetres: distance [
	distance
		ifNotNil: [ CGAttributeValue validateMagnitude: distance.
			distance < 0 ifTrue: [ self error: 'Expected a nonnegative enemy distance' ] ].
	armor := anArmorSnapshot.
	nearestEnemyMetres := distance.
	^ self
]
