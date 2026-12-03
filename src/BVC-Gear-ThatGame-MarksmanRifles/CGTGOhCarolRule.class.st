"
Emits Oh Carol’s festive cue on a shot confirmed at night.
"
Class {
	#name : 'CGTGOhCarolRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame-MarksmanRifles',
	#package : 'BVC-Gear-ThatGame-MarksmanRifles'
}

{ #category : 'evaluation' }
CGTGOhCarolRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	(anEvent kind == #weaponShot
		and: [ anEvent source == aWeapon and: [ (anEvent factAt: #atNight) == true ] ])
		ifFalse: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #playWeaponCue
			target: aWeapon
			value: #ohCarolTwinklingLights}
]
