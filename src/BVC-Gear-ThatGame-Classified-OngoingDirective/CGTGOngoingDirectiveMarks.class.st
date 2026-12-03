Class {
	#name : 'CGTGOngoingDirectiveMarks',
	#superclass : 'CFObject',
	#instVars : [
		'combatMode',
		'marks'
	],
	#category : 'BVC-Gear-ThatGame-Classified-OngoingDirective',
	#package : 'BVC-Gear-ThatGame-Classified-OngoingDirective'
}

{ #category : 'instance creation' }
CGTGOngoingDirectiveMarks class >> mode: aMode [
	^ self new initializeMode: aMode
]

{ #category : 'accessing' }
CGTGOngoingDirectiveMarks >> combatMode [
	^ combatMode
]

{ #category : 'marking' }
CGTGOngoingDirectiveMarks >> expireAt: aTime [
	marks := marks select: [ :expiry | aTime < expiry ]
]

{ #category : 'testing' }
CGTGOngoingDirectiveMarks >> hasMarked: anEnemy [
	^ marks includesKey: anEnemy
]

{ #category : 'initialization' }
CGTGOngoingDirectiveMarks >> initializeMode: aMode [
	combatMode := aMode.
	marks := IdentityDictionary new.
	^ self
]

{ #category : 'testing' }
CGTGOngoingDirectiveMarks >> isEmpty [
	^ marks isEmpty
]

{ #category : 'marking' }
CGTGOngoingDirectiveMarks >> mark: anEnemy until: expiry [
	marks at: anEnemy ifAbsentPut: [ expiry ]
]

{ #category : 'copying' }
CGTGOngoingDirectiveMarks >> postCopy [
	super postCopy.
	marks := marks copy
]

{ #category : 'marking' }
CGTGOngoingDirectiveMarks >> remove: anEnemy [
	marks removeKey: anEnemy ifAbsent: [  ]
]
