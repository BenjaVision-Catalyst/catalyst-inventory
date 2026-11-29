Class {
	#name : 'CICombatStatusApplication',
	#superclass : 'Object',
	#instVars : [
		'statusIdentifier',
		'targetIdentifier',
		'durationSeconds'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CICombatStatusApplication class >> status: statusId target: targetId [
	"Create an application whose duration is unspecified."

	^ self new initializeStatus: statusId target: targetId
]

{ #category : 'instance creation' }
CICombatStatusApplication class >> status: statusId target: targetId durationSeconds: seconds [
	^ self new
		initializeStatus: statusId
		target: targetId
		durationSeconds: seconds
]

{ #category : 'accessing' }
CICombatStatusApplication >> durationSeconds [
	^ durationSeconds
]

{ #category : 'initialization' }
CICombatStatusApplication >> initializeStatus: statusId target: targetId [
	statusIdentifier := statusId copy.
	targetIdentifier := targetId copy.
	^ self
]

{ #category : 'initialization' }
CICombatStatusApplication >> initializeStatus: statusId target: targetId durationSeconds: seconds [
	(seconds isNumber and: [ seconds >= 0 ])
		ifFalse: [ self error: 'Invalid status duration' ].
	self initializeStatus: statusId target: targetId.
	durationSeconds := seconds
]

{ #category : 'accessing' }
CICombatStatusApplication >> statusIdentifier [
	^ statusIdentifier copy
]

{ #category : 'accessing' }
CICombatStatusApplication >> targetIdentifier [
	^ targetIdentifier copy
]
