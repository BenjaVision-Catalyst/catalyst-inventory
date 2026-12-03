Class {
	#name : 'CGTGEscapePlanRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'movementSpeed',
		'movementSpeedGroup',
		'statusMovementImpairment'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'gameplay' }
CGTGEscapePlanRule >> effectsFor: anEvent in: aBuild origin: kneepads [
	^ #()
]

{ #category : 'initialization' }
CGTGEscapePlanRule >> movementSpeed: speed group: aGroup statusMovementImpairment: impairment [
	movementSpeed := speed.
	movementSpeedGroup := aGroup.
	statusMovementImpairment := impairment
]

{ #category : 'gameplay' }
CGTGEscapePlanRule >> nextStateAfter: anEvent state: previous in: aBuild origin: kneepads [
	| period state |
	(aBuild combatModeForEvent: anEvent) == #pvp ifTrue: [ ^ nil ].
	(#(wearerMotionObserved traversalCompleted statusApplied)
		includes: anEvent kind) ifFalse: [ ^ previous ].
	period := aBuild equipmentPeriodFor: kneepads.
	state := (previous notNil and: [ previous period == period ])
			ifTrue: [ previous copy ]
			ifFalse: [ CGTGEscapePlanState new
					period: period;
					yourself ].
	anEvent kind == #wearerMotionObserved
		ifTrue: [ (anEvent factAt: #stationary)
				ifTrue: [ state stationarySince ifNotNil: [ ^ previous ].
					state stationarySince: anEvent time ]
				ifFalse: [ state stationarySince ifNil: [ ^ previous ].
					state resumeMotionAt: anEvent time ].
			^ state ].
	(#(vault climb drop) includes: (anEvent factAt: #traversalAction))
		ifTrue: [ ^ state
				traversalUntil: anEvent time + 3;
				yourself ].
	(anEvent kind == #statusApplied
		and: [ anEvent target notNil and: [ anEvent target == (anEvent factAt: #wearer) ] ])
		ifTrue: [ ^ state
				statusUntil: anEvent time + 5;
				yourself ].
	^ previous
]

{ #category : 'private' }
CGTGEscapePlanRule >> speedContribution: fraction [
	^ CGStatContribution
		groupBonus: fraction
		to: movementSpeed
		group: movementSpeedGroup
		scope: CGStatScope unrestricted
]

{ #category : 'gameplay' }
CGTGEscapePlanRule >> statContributionsFor: aContext in: aBuild origin: kneepads [
	| state pvp speed impairment |
	pvp := aContext effectiveCombatMode == #pvp.
	impairment := CGStatContribution
			amplifier: (pvp ifTrue: [ 0.70 ] ifFalse: [ 0.50 ])
			to: statusMovementImpairment
			scope: CGStatScope unrestricted.
	pvp
		ifTrue: [ ^ {impairment.
				self speedContribution: 0.06} ].
	aContext otherMovementBonusActive == true ifTrue: [ ^ {impairment} ].
	state := aBuild ruleStateFor: self origin: kneepads.
	(state isNil or: [ state period ~~ (aBuild equipmentPeriodFor: kneepads) ])
		ifTrue: [ ^ {impairment} ].
	speed := state speedBonusAt: aBuild confirmedServerTime.
	^ speed = 0
		ifTrue: [ {impairment} ]
		ifFalse: [ {impairment.
				self speedContribution: speed} ]
]
