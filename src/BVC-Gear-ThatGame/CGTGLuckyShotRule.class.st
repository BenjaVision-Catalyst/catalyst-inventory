"
Increases magazine capacity and requests one round back after a confirmed miss from cover.
"
Class {
	#name : 'CGTGLuckyShotRule',
	#superclass : 'CGStatModifierRule',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'gameplay' }
CGTGLuckyShotRule >> effectsFor: anEvent in: aBuild origin: anOrigin [
	(anEvent kind = #weaponShot
		and: [ anEvent source == anOrigin and: [ anEvent missedFromCover ] ])
		ifFalse: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #restoreMagazineRounds
			target: anOrigin
			value: 1
			confirms: #magazineRoundsRestored}
]
