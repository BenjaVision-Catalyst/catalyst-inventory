Class {
	#name : 'CGTGReviveResistanceEffect',
	#superclass : 'CGSustainedStatEffect',
	#instVars : [
		'expiresAt'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'instance creation' }
CGTGReviveResistanceEffect class >> grant: someContributions to: aRecipient for: anAttempt until: aTime [
	^ (self
		grant: someContributions
		to: aRecipient
		replacing: anAttempt) initializeExpiry: aTime
]

{ #category : 'initialization' }
CGTGReviveResistanceEffect >> initializeExpiry: time [
	expiresAt := time.
	^ self
]

{ #category : 'stats' }
CGTGReviveResistanceEffect >> timedStatContributionsFor: aRecipient at: time [
	(time notNil and: [ expiresAt notNil and: [ time >= expiresAt ] ])
		ifTrue: [ ^ #() ].
	^ super timedStatContributionsFor: aRecipient at: time
]

{ #category : 'accessing' }
CGTGReviveResistanceEffect >> timedStatStackingKey [
	^ #combatMedicResistance
]
