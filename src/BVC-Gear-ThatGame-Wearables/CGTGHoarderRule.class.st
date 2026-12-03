Class {
	#name : 'CGTGHoarderRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'grenadeCapacity',
		'grenadeRadius',
		'grenadeDamage',
		'grenadeDamageGroup'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'initialization' }
CGTGHoarderRule >> capacity: capacity radius: radius damage: damage group: damageGroup [
	grenadeCapacity := capacity.
	grenadeRadius := radius.
	grenadeDamage := damage.
	grenadeDamageGroup := damageGroup
]

{ #category : 'validation' }
CGTGHoarderRule >> catalogDependencies [
	^ {grenadeCapacity.
		grenadeRadius.
		grenadeDamage.
		grenadeDamageGroup}
]

{ #category : 'gameplay' }
CGTGHoarderRule >> effectsFor: anEvent in: aBuild origin: aVest [
	| state |
	anEvent kind == #encounterTick ifFalse: [ ^ #() ].
	state := (self
			state: (aBuild ruleStateFor: self origin: aVest)
			during: (aBuild equipmentPeriodFor: aVest)) ifNil: [ ^ #() ].
	(state canRequestAt: anEvent time) ifFalse: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #restoreGrenade
			target: state wearer
			value: 1
			confirms: #grenadeStockChanged}
]

{ #category : 'gameplay' }
CGTGHoarderRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aVest [
	| period state acknowledged actual |
	period := (aBuild equipmentPeriodFor: aVest) ifNil: [ ^ nil ].
	state := self state: previous during: period.
	anEvent kind == #grenadeStockChanged
		ifTrue: [ actual := anEvent factAt: #grenadeCount.
			actual ifNil: [ ^ state ].
			(state isNil or: [ state wearer ~~ anEvent source ])
				ifTrue: [ ^ CGTGGrenadeRegenerationState
						period: period
						wearer: anEvent source
						count: actual
						pending: #()
						nextAt: (actual < 2 ifTrue: [ anEvent time + 30 ]) ].
			acknowledged := anEvent cause
					ifNotNil: [ :cause | (cause rule == self and: [ cause origin == aVest ]) ifTrue: [ cause event ] ].
			^ state
				observingCount: actual
				at: anEvent time
				acknowledging: acknowledged ].
	(anEvent kind == #encounterTick
		and: [ state notNil and: [ state canRequestAt: anEvent time ] ])
		ifTrue: [ ^ state requestingAt: anEvent ].
	^ state
]

{ #category : 'stats' }
CGTGHoarderRule >> statContributionsFor: aContext in: aBuild origin: aVest [
	| pvp radius damage extraTargets scope |
	pvp := aContext effectiveCombatMode == #pvp.
	radius := pvp ifTrue: [ 0.30 ] ifFalse: [ 0.50 ].
	damage := pvp ifTrue: [ 0.22 ] ifFalse: [ 0.35 ].
	extraTargets := aContext grenadeTargetCount - 1 max: 0.
	scope := CGStatScope unrestricted.
	^ {CGStatContribution
			flat: 3
			to: grenadeCapacity
			scope: scope.
		CGStatContribution
			amplifier: 1 + radius
			to: grenadeRadius
			scope: scope.
		CGStatContribution
			groupBonus: damage + (extraTargets * 0.25)
			to: grenadeDamage
			group: grenadeDamageGroup
			scope: scope}
]

{ #category : 'private' }
CGTGHoarderRule >> state: previous during: period [
	^ (previous notNil and: [ previous period == period ]) ifTrue: [ previous ]
]
