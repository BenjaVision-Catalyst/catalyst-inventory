Class {
	#name : 'CGTGStandYourGroundState',
	#superclass : 'CFObject',
	#instVars : [
		'period',
		'stationary',
		'since',
		'initialStacks'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'instance creation' }
CGTGStandYourGroundState class >> period: aPeriod stationary: isStationary since: aTime stacks: stacks [
	^ self new
		initializePeriod: aPeriod
		stationary: isStationary
		since: aTime
		stacks: stacks
]

{ #category : 'initialization' }
CGTGStandYourGroundState >> initializePeriod: aPeriod stationary: isStationary since: aTime stacks: stacks [
	period := aPeriod.
	stationary := isStationary.
	since := aTime.
	initialStacks := stacks
]

{ #category : 'accessing' }
CGTGStandYourGroundState >> period [
	^ period
]

{ #category : 'calculating' }
CGTGStandYourGroundState >> stacksAt: aTime [
	| seconds |
	seconds := (aTime - since) floor.
	^ stationary
		ifTrue: [ 10 min: initialStacks + seconds ]
		ifFalse: [ 0 max: initialStacks - seconds ]
]

{ #category : 'accessing' }
CGTGStandYourGroundState >> stationary [
	^ stationary
]
