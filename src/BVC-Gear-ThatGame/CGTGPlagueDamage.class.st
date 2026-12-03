Class {
	#name : 'CGTGPlagueDamage',
	#superclass : 'Object',
	#instVars : [
		'hits',
		'startsAt'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'instance creation' }
CGTGPlagueDamage class >> hits: someHits startingAt: aTime [
	^ self new initializeHits: someHits startingAt: aTime
]

{ #category : 'querying' }
CGTGPlagueDamage >> damageFrom: fromTime to: toTime [
	| start |
	CGGameplayEvent validateTime: fromTime.
	CGGameplayEvent validateTime: toTime.
	fromTime > toTime
		ifTrue: [ self error: 'The damage interval ends before it starts' ].
	start := fromTime max: startsAt.
	^ hits
		inject: 0
		into: [ :sum :hit | 
			| seconds |
			seconds := (toTime min: hit time + 10) - (start max: hit time) max: 0.
			sum + ((hit factAt: #weaponDamage) * seconds / 10) ]
]

{ #category : 'querying' }
CGTGPlagueDamage >> damagePerSecondAt: aTime [
	aTime < startsAt ifTrue: [ ^ 0 ].
	^ hits
		inject: 0
		into: [ :sum :hit | 
			(aTime >= hit time and: [ aTime < (hit time + 10) ])
				ifTrue: [ sum + ((hit factAt: #weaponDamage) / 10) ]
				ifFalse: [ sum ] ]
]

{ #category : 'initialization' }
CGTGPlagueDamage >> initializeHits: someHits startingAt: aTime [
	hits ifNotNil: [ self error: 'Plague damage is already initialized' ].
	hits := someHits asArray copy.
	startsAt := aTime.
	^ self
]

{ #category : 'accessing' }
CGTGPlagueDamage >> isEmpty [
	^ hits isEmpty
]

{ #category : 'accessing' }
CGTGPlagueDamage >> stackCount [
	^ hits size
]

{ #category : 'accessing' }
CGTGPlagueDamage >> startsAt [
	^ startsAt
]
