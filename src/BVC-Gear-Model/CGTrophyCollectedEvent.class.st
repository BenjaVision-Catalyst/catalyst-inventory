Class {
	#name : 'CGTrophyCollectedEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'combatMode'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGTrophyCollectedEvent class >> confirmedBy: aCollector trophy: aTrophy combatMode: mode at: time [
	(aCollector notNil
		and: [ aTrophy class == CGTrophyDropEffect and: [ aTrophy event notNil ] ])
		ifFalse: [ self error: 'Expected a collector and an issued trophy' ].
	(aTrophy collector notNil and: [ aTrophy collector ~~ aCollector ])
		ifTrue: [ self error: 'The trophy belongs to another actor' ].
	self validateCombatMode: mode.
	^ (self
		confirmed: #trophyCollected
		source: aCollector
		target: aTrophy target
		at: time
		cause: aTrophy) initializeCombatMode: mode
]

{ #category : 'confirmation' }
CGTrophyCollectedEvent >> confirmationTarget [
	^ self target
]

{ #category : 'accessing' }
CGTrophyCollectedEvent >> factAt: aName [
	aName == #combatMode ifTrue: [ ^ combatMode ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGTrophyCollectedEvent >> initializeCombatMode: aMode [
	combatMode := aMode.
	^ self
]
