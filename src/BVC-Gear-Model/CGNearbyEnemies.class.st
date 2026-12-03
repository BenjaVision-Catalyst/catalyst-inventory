Class {
	#name : 'CGNearbyEnemies',
	#superclass : 'Object',
	#instVars : [
		'byTarget'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGNearbyEnemies class >> groups: targetGroups [
	^ self new initializeGroups: targetGroups
]

{ #category : 'accessing' }
CGNearbyEnemies >> distancesFrom: aTarget [
	byTarget
		at: aTarget
		ifPresent: [ :distances | ^ distances collect: [ :entry | entry key -> entry value ] ].
	^ nil
]

{ #category : 'initialization' }
CGNearbyEnemies >> initializeGroups: targetGroups [
	byTarget ifNotNil: [ self error: 'Nearby enemies have already been recorded' ].
	targetGroups isSequenceable
		ifFalse: [ self error: 'Expected ordered target groups' ].
	byTarget := IdentityDictionary new.
	targetGroups
		do: [ :group | 
			| target seen distances |
			target := group key.
			(target isNil or: [ byTarget includesKey: target ])
				ifTrue: [ self error: 'Expected one group per target' ].
			group value isSequenceable
				ifFalse: [ self error: 'Expected an ordered list of enemy distances' ].
			seen := IdentitySet new.
			distances := group value asArray
					collect: [ :entry | 
						| enemy distance |
						enemy := entry key.
						distance := entry value.
						(enemy isNil or: [ seen includes: enemy ])
							ifTrue: [ self error: 'Expected one distance per enemy' ].
						CGAttributeValue validateMagnitude: distance.
						distance < 0
							ifTrue: [ self error: 'Expected a nonnegative enemy distance' ].
						seen add: enemy.
						enemy -> distance ].
			byTarget at: target put: distances ].
	^ self
]
