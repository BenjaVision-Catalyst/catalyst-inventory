Class {
	#name : 'CGTGTimedTalentState',
	#superclass : 'CFObject',
	#instVars : [
		'period',
		'combatMode',
		'activeUntil',
		'readyAt'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'instance creation' }
CGTGTimedTalentState class >> period: aPeriod mode: aMode activeUntil: anEnd readyAt: aDeadline [
	^ self new
		initializePeriod: aPeriod
		mode: aMode
		activeUntil: anEnd
		readyAt: aDeadline
]

{ #category : 'accessing' }
CGTGTimedTalentState >> activeUntil [
	^ activeUntil
]

{ #category : 'initialization' }
CGTGTimedTalentState >> initializePeriod: aPeriod mode: aMode activeUntil: anEnd readyAt: aDeadline [
	period := aPeriod.
	combatMode := aMode.
	activeUntil := anEnd.
	readyAt := aDeadline
]

{ #category : 'testing' }
CGTGTimedTalentState >> isActiveAt: aTime inMode: aMode [
	^ aTime notNil and: [ combatMode == aMode and: [ aTime < activeUntil ] ]
]

{ #category : 'accessing' }
CGTGTimedTalentState >> period [
	^ period
]

{ #category : 'accessing' }
CGTGTimedTalentState >> readyAt [
	^ readyAt
]
