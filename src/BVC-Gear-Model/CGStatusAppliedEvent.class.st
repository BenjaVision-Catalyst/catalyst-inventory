"
A confirmed status application by this build, before Gear adjusts its damage and duration.
"
Class {
	#name : 'CGStatusAppliedEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'status',
		'wearer',
		'inCombat'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGStatusAppliedEvent class >> confirmed: aStatus from: anActor target: aTarget at: aTime [
	^ self
		confirmed: aStatus
		from: anActor
		target: aTarget
		at: aTime
		cause: nil
]

{ #category : 'instance creation' }
CGStatusAppliedEvent class >> confirmed: aStatus from: anActor target: aTarget at: aTime cause: anEffect [
	(aStatus isSymbol and: [ anActor notNil and: [ aTarget notNil ] ])
		ifFalse: [ self error: 'A confirmed status needs a status, an applier and a target' ].
	(anEffect notNil and: [ anEffect value ~= aStatus ])
		ifTrue: [ self error: 'Confirmed status differs from the issued status' ].
	^ (self
		confirmed: #statusApplied
		source: anActor
		target: aTarget
		at: aTime
		cause: anEffect) initializeStatus: aStatus
]

{ #category : 'instance creation' }
CGStatusAppliedEvent class >> confirmed: aStatus from: anActor target: aTarget at: aTime wearer: theWearer inCombat: aBoolean cause: anEffect [
	^ (self
		confirmed: aStatus
		from: anActor
		target: aTarget
		at: aTime
		cause: anEffect) initializeWearer: theWearer inCombat: aBoolean
]

{ #category : 'confirmation' }
CGStatusAppliedEvent >> confirmationTarget [
	^ self target
]

{ #category : 'facts' }
CGStatusAppliedEvent >> factAt: aName [
	aName == #status ifTrue: [ ^ status ].
	aName == #wearer ifTrue: [ ^ wearer ].
	aName == #inCombat ifTrue: [ ^ inCombat ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGStatusAppliedEvent >> initializeStatus: aStatus [
	status := aStatus.
	^ self
]

{ #category : 'initialization' }
CGStatusAppliedEvent >> initializeWearer: anActor inCombat: aBoolean [
	(wearer isNil and: [ anActor notNil and: [ #(true false) includes: aBoolean ] ])
		ifFalse: [ self error: 'Expected the wearer and confirmed combat state' ].
	wearer := anActor.
	inCombat := aBoolean.
	^ self
]
