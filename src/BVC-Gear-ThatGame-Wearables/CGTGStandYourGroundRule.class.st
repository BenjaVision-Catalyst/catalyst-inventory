Class {
	#name : 'CGTGStandYourGroundRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage',
		'totalWeaponDamage',
		'staggerResistance'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'gameplay' }
CGTGStandYourGroundRule >> effectsFor: anEvent in: aBuild origin: kneepads [
	^ #()
]

{ #category : 'gameplay' }
CGTGStandYourGroundRule >> nextStateAfter: anEvent state: previous in: aBuild origin: kneepads [
	| period stationary stacks |
	anEvent kind == #wearerMotionObserved ifFalse: [ ^ previous ].
	period := aBuild equipmentPeriodFor: kneepads.
	stationary := anEvent factAt: #stationary.
	stacks := 0.
	(previous notNil and: [ previous period == period ])
		ifTrue: [ previous stationary == stationary ifTrue: [ ^ previous ].
			stacks := previous stacksAt: anEvent time ].
	^ CGTGStandYourGroundState
		period: period
		stationary: stationary
		since: anEvent time
		stacks: stacks
]

{ #category : 'gameplay' }
CGTGStandYourGroundRule >> statContributionsFor: aContext in: aBuild origin: kneepads [
	| state stacks resistance |
	resistance := CGStatContribution
			flat: 1
			to: staggerResistance
			scope: CGStatScope unrestricted.
	state := aBuild ruleStateFor: self origin: kneepads.
	(state isNil or: [ state period ~~ (aBuild equipmentPeriodFor: kneepads) ])
		ifTrue: [ ^ {resistance} ].
	stacks := state stacksAt: aBuild confirmedServerTime.
	stacks = 0 ifTrue: [ ^ {resistance} ].
	^ {resistance.
		CGStatContribution
			groupBonus: 0.03 * stacks
			to: weaponDamage
			group: totalWeaponDamage
			scope: CGStatScope unrestricted}
]

{ #category : 'initialization' }
CGTGStandYourGroundRule >> weaponDamage: aDamage group: aGroup staggerResistance: aResistance [
	weaponDamage := aDamage.
	totalWeaponDamage := aGroup.
	staggerResistance := aResistance
]
