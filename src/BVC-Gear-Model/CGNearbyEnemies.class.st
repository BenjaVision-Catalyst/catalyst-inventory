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

{ #category : 'validating' }
CGNearbyEnemies class >> validatedDistances: someDistances [
	| seen |
	someDistances isSequenceable
		ifFalse: [ self error: 'Expected an ordered list of actor distances' ].
	seen := IdentitySet new.
	^ someDistances asArray
		collect: [ :entry | 
			| actor distance |
			actor := entry key.
			distance := entry value.
			(actor isNil or: [ seen includes: actor ])
				ifTrue: [ self error: 'Expected one distance per actor' ].
			CGAttributeValue validateMagnitude: distance.
			distance < 0 ifTrue: [ self error: 'Expected a nonnegative actor distance' ].
			seen add: actor.
			actor -> distance ]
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
			| target |
			target := group key.
			(target isNil or: [ byTarget includesKey: target ])
				ifTrue: [ self error: 'Expected one group per target' ].
			byTarget at: target put: (self class validatedDistances: group value) ].
	^ self
]
