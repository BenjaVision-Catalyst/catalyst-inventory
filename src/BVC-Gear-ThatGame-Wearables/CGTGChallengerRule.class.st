Class {
	#name : 'CGTGChallengerRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'damageTaken'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'validation' }
CGTGChallengerRule >> catalogDependencies [
	^ {damageTaken}
]

{ #category : 'initialization' }
CGTGChallengerRule >> damageTaken: anAttribute [
	damageTaken := anAttribute
]

{ #category : 'gameplay' }
CGTGChallengerRule >> effectsFor: anEvent in: aBuild origin: aVest [
	^ #()
]

{ #category : 'stats' }
CGTGChallengerRule >> statContributionsFor: aContext in: aBuild origin: aVest [
	| distance pvp maximum multiplier |
	distance := aContext distanceFromAttackingEnemy ifNil: [ ^ #() ].
	pvp := aContext effectiveCombatMode == #pvp.
	maximum := pvp ifTrue: [ 14 ] ifFalse: [ 20 ].
	distance > maximum ifTrue: [ ^ #() ].
	multiplier := pvp ifTrue: [ 0.80 ] ifFalse: [ 0.75 ].
	^ {CGStatContribution
			amplifier: multiplier
			to: damageTaken
			scope: CGStatScope unrestricted}
]
