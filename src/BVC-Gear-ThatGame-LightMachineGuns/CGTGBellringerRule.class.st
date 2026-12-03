"
Emits Bellringer's festive presentation cue when that weapon fires.
"
Class {
	#name : 'CGTGBellringerRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame-LightMachineGuns',
	#package : 'BVC-Gear-ThatGame-LightMachineGuns'
}

{ #category : 'evaluation' }
CGTGBellringerRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	(anEvent kind == #weaponShot and: [ anEvent source == aWeapon ])
		ifFalse: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #playWeaponCue
			target: aWeapon
			value: #bellringerHolidayMusic}
]
