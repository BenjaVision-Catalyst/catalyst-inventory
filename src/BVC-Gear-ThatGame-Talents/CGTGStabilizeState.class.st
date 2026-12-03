"
Holds the shot stacks and optional reset deadline for one carried weapon.
"
Class {
	#name : 'CGTGStabilizeState',
	#superclass : 'Object',
	#instVars : [
		'stacks',
		'resetAt'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'instance creation' }
CGTGStabilizeState class >> stacks: aCount resetAt: aTime [
	^ self new initializeStacks: aCount resetAt: aTime
]

{ #category : 'initialization' }
CGTGStabilizeState >> initializeStacks: aCount resetAt: aTime [
	stacks := aCount.
	resetAt := aTime.
	^ self
]

{ #category : 'testing' }
CGTGStabilizeState >> isActiveAt: aTime [
	^ resetAt isNil or: [ aTime < resetAt ]
]

{ #category : 'accessing' }
CGTGStabilizeState >> stacks [
	^ stacks
]

{ #category : 'timing' }
CGTGStabilizeState >> withResetAt: aTime [
	resetAt ifNotNil: [ ^ self ].
	^ self class stacks: stacks resetAt: aTime
]

{ #category : 'stacking' }
CGTGStabilizeState >> withStackAddedUpTo: aMaximum [
	stacks >= aMaximum ifTrue: [ ^ self ].
	^ self class stacks: stacks + 1 resetAt: resetAt
]
