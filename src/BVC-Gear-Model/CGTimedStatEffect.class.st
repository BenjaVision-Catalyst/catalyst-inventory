"
A timed stat grant to a particular gameplay recipient.
"
Class {
	#name : 'CGTimedStatEffect',
	#superclass : 'CGGameplayEffect',
	#instVars : [
		'expiresAt'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGTimedStatEffect class >> grant: someContributions to: aRecipient expiresAt: aTime [
	aRecipient ifNil: [ self error: 'A timed stat grant needs a recipient' ].
	CGGameplayEvent validateTime: aTime.
	^ (self
		kind: #grantTimedStatBonus
		target: aRecipient
		value: someContributions asArray copy) initializeExpiry: aTime
]

{ #category : 'accessing' }
CGTimedStatEffect >> expiresAt [
	^ expiresAt
]

{ #category : 'initialization' }
CGTimedStatEffect >> initializeExpiry: aTime [
	expiresAt := aTime.
	^ self
]

{ #category : 'stats' }
CGTimedStatEffect >> timedStatContributionsFor: aRecipient at: aTime [
	(self event notNil
		and: [ self target == aRecipient
				and: [ aTime notNil and: [ aTime >= self event time and: [ aTime < expiresAt ] ] ] ])
		ifFalse: [ ^ #() ].
	^ self value
]

{ #category : 'accessing' }
CGTimedStatEffect >> value [
	^ super value copy
]
