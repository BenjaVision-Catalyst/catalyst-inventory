Class {
	#name : 'CGTGHeartstopperState',
	#superclass : 'CFObject',
	#instVars : [
		'combatMode',
		'stacks',
		'nextDecayAt',
		'expiresAt',
		'armor',
		'armorRate'
	],
	#category : 'BVC-Gear-ThatGame-Classified-Heartbreaker',
	#package : 'BVC-Gear-ThatGame-Classified-Heartbreaker'
}

{ #category : 'instance creation' }
CGTGHeartstopperState class >> mode: aMode [
	^ self new initializeMode: aMode
]

{ #category : 'stacking' }
CGTGHeartstopperState >> advanceTo: aTime cappedAt: aLimit [
	| remaining |
	remaining := aLimit min: (self stacksAt: aTime).
	nextDecayAt := remaining = 0
			ifFalse: [ nextDecayAt + (self decayIntervalsAt: aTime) ].
	stacks := remaining
]

{ #category : 'accessing' }
CGTGHeartstopperState >> armor [
	^ armor
]

{ #category : 'accessing' }
CGTGHeartstopperState >> armorCapacity [
	^ armor ifNil: [ 0 ] ifNotNil: [ stacks * armorRate * armor maximum ]
]

{ #category : 'accessing' }
CGTGHeartstopperState >> armorRate [
	^ armorRate
]

{ #category : 'stacking' }
CGTGHeartstopperState >> armorRate: aFraction [
	armorRate := aFraction
]

{ #category : 'accessing' }
CGTGHeartstopperState >> combatMode [
	^ combatMode
]

{ #category : 'stacking' }
CGTGHeartstopperState >> decayIntervalsAt: aTime [
	^ (nextDecayAt isNil or: [ aTime < nextDecayAt ])
		ifTrue: [ 0 ]
		ifFalse: [ (aTime - nextDecayAt) floor + 1 ]
]

{ #category : 'accessing' }
CGTGHeartstopperState >> expiresAt [
	^ expiresAt
]

{ #category : 'initialization' }
CGTGHeartstopperState >> initializeMode: aMode [
	combatMode := aMode.
	stacks := 0.
	armorRate := 0.
	^ self
]

{ #category : 'stacking' }
CGTGHeartstopperState >> recordHitAt: aTime cappedAt: aLimit armor: aSnapshot [
	stacks := aLimit min: stacks + 1.
	nextDecayAt ifNil: [ nextDecayAt := aTime + 1 ].
	expiresAt := aTime + 5.
	aSnapshot ifNotNil: [ armor := aSnapshot ]
]

{ #category : 'accessing' }
CGTGHeartstopperState >> stacks [
	^ stacks
]

{ #category : 'stacking' }
CGTGHeartstopperState >> stacksAt: aTime [
	(stacks = 0 or: [ aTime >= expiresAt ]) ifTrue: [ ^ 0 ].
	^ 0 max: stacks - (2 * (self decayIntervalsAt: aTime))
]
