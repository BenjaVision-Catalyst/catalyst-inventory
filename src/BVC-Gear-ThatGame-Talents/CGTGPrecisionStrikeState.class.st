"
The pending distant-defeat stacks and optional Precision Strike expiry.
"
Class {
	#name : 'CGTGPrecisionStrikeState',
	#superclass : 'Object',
	#instVars : [
		'stacks',
		'expiresAt'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'instance creation' }
CGTGPrecisionStrikeState class >> stacks: aCount expiresAt: anExpiry [
	^ self new initializeStacks: aCount expiresAt: anExpiry
]

{ #category : 'initialization' }
CGTGPrecisionStrikeState >> initializeStacks: aCount expiresAt: anExpiry [
	stacks := aCount.
	expiresAt := anExpiry.
	^ self
]

{ #category : 'testing' }
CGTGPrecisionStrikeState >> isActiveAt: aTime [
	^ expiresAt notNil and: [ aTime < expiresAt ]
]

{ #category : 'accessing' }
CGTGPrecisionStrikeState >> stacks [
	^ stacks
]

{ #category : 'stacking' }
CGTGPrecisionStrikeState >> withStackAddedUpTo: aMaximum [
	stacks >= aMaximum ifTrue: [ ^ self ].
	^ self class stacks: stacks + 1 expiresAt: expiresAt
]
