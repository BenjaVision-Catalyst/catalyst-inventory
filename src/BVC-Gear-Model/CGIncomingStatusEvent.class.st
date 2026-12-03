"
Confirms an incoming status and its base duration before the host applies it.
"
Class {
	#name : 'CGIncomingStatusEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'status',
		'duration'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGIncomingStatusEvent class >> confirmed: aStatus from: anAttacker to: aWearer duration: seconds at: aTime [
	(aStatus isSymbol and: [ aWearer notNil ])
		ifFalse: [ self error: 'Expected an incoming status and wearer' ].
	CGAttributeValue validateMagnitude: seconds.
	seconds <= 0
		ifTrue: [ self error: 'Expected a positive incoming status duration' ].
	^ (self
		confirmed: #incomingStatus
		source: anAttacker
		target: aWearer
		at: aTime) initializeStatus: aStatus duration: seconds
]

{ #category : 'facts' }
CGIncomingStatusEvent >> factAt: aName [
	aName == #status ifTrue: [ ^ status ].
	aName == #statusDuration ifTrue: [ ^ duration ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGIncomingStatusEvent >> initializeStatus: aStatus duration: seconds [
	status := aStatus.
	duration := seconds.
	^ self
]
