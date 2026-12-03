Class {
	#name : 'CGTGBinaryTriggerState',
	#superclass : 'Object',
	#instVars : [
		'count',
		'triggerHeld',
		'pullTarget'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'instance creation' }
CGTGBinaryTriggerState class >> empty [
	^ self new
		initializeCount: 0
		triggerHeld: false
		pullTarget: nil
]

{ #category : 'testing' }
CGTGBinaryTriggerState >> acceptsEdge: anEdge [
	^ triggerHeld ifTrue: [ anEdge == #release ] ifFalse: [ anEdge == #pull ]
]

{ #category : 'transitions' }
CGTGBinaryTriggerState >> afterEdge: anEdge enemyHit: anEnemy [
	| next holding candidate |
	holding := anEdge == #pull.
	candidate := (holding and: [ self isArmed not ]) ifTrue: [ anEnemy ].
	next := count.
	(self isArmed and: [ anEnemy notNil ])
		ifTrue: [ next := 0 ]
		ifFalse: [ (holding not and: [ anEnemy notNil and: [ anEnemy == pullTarget ] ])
				ifTrue: [ next := count + 1 ] ].
	^ self class new
		initializeCount: next
		triggerHeld: holding
		pullTarget: candidate
]

{ #category : 'initialization' }
CGTGBinaryTriggerState >> initializeCount: aCount triggerHeld: isHeld pullTarget: aTarget [
	count ifNotNil: [ self error: 'Binary Trigger state is already initialized' ].
	count := aCount.
	triggerHeld := isHeld.
	pullTarget := aTarget.
	^ self
]

{ #category : 'transitions' }
CGTGBinaryTriggerState >> interruptPair [
	triggerHeld ifFalse: [ ^ self ].
	^ self class new
		initializeCount: count
		triggerHeld: false
		pullTarget: nil
]

{ #category : 'testing' }
CGTGBinaryTriggerState >> isArmed [
	^ count = 7
]
