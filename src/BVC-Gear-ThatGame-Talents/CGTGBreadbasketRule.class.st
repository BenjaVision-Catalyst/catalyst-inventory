"
Accumulates body-hit stacks and spends them on the next confirmed headshot.
"
Class {
	#name : 'CGTGBreadbasketRule',
	#superclass : 'CGTGStackingWeaponTalentRule',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'encounter state' }
CGTGBreadbasketRule >> nextStateAfter: anEvent state: previousState origin: aWeapon [
	(anEvent kind == #weaponHit
		and: [ anEvent source == aWeapon and: [ anEvent target notNil ] ])
		ifFalse: [ ^ previousState ].
	(anEvent factAt: #headshot) == true ifTrue: [ ^ nil ].
	^ super
		nextStateAfter: anEvent
		state: previousState
		origin: aWeapon
]

{ #category : 'stats' }
CGTGBreadbasketRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	| facts |
	facts := aContext weaponContext ifNil: [ ^ #() ].
	facts headshot == true ifFalse: [ ^ #() ].
	^ super
		statContributionsFor: aContext
		in: aBuild
		origin: aWeapon
]
