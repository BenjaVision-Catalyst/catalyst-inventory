Class {
	#name : 'CGSignatureAmmoDepletedEvent',
	#superclass : 'CGGameplayEvent',
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGSignatureAmmoDepletedEvent class >> confirmedFor: aWeapon at: aTime [
	(aWeapon notNil and: [ aWeapon type isSignatureWeaponType ])
		ifFalse: [ self error: 'Expected a carried signature weapon' ].
	^ self
		confirmed: #signatureAmmoDepleted
		source: aWeapon
		target: aWeapon
		at: aTime
]
