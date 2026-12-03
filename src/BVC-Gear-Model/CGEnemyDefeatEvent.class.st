Class {
	#name : 'CGEnemyDefeatEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'nearbyEnemies',
		'defeatFacts'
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

{ #category : 'instance creation' }
CGEnemyDefeatEvent class >> confirmed: anEnemy at: aTime nearby: observations facts: someFacts cause: anEffect [
	^ (self
		confirmed: anEnemy
		at: aTime
		nearby: observations
		cause: anEffect) initializeDefeatFacts: someFacts
]

{ #category : 'accessing' }
CGEnemyDefeatEvent >> confirmationTarget [
	^ self target
]

{ #category : 'accessing' }
CGEnemyDefeatEvent >> defeatedEnemy [
	^ self target
]

{ #category : 'accessing' }
CGEnemyDefeatEvent >> factAt: aName [
	| value |
	value := defeatFacts ifNotNil: [ defeatFacts at: aName ifAbsent: [ nil ] ].
	^ aName == #contributors ifTrue: [ value ifNotNil: #copy ] ifFalse: [ value ]
]

{ #category : 'initialization' }
CGEnemyDefeatEvent >> initializeDefeatFacts: someFacts [
	defeatFacts
		ifNotNil: [ self error: 'The confirmed defeat already has its facts' ].
	defeatFacts := Dictionary new.
	someFacts
		do: [ :entry | 
			| name value |
			name := entry key.
			value := entry value.
			(defeatFacts includesKey: name)
				ifTrue: [ self error: 'Duplicate confirmed defeat fact' ].
			self validateDefeatFact: name value: value.
			defeatFacts
				at: name
				put: (name == #contributors ifTrue: [ value asArray copy ] ifFalse: [ value ]) ].
	^ self
]

{ #category : 'initialization' }
CGEnemyDefeatEvent >> initializeNearbyEnemies: observations [
	(observations isNil or: [ observations respondsTo: #distancesFrom: ])
		ifFalse: [ self error: 'Expected confirmed enemy distances' ].
	nearbyEnemies := observations.
	^ self
]

{ #category : 'accessing' }
CGEnemyDefeatEvent >> isWearerHeadshotDefeatIn: aBuild [
	^ (self factAt: #wearerDefeat) == true and: [ self wasHeadshot ]
]

{ #category : 'accessing' }
CGEnemyDefeatEvent >> nearbyEnemiesOf: anActor [
	^ nearbyEnemies ifNotNil: [ nearbyEnemies distancesFrom: anActor ]
]

{ #category : 'initialization' }
CGEnemyDefeatEvent >> validateDefeatFact: aName value: aValue [
	(aName == #combatMode and: [ #(pve pvp) includes: aValue ]) ifTrue: [ ^ self ].
	((#(headshot inCover wearerDefeat) includes: aName)
		and: [ #(true false) includes: aValue ]) ifTrue: [ ^ self ].
	(aName == #wearerArmor and: [ aValue class == CGArmorSnapshot ])
		ifTrue: [ ^ self ].
	aName == #contributors
		ifTrue: [ ((aValue respondsTo: #asArray) and: [ aValue asArray noneSatisfy: #isNil ])
				ifFalse: [ self error: 'Expected the confirmed contributing actors or gadgets' ].
			^ self ].
	self error: 'Invalid confirmed defeat fact'
]
