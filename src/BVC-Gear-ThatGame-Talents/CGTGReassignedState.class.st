"
Tracks an outstanding ammunition choice or the next eligible time.
"
Class {
	#name : 'CGTGReassignedState',
	#superclass : 'CFObject',
	#instVars : [
		'pendingEvent',
		'sidearm',
		'readyAt'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'instance creation' }
CGTGReassignedState class >> awaitingChoiceFrom: anEvent for: aSidearm [
	^ self new
		initializePendingEvent: anEvent
		sidearm: aSidearm
		readyAt: nil
]

{ #category : 'instance creation' }
CGTGReassignedState class >> readyAt: aTime [
	^ self new
		initializePendingEvent: nil
		sidearm: nil
		readyAt: aTime
]

{ #category : 'initialization' }
CGTGReassignedState >> initializePendingEvent: anEvent sidearm: aSidearm readyAt: aTime [
	pendingEvent := anEvent.
	sidearm := aSidearm.
	readyAt := aTime.
	^ self
]

{ #category : 'accessing' }
CGTGReassignedState >> pendingEvent [
	^ pendingEvent
]

{ #category : 'accessing' }
CGTGReassignedState >> readyAt [
	^ readyAt
]

{ #category : 'accessing' }
CGTGReassignedState >> sidearm [
	^ sidearm
]
