"
Applies Pulse when the host confirms aim at a target with the attached weapon.
"
Class {
	#name : 'CGThatGamePulseOnAim',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'effects' }
CGThatGamePulseOnAim >> effectsFor: anEvent in: aBuild origin: aFitting [
	(anEvent kind = #weaponAimed
		and: [ anEvent source == aFitting host and: [ anEvent target notNil ] ])
		ifFalse: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #applyStatus
			target: anEvent target
			value: #pulse
			confirms: #statusApplied}
]
