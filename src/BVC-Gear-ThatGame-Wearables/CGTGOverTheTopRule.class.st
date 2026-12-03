Class {
	#name : 'CGTGOverTheTopRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage',
		'meleeDamage',
		'weaponDamageGroup'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'private' }
CGTGOverTheTopRule >> activeSecondsInMode: aMode [
	^ aMode == #pvp ifTrue: [ 10 ] ifFalse: [ 20 ]
]

{ #category : 'gameplay' }
CGTGOverTheTopRule >> effectsFor: anEvent in: aBuild origin: aGlove [
	| transition mode effect |
	transition := self
			transitionOn: anEvent
			timing: (self timingIn: aBuild origin: aGlove)
			in: aBuild.
	transition ifNil: [ ^ #() ].
	mode := aBuild combatModeForEvent: anEvent.
	effect := CGGameplayEffect
			kind: transition
			target: aGlove
			value: nil.
	effect combatMode: mode.
	transition == #seeingRedActivated
		ifTrue: [ effect initializeDurationSeconds: (self activeSecondsInMode: mode) ].
	^ {effect}
]

{ #category : 'gameplay' }
CGTGOverTheTopRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aGlove [
	| transition mode activeUntil cooldown |
	transition := self
			transitionOn: anEvent
			timing: (self timingIn: aBuild origin: aGlove)
			in: aBuild.
	transition ifNil: [ ^ previous ].
	transition == #seeingRedCooldownCleared ifTrue: [ ^ nil ].
	mode := aBuild combatModeForEvent: anEvent.
	activeUntil := anEvent time + (self activeSecondsInMode: mode).
	cooldown := mode == #pvp ifTrue: [ 40 ] ifFalse: [ 60 ].
	^ CGTGTimedTalentState
		period: (aBuild equipmentPeriodFor: aGlove)
		mode: mode
		activeUntil: activeUntil
		readyAt: activeUntil + cooldown
]

{ #category : 'gameplay' }
CGTGOverTheTopRule >> statContributionsFor: aContext in: aBuild origin: aGlove [
	| timing mode pvp |
	timing := (self timingIn: aBuild origin: aGlove) ifNil: [ ^ #() ].
	mode := aContext effectiveCombatMode.
	(timing isActiveAt: aBuild confirmedServerTime inMode: mode) ifFalse: [ ^ #() ].
	pvp := mode == #pvp.
	^ {CGStatContribution
			groupBonus: (pvp ifTrue: [ 0.20 ] ifFalse: [ 0.25 ])
			to: weaponDamage
			group: weaponDamageGroup
			scope: CGStatScope unrestricted.
		CGStatContribution
			amplifier: (pvp ifTrue: [ 1.60 ] ifFalse: [ 2 ])
			to: meleeDamage
			scope: CGStatScope unrestricted}
]

{ #category : 'private' }
CGTGOverTheTopRule >> timingIn: aBuild origin: aGlove [
	| timing |
	timing := aBuild ruleStateFor: self origin: aGlove.
	^ (timing notNil and: [ timing period == (aBuild equipmentPeriodFor: aGlove) ])
		ifTrue: [ timing ]
]

{ #category : 'private' }
CGTGOverTheTopRule >> transitionOn: anEvent timing: timing in: aBuild [
	| kind melee damagingGrenade |
	kind := anEvent kind.
	melee := kind == #weaponMeleeHit
			and: [ aBuild includesEquippedWeapon: anEvent source ].
	damagingGrenade := kind == #grenadeDamage.
	(timing notNil and: [ anEvent time < timing activeUntil ]) ifTrue: [ ^ nil ].
	(timing notNil and: [ anEvent time < timing readyAt ])
		ifTrue: [ ^ (melee or: [ damagingGrenade or: [ kind == #grenadeImpact ] ])
				ifTrue: [ #seeingRedCooldownCleared ] ].
	^ (melee or: [ damagingGrenade ]) ifTrue: [ #seeingRedActivated ]
]

{ #category : 'initialization' }
CGTGOverTheTopRule >> weaponDamage: aWeaponAttribute meleeDamage: aMeleeAttribute group: aGroup [
	weaponDamage := aWeaponAttribute.
	meleeDamage := aMeleeAttribute.
	weaponDamageGroup := aGroup
]
