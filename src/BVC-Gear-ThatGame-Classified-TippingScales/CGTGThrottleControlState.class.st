Class {
	#name : 'CGTGThrottleControlState',
	#superclass : 'CFObject',
	#instVars : [
		'count',
		'nextDecayAt',
		'suppressed',
		'combatMode'
	],
	#category : 'BVC-Gear-ThatGame-Classified-TippingScales',
	#package : 'BVC-Gear-ThatGame-Classified-TippingScales'
}

{ #category : 'instance creation' }
CGTGThrottleControlState class >> mode: aMode [
	^ self new initializeMode: aMode
]

{ #category : 'decay' }
CGTGThrottleControlState >> advanceTo: aTime cappedAt: cap [
	| seconds rate |
	count := count min: cap.
	(nextDecayAt isNil or: [ aTime < nextDecayAt ]) ifTrue: [ ^ self ].
	seconds := (aTime - nextDecayAt) floor + 1.
	rate := combatMode == #pvp ifTrue: [ 4 ] ifFalse: [ 6 ].
	count := 0 max: count - (seconds * rate).
	nextDecayAt := count = 0 ifFalse: [ nextDecayAt + seconds ]
]

{ #category : 'accessing' }
CGTGThrottleControlState >> combatMode [
	^ combatMode
]

{ #category : 'accessing' }
CGTGThrottleControlState >> count [
	^ count
]

{ #category : 'suppression' }
CGTGThrottleControlState >> endAllSuppressionAt: aTime [
	suppressed isEmpty ifTrue: [ ^ self ].
	suppressed removeAll.
	count > 0 ifTrue: [ nextDecayAt := aTime + 1 ]
]

{ #category : 'suppression' }
CGTGThrottleControlState >> endSuppressionOf: anEnemy at: aTime [
	suppressed remove: anEnemy ifAbsent: [ ^ self ].
	(suppressed isEmpty and: [ count > 0 ]) ifTrue: [ nextDecayAt := aTime + 1 ]
]

{ #category : 'initialization' }
CGTGThrottleControlState >> initializeMode: aMode [
	combatMode := aMode.
	count := 0.
	suppressed := IdentitySet new.
	^ self
]

{ #category : 'testing' }
CGTGThrottleControlState >> isEmpty [
	^ count = 0 and: [ suppressed isEmpty ]
]

{ #category : 'copying' }
CGTGThrottleControlState >> postCopy [
	super postCopy.
	suppressed := suppressed copy
]

{ #category : 'stacking' }
CGTGThrottleControlState >> recordShotAt: aTime cappedAt: cap [
	count := cap min: count + 1.
	nextDecayAt := suppressed isEmpty ifTrue: [ aTime + 1 ]
]

{ #category : 'suppression' }
CGTGThrottleControlState >> suppress: anEnemy [
	suppressed add: anEnemy.
	nextDecayAt := nil
]
