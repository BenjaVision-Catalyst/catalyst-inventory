Class {
	#name : 'CGTGSmokeScreenRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'pulseResistance'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'private' }
CGTGSmokeScreenRule >> canDeployOn: anEvent in: aBuild origin: aGlove [
	| armor timing |
	anEvent kind == #armorBroken ifFalse: [ ^ false ].
	armor := (anEvent factAt: #wearerArmor) ifNil: [ ^ false ].
	armor wearer == anEvent target ifFalse: [ ^ false ].
	timing := self timingIn: aBuild origin: aGlove.
	^ timing isNil or: [ anEvent time >= timing readyAt ]
]

{ #category : 'gameplay' }
CGTGSmokeScreenRule >> effectsFor: anEvent in: aBuild origin: aGlove [
	| mode smoke |
	(self
		canDeployOn: anEvent
		in: aBuild
		origin: aGlove) ifFalse: [ ^ #() ].
	mode := aBuild combatModeForEvent: anEvent.
	smoke := CGGameplayEffect
			kind: #deploySmokeScreen
			target: anEvent target
			value: (mode == #pvp ifTrue: [ #hideNameplate ] ifFalse: [ #conceal ])
			confirms: #smokeScreenDeployed.
	smoke initializeDurationSeconds: (self secondsInMode: mode).
	smoke combatMode: mode.
	^ {smoke}
]

{ #category : 'gameplay' }
CGTGSmokeScreenRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aGlove [
	| mode cooldown |
	(self
		canDeployOn: anEvent
		in: aBuild
		origin: aGlove) ifFalse: [ ^ previous ].
	mode := aBuild combatModeForEvent: anEvent.
	cooldown := mode == #pvp ifTrue: [ 35 ] ifFalse: [ 40 ].
	^ CGTGTimedTalentState
		period: (aBuild equipmentPeriodFor: aGlove)
		mode: mode
		activeUntil: anEvent time + (self secondsInMode: mode)
		readyAt: anEvent time + cooldown
]

{ #category : 'initialization' }
CGTGSmokeScreenRule >> pulseResistance: anAttribute [
	pulseResistance := anAttribute
]

{ #category : 'private' }
CGTGSmokeScreenRule >> secondsInMode: aMode [
	^ aMode == #pvp ifTrue: [ 5 ] ifFalse: [ 3 ]
]

{ #category : 'gameplay' }
CGTGSmokeScreenRule >> statContributionsFor: aContext in: aBuild origin: aGlove [
	| timing |
	aContext effectiveCombatMode == #pvp ifFalse: [ ^ #() ].
	timing := (self timingIn: aBuild origin: aGlove) ifNil: [ ^ #() ].
	(timing isActiveAt: aBuild confirmedServerTime inMode: #pvp) ifFalse: [ ^ #() ].
	^ {CGStatContribution
			flat: 1
			to: pulseResistance
			scope: CGStatScope unrestricted}
]

{ #category : 'private' }
CGTGSmokeScreenRule >> timingIn: aBuild origin: aGlove [
	| timing |
	timing := aBuild ruleStateFor: self origin: aGlove.
	^ (timing notNil and: [ timing period == (aBuild equipmentPeriodFor: aGlove) ])
		ifTrue: [ timing ]
]
