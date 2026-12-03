Class {
	#name : 'CGTGGanglandMarks',
	#superclass : 'Object',
	#instVars : [
		'targetsByAgent',
		'lastTime',
		'mutationLock'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'accessing' }
CGTGGanglandMarks >> agentsMarking: anEnemy [
	^ mutationLock critical: [ self agentsMarkingTarget: anEnemy ]
]

{ #category : 'private' }
CGTGGanglandMarks >> agentsMarkingTarget: anEnemy [
	| agents |
	agents := OrderedCollection new.
	targetsByAgent
		keysAndValuesDo: [ :agent :target | target == anEnemy ifTrue: [ agents add: agent ] ].
	^ agents asArray
]

{ #category : 'confirmed gameplay' }
CGTGGanglandMarks >> confirmHitFrom: aWeapon agent: anAgent target: anEnemy inCover: inCover at: aTime in: anEncounter [
	^ mutationLock
		critical: [ | event effects marking |
			self validateConfirmedTime: aTime.
			event := CGTGGanglandShotEvent
					confirmedFrom: aWeapon
					agent: anAgent
					target: anEnemy
					inCover: inCover
					markedBy: (self agentsMarkingTarget: anEnemy)
					at: aTime.
			effects := anEncounter receiveConfirmedEvent: event.
			marking := effects
					detect: [ :effect | effect kind == #moveGanglandMark ]
					ifNone: [ nil ].
			marking ifNotNil: [ targetsByAgent at: marking value put: marking target ].
			lastTime := aTime.
			CGGameplayOutcome event: event effects: effects ]
]

{ #category : 'initialization' }
CGTGGanglandMarks >> initialize [
	super initialize.
	targetsByAgent := IdentityDictionary new.
	mutationLock := Semaphore forMutualExclusion
]

{ #category : 'accessing' }
CGTGGanglandMarks >> markedTargetOf: anAgent [
	^ mutationLock critical: [ targetsByAgent at: anAgent ifAbsent: [ nil ] ]
]

{ #category : 'confirmed gameplay' }
CGTGGanglandMarks >> receiveConfirmedDefeat: anEvent [
	| target |
	target := anEvent defeatedEnemy
			ifNil: [ self error: 'Expected a confirmed enemy defeat' ].
	mutationLock
		critical: [ self validateConfirmedTime: anEvent time.
			(self agentsMarkingTarget: target)
				do: [ :agent | targetsByAgent removeKey: agent ].
			lastTime := anEvent time ]
]

{ #category : 'private' }
CGTGGanglandMarks >> validateConfirmedTime: aTime [
	CGGameplayEvent validateTime: aTime.
	(lastTime notNil and: [ aTime < lastTime ])
		ifTrue: [ self error: 'Shared marks need confirmed encounter order' ]
]
