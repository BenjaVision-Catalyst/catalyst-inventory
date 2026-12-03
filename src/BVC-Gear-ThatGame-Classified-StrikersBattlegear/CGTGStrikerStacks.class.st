Class {
	#name : 'CGTGStrikerStacks',
	#superclass : 'CFObject',
	#instVars : [
		'count',
		'nextDecayAt',
		'combatMode'
	],
	#category : 'BVC-Gear-ThatGame-Classified-StrikersBattlegear',
	#package : 'BVC-Gear-ThatGame-Classified-StrikersBattlegear'
}

{ #category : 'instance creation' }
CGTGStrikerStacks class >> mode: aMode [
	^ self new initializeMode: aMode
]

{ #category : 'decay' }
CGTGStrikerStacks >> advanceTo: aTime cappedAt: maximum [
	count := count min: maximum.
	[ count > 0 and: [ nextDecayAt <= aTime ] ]
		whileTrue: [ count := 0 max: count - self lossPerSecond.
			nextDecayAt := nextDecayAt + 1 ].
	count = 0 ifTrue: [ nextDecayAt := nil ]
]

{ #category : 'accessing' }
CGTGStrikerStacks >> combatMode [
	^ combatMode
]

{ #category : 'accessing' }
CGTGStrikerStacks >> count [
	^ count
]

{ #category : 'initialization' }
CGTGStrikerStacks >> initializeMode: aMode [
	combatMode := aMode.
	count := 0.
	^ self
]

{ #category : 'decay' }
CGTGStrikerStacks >> lossPerSecond [
	count <= 50 ifTrue: [ ^ 1 ].
	count <= 100 ifTrue: [ ^ 2 ].
	^ combatMode == #pvp ifTrue: [ 5 ] ifFalse: [ 3 ]
]

{ #category : 'stacking' }
CGTGStrikerStacks >> recordHitAt: aTime cappedAt: maximum [
	count := maximum min: count + 1.
	nextDecayAt ifNil: [ nextDecayAt := aTime + 1 ]
]
