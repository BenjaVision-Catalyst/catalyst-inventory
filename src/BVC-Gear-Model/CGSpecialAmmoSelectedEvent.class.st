"
Confirms the host's choice or decline for an issued special ammunition request.
"
Class {
	#name : 'CGSpecialAmmoSelectedEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'ammo'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGSpecialAmmoSelectedEvent class >> confirmed: anAmmoType for: anEffect at: aTime [
	(anEffect notNil and: [ anEffect confirmationKind == #specialAmmoSelected ])
		ifFalse: [ self error: 'Expected an issued special ammunition request' ].
	^ (self
		confirmed: #specialAmmoSelected
		source: anEffect target
		target: nil
		at: aTime
		cause: anEffect) initializeAmmo: anAmmoType
]

{ #category : 'facts' }
CGSpecialAmmoSelectedEvent >> factAt: aName [
	aName == #selectedSpecialAmmo ifTrue: [ ^ ammo ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGSpecialAmmoSelectedEvent >> initializeAmmo: anAmmoType [
	ammo := anAmmoType.
	^ self
]
