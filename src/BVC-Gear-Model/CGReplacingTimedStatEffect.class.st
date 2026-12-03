Class {
	#name : 'CGReplacingTimedStatEffect',
	#superclass : 'CGTimedStatEffect',
	#instVars : [
		'replacementKey'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGReplacingTimedStatEffect class >> grant: someContributions to: aRecipient expiresAt: aTime replacing: aKey [
	^ (self
		grant: someContributions
		to: aRecipient
		expiresAt: aTime) initializeReplacementKey: aKey
]

{ #category : 'initialization' }
CGReplacingTimedStatEffect >> initializeReplacementKey: aKey [
	(replacementKey isNil and: [ aKey notNil ])
		ifFalse: [ self error: 'Expected a replacement key' ].
	replacementKey := aKey.
	^ self
]

{ #category : 'accessing' }
CGReplacingTimedStatEffect >> timedStatReplacementKey [
	^ replacementKey
]
