"
Increases magazine capacity and requests one round back after a confirmed miss from cover.
"
Class {
	#name : 'CGTGLuckyShotRule',
	#superclass : 'CGStatModifierRule',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'gameplay' }
CGTGLuckyShotRule >> effectsFor: anEvent in: aBuild origin: anOrigin [
	(anEvent kind = #weaponShot
		and: [ anEvent source == anOrigin and: [ anEvent missedFromCover ] ])
		ifFalse: [ ^ #() ].
	^ {CGGameplayEffect restoreMagazineRoundOf: anOrigin}
]
