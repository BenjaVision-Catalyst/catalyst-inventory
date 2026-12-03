Class {
	#name : 'CGTGDisruptorRoundsState',
	#superclass : 'Object',
	#instVars : [
		'charge',
		'marks'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'instance creation' }
CGTGDisruptorRoundsState class >> empty [
	^ self new initializeCharge: 0 marks: #()
]

{ #category : 'transitions' }
CGTGDisruptorRoundsState >> afterRemoving: anEnemy discharging: shouldDischarge [
	| remaining count |
	remaining := anEnemy
			ifNil: [ marks ]
			ifNotNil: [ marks reject: [ :entry | entry key == anEnemy ] ].
	count := shouldDischarge ifTrue: [ 0 ] ifFalse: [ charge ].
	^ self class new initializeCharge: count marks: remaining
]

{ #category : 'accessing' }
CGTGDisruptorRoundsState >> charge [
	^ charge
]

{ #category : 'initialization' }
CGTGDisruptorRoundsState >> initializeCharge: aCount marks: markEntries [
	marks ifNotNil: [ self error: 'Disruptor state is already initialized' ].
	charge := aCount.
	marks := markEntries.
	^ self
]

{ #category : 'accessing' }
CGTGDisruptorRoundsState >> isEmpty [
	^ charge = 0 and: [ marks isEmpty ]
]

{ #category : 'accessing' }
CGTGDisruptorRoundsState >> markOn: anEnemy [
	marks
		detect: [ :entry | entry key == anEnemy ]
		ifFound: [ :entry | ^ entry value ].
	^ nil
]

{ #category : 'accessing' }
CGTGDisruptorRoundsState >> markedEnemies [
	^ marks collect: #key
]

{ #category : 'transitions' }
CGTGDisruptorRoundsState >> marking: anEvent [
	| enemy refreshed |
	enemy := anEvent target.
	refreshed := (marks reject: [ :entry | entry key == enemy ])
			copyWith: enemy -> anEvent.
	^ self class new initializeCharge: (charge + 1 min: 50) marks: refreshed
]
