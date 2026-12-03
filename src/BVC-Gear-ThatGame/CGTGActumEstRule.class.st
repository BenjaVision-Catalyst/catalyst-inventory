"
Charges St. Elmo’s Engine on hits and issues a Shock Ammo load.
"
Class {
	#name : 'CGTGActumEstRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'evaluation' }
CGTGActumEstRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	(anEvent source == aWeapon
		and: [ (self isMagazineLoad: anEvent)
				and: [ (aBuild ruleStateFor: self origin: aWeapon) = 100 ] ])
		ifFalse: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #loadShockAmmo
			target: aWeapon
			value: 1
			confirms: #shockAmmoLoaded}
]

{ #category : 'testing' }
CGTGActumEstRule >> isMagazineLoad: anEvent [
	| before after |
	anEvent kind == #weaponReloaded ifFalse: [ ^ false ].
	before := (anEvent factAt: #roundsBeforeReload) ifNil: [ ^ false ].
	after := anEvent factAt: #roundsAfterReload.
	^ after isNil or: [ after > before ]
]

{ #category : 'encounter state' }
CGTGActumEstRule >> nextStateAfter: anEvent state: previous origin: aWeapon [
	anEvent source == aWeapon ifFalse: [ ^ previous ].
	((self isMagazineLoad: anEvent) and: [ previous = 100 ]) ifTrue: [ ^ nil ].
	(anEvent kind == #weaponHit and: [ anEvent target notNil ])
		ifTrue: [ ^ (previous ifNil: [ 0 ]) + 1 min: 100 ].
	^ previous
]
