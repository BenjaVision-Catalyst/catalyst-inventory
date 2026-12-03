Class {
	#name : 'CGTGPatriotFlagEffect',
	#superclass : 'CGGameplayEffect',
	#instVars : [
		'flagToken',
		'contributions'
	],
	#category : 'BVC-Gear-ThatGame-Classified-TruePatriot',
	#package : 'BVC-Gear-ThatGame-Classified-TruePatriot'
}

{ #category : 'instance creation' }
CGTGPatriotFlagEffect class >> flag: aFlag on: anEnemy contributions: someContributions token: aToken [
	^ (self
		kind: #truePatriotFlagApplied
		target: anEnemy
		value: aFlag) initializeContributions: someContributions token: aToken
]

{ #category : 'instance creation' }
CGTGPatriotFlagEffect class >> removeFlag: aFlag on: anEnemy token: aToken [
	^ (self
		kind: #truePatriotFlagRemoved
		target: anEnemy
		value: aFlag) initializeContributions: #() token: aToken
]

{ #category : 'initialization' }
CGTGPatriotFlagEffect >> initializeContributions: someContributions token: aToken [
	contributions := someContributions.
	flagToken := aToken.
	^ self
]

{ #category : 'gameplay' }
CGTGPatriotFlagEffect >> timedStatContributionsForContext: aContext at: aTime [
	(self event notNil
		and: [ self event time <= aTime and: [ self timedStatReplacementAppliesTo: aContext ] ])
		ifFalse: [ ^ #() ].
	^ contributions
]

{ #category : 'gameplay' }
CGTGPatriotFlagEffect >> timedStatReplacementAppliesTo: aContext [
	self value == #red ifTrue: [ ^ self target == aContext damageTarget ].
	self value == #blue ifTrue: [ ^ self target == aContext recipient ].
	^ false
]

{ #category : 'gameplay' }
CGTGPatriotFlagEffect >> timedStatReplacementKey [
	^ flagToken
]
