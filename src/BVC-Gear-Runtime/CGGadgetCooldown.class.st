"
Tracks one equipped gadget's cooldown on the server timeline. A cooldown with no start time is unavailable until the build receives confirmed server time.
"
Class {
	#name : 'CGGadgetCooldown',
	#superclass : 'Object',
	#instVars : [
		'duration',
		'startedAt',
		'startEvent'
	],
	#category : 'BVC-Gear-Runtime',
	#package : 'BVC-Gear-Runtime'
}

{ #category : 'instance creation' }
CGGadgetCooldown class >> duration: aDuration [
	^ self new initializeDuration: aDuration
]

{ #category : 'initialization' }
CGGadgetCooldown >> initializeDuration: aDuration [
	duration := aDuration.
	^ self
]

{ #category : 'testing' }
CGGadgetCooldown >> matchesResetToken: aToken [
	^ aToken == self or: [ aToken notNil and: [ aToken == startEvent ] ]
]

{ #category : 'timing' }
CGGadgetCooldown >> remainingAt: aTime [
	(aTime isNil or: [ startedAt isNil ]) ifTrue: [ ^ duration ].
	^ duration - (aTime - startedAt) max: 0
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
