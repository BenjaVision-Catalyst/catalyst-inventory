Class {
	#name : 'CGTGAgonizingBiteState',
	#superclass : 'Object',
	#instVars : [
		'markedEnemy',
		'criticalUntil'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'instance creation' }
CGTGAgonizingBiteState class >> empty [
	^ self new initializeMark: nil criticalUntil: nil
]

{ #category : 'transitions' }
CGTGAgonizingBiteState >> endingWindow [
	^ self class new initializeMark: markedEnemy criticalUntil: nil
]

{ #category : 'accessing' }
CGTGAgonizingBiteState >> hasCriticalWindowAt: aTime [
	^ criticalUntil notNil and: [ aTime < criticalUntil ]
]

{ #category : 'initialization' }
CGTGAgonizingBiteState >> initializeMark: anEnemy criticalUntil: aTime [
	markedEnemy := anEnemy.
	criticalUntil := aTime.
	^ self
]

{ #category : 'accessing' }
CGTGAgonizingBiteState >> markedEnemy [
	^ markedEnemy
]

{ #category : 'transitions' }
CGTGAgonizingBiteState >> marking: anEnemy [
	^ self class new initializeMark: anEnemy criticalUntil: criticalUntil
]

{ #category : 'transitions' }
CGTGAgonizingBiteState >> openingWindowAt: aTime [
	^ self class new initializeMark: nil criticalUntil: aTime + 5
]

{ #category : 'accessing' }
CGTGAgonizingBiteState >> windowExpiredAt: aTime [
	^ criticalUntil notNil and: [ aTime >= criticalUntil ]
]
