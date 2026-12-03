"
Applies Pulse when the host confirms aim at a target with the attached weapon.
"
Class {
	#name : 'CGTGPulseOnAim',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame-Specialization-Technician',
	#package : 'BVC-Gear-ThatGame-Specialization-Technician'
}

{ #category : 'effects' }
CGTGPulseOnAim >> effectsFor: anEvent in: aBuild origin: aFitting [
	(anEvent kind = #weaponAimed
		and: [ anEvent source == aFitting host and: [ anEvent target notNil ] ])
		ifFalse: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #applyStatus
			target: anEvent target
			value: #pulse
			confirms: #statusApplied}
]
