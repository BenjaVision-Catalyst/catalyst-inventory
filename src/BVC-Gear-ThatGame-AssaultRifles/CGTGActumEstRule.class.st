"
Charges St. Elmo’s Engine on hits and issues a Shock Ammo load.
"
Class {
	#name : 'CGTGActumEstRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame-AssaultRifles',
	#package : 'BVC-Gear-ThatGame-AssaultRifles'
}

{ #category : 'evaluation' }
CGTGActumEstRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	(anEvent source == aWeapon
		and: [ anEvent isMagazineLoad
				and: [ (aBuild ruleStateFor: self origin: aWeapon) = 100 ] ])
		ifFalse: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #loadShockAmmo
			target: aWeapon
			value: 1
			confirms: #shockAmmoLoaded}
]

{ #category : 'encounter state' }
CGTGActumEstRule >> nextStateAfter: anEvent state: previous origin: aWeapon [
	anEvent source == aWeapon ifFalse: [ ^ previous ].
	(anEvent isMagazineLoad and: [ previous = 100 ]) ifTrue: [ ^ nil ].
	(anEvent kind == #weaponHit and: [ anEvent target notNil ])
		ifTrue: [ ^ (previous ifNil: [ 0 ]) + 1 min: 100 ].
	^ previous
]
