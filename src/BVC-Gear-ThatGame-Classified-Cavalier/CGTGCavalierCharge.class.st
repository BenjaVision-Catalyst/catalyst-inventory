Class {
	#name : 'CGTGCavalierCharge',
	#superclass : 'CFObject',
	#instVars : [
		'combatMode',
		'position',
		'recordedAt',
		'points',
		'fractionalSeconds',
		'chargedUntil'
	],
	#category : 'BVC-Gear-ThatGame-Classified-Cavalier',
	#package : 'BVC-Gear-ThatGame-Classified-Cavalier'
}

{ #category : 'instance creation' }
CGTGCavalierCharge class >> mode: aMode at: aTime [
	^ self new initializeMode: aMode at: aTime
]

{ #category : 'calculating' }
CGTGCavalierCharge >> advanceTo: aTime rate: perSecond maximum: maximum duration: duration [
	| start elapsed seconds |
	start := recordedAt.
	recordedAt := aTime.
	chargedUntil
		ifNotNil: [ aTime < chargedUntil ifTrue: [ ^ self ].
			start := chargedUntil.
			chargedUntil := nil.
			points := 0.
			fractionalSeconds := 0 ].
	points := maximum min: points.
	self isCharging ifFalse: [ ^ self ].
	elapsed := fractionalSeconds + (aTime - start).
	seconds := elapsed floor.
	fractionalSeconds := elapsed - seconds.
	points := maximum min: points + (seconds * perSecond).
	points = maximum ifTrue: [ chargedUntil := aTime + duration ]
]

{ #category : 'accessing' }
CGTGCavalierCharge >> chargedUntil [
	^ chargedUntil
]

{ #category : 'accessing' }
CGTGCavalierCharge >> combatMode [
	^ combatMode
]

{ #category : 'initialization' }
CGTGCavalierCharge >> initializeMode: aMode at: aTime [
	combatMode := aMode.
	recordedAt := aTime.
	points := 0.
	fractionalSeconds := 0
]

{ #category : 'testing' }
CGTGCavalierCharge >> isChargedAt: aTime [
	^ chargedUntil notNil and: [ aTime < chargedUntil ]
]

{ #category : 'testing' }
CGTGCavalierCharge >> isCharging [
	^ position notNil
		and: [ (position factAt: #inCombat)
				and: [ (position factAt: #coverState) == #exposed ] ]
]

{ #category : 'accessing' }
CGTGCavalierCharge >> points [
	^ points
]

{ #category : 'accessing' }
CGTGCavalierCharge >> position [
	^ position
]

{ #category : 'accessing' }
CGTGCavalierCharge >> position: anObservation [
	position := anObservation.
	position ifNil: [ ^ self ].
	((position factAt: #inCombat) or: [ chargedUntil notNil ])
		ifFalse: [ points := 0.
			fractionalSeconds := 0 ]
]

{ #category : 'accessing' }
CGTGCavalierCharge >> recordedAt [
	^ recordedAt
]
