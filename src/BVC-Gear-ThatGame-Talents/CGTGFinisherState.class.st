"
The qualifying defeat time and current Finisher expiry.
"
Class {
	#name : 'CGTGFinisherState',
	#superclass : 'Object',
	#instVars : [
		'defeatedAt',
		'expiresAt'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'instance creation' }
CGTGFinisherState class >> defeatedAt: aTime expiresAt: anExpiry [
	^ self new initializeDefeatedAt: aTime expiresAt: anExpiry
]

{ #category : 'accessing' }
CGTGFinisherState >> defeatedAt [
	^ defeatedAt
]

{ #category : 'accessing' }
CGTGFinisherState >> expiresAt [
	^ expiresAt
]

{ #category : 'initialization' }
CGTGFinisherState >> initializeDefeatedAt: aTime expiresAt: anExpiry [
	defeatedAt := aTime.
	expiresAt := anExpiry.
	^ self
]

{ #category : 'testing' }
CGTGFinisherState >> isActiveAt: aTime [
	^ expiresAt notNil and: [ aTime < expiresAt ]
]
