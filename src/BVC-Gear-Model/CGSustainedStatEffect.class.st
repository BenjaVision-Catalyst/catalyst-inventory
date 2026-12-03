"
Grants or withdraws recipient stat contributions through a replacement key.
"
Class {
	#name : 'CGSustainedStatEffect',
	#superclass : 'CGGameplayEffect',
	#instVars : [
		'replacementKey'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGSustainedStatEffect class >> grant: someContributions to: aRecipient replacing: aKey [
	^ self
		kind: #grantSustainedStatBonus
		recipient: aRecipient
		contributions: someContributions
		replacing: aKey
]

{ #category : 'instance creation' }
CGSustainedStatEffect class >> kind: aKind recipient: aRecipient contributions: someContributions replacing: aKey [
	(aRecipient notNil and: [ aKey notNil ])
		ifFalse: [ self error: 'Expected a recipient and replacement key' ].
	^ (self
		kind: aKind
		target: aRecipient
		value: someContributions asArray copy) initializeReplacementKey: aKey
]

{ #category : 'instance creation' }
CGSustainedStatEffect class >> revokeFor: aRecipient replacing: aKey [
	^ self
		kind: #revokeSustainedStatBonus
		recipient: aRecipient
		contributions: #()
		replacing: aKey
]

{ #category : 'initialization' }
CGSustainedStatEffect >> initializeReplacementKey: aKey [
	replacementKey := aKey.
	^ self
]

{ #category : 'stats' }
CGSustainedStatEffect >> timedStatContributionsFor: aRecipient at: aTime [
	(self event notNil
		and: [ self target == aRecipient
				and: [ aTime notNil and: [ aTime >= self event time ] ] ])
		ifFalse: [ ^ #() ].
	^ self value
]

{ #category : 'stats' }
CGSustainedStatEffect >> timedStatReplacementKey [
	^ replacementKey
]

{ #category : 'accessing' }
CGSustainedStatEffect >> value [
	^ super value copy
]
