Class {
	#name : 'CGTGCrowdControlState',
	#superclass : 'CFObject',
	#instVars : [
		'combatMode',
		'marks',
		'stacks'
	],
	#category : 'BVC-Gear-ThatGame-Classified-NegotiatorsDilemma',
	#package : 'BVC-Gear-ThatGame-Classified-NegotiatorsDilemma'
}

{ #category : 'instance creation' }
CGTGCrowdControlState class >> mode: aMode [
	^ self new initializeMode: aMode
]

{ #category : 'accessing' }
CGTGCrowdControlState >> combatMode [
	^ combatMode
]

{ #category : 'marking' }
CGTGCrowdControlState >> expireMarksAt: aTime [
	marks := marks select: [ :mark | aTime < mark value ]
]

{ #category : 'testing' }
CGTGCrowdControlState >> hasMarked: anEnemy [
	^ marks anySatisfy: [ :mark | mark key == anEnemy ]
]

{ #category : 'initialization' }
CGTGCrowdControlState >> initializeMode: aMode [
	combatMode := aMode.
	marks := OrderedCollection new.
	stacks := 0.
	^ self
]

{ #category : 'testing' }
CGTGCrowdControlState >> isEmpty [
	^ marks isEmpty and: [ stacks = 0 ]
]

{ #category : 'marking' }
CGTGCrowdControlState >> mark: anEnemy until: aTime upTo: maximumMarks [
	(marks size < maximumMarks and: [ (self hasMarked: anEnemy) not ])
		ifTrue: [ marks add: anEnemy -> aTime ]
]

{ #category : 'accessing' }
CGTGCrowdControlState >> markedTargets [
	^ marks collect: #key
]

{ #category : 'copying' }
CGTGCrowdControlState >> postCopy [
	super postCopy.
	marks := marks copy
]

{ #category : 'marking' }
CGTGCrowdControlState >> recordDefeat: anEnemy maximumStacks: maximumStacks [
	(self hasMarked: anEnemy) ifFalse: [ ^ self ].
	marks := marks reject: [ :mark | mark key == anEnemy ].
	stacks := maximumStacks min: stacks + 1
]

{ #category : 'accessing' }
CGTGCrowdControlState >> stacks [
	^ stacks
]
