"
Tracks one equipped gadget's cooldown on the server timeline. A cooldown with no start time is unavailable until the build receives confirmed server time.
"
Class {
	#name : 'CGGadgetCooldown',
	#superclass : 'Object',
	#instVars : [
		'duration',
		'startedAt',
		'startEvent',
		'initialToken'
	],
	#category : 'BVC-Gear-Runtime',
	#package : 'BVC-Gear-Runtime'
}

{ #category : 'instance creation' }
CGGadgetCooldown class >> duration: aDuration [
	^ self new initializeDuration: aDuration
]

{ #category : 'private - timing' }
CGGadgetCooldown >> applyReduction: seconds at: aTime token: aToken [
	duration := duration - seconds max: 0.
	initialToken := aToken.
	self startAt: aTime.
	^ self
]

{ #category : 'timing' }
CGGadgetCooldown >> coolingSecondsFrom: intervalStart until: intervalEnd [
	startedAt ifNil: [ ^ 0 ].
	^ intervalEnd - (intervalStart max: startedAt) max: 0
]

{ #category : 'initialization' }
CGGadgetCooldown >> initializeDuration: aDuration [
	duration := aDuration.
	^ self
]

{ #category : 'testing' }
CGGadgetCooldown >> matchesResetToken: aToken [
	^ aToken == self or: [ aToken == self resetToken ]
]

{ #category : 'timing' }
CGGadgetCooldown >> reducedBy: seconds at: aTime [
	^ self copy
		applyReduction: seconds
		at: aTime
		token: self resetToken
]

{ #category : 'timing' }
CGGadgetCooldown >> remainingAt: aTime [
	(aTime isNil or: [ startedAt isNil ]) ifTrue: [ ^ duration ].
	^ duration - (aTime - startedAt) max: 0
]

{ #category : 'timing' }
CGGadgetCooldown >> resetToken [
	^ startEvent ifNil: [ initialToken ifNil: [ self ] ]
]

{ #category : 'timing' }
CGGadgetCooldown >> startAt: aTime [
	startedAt ifNil: [ startedAt := aTime ]
]

{ #category : 'initialization' }
CGGadgetCooldown >> startedBy: anEvent [
	startEvent ifNotNil: [ self error: 'The cooldown start is already recorded' ].
	startEvent := anEvent.
	^ self
]
