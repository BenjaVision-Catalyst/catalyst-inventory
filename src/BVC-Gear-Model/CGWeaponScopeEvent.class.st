"
Confirms when a carried weapon enters, changes or leaves scoped aim.
"
Class {
	#name : 'CGWeaponScopeEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'magnification'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGWeaponScopeEvent class >> confirmedFor: aWeapon kind: aKind at: aTime [
	(aWeapon notNil and: [ aWeapon item isWeapon ])
		ifFalse: [ self error: 'Expected a carried weapon' ].
	^ self
		confirmed: aKind
		source: aWeapon
		target: nil
		at: aTime
]

{ #category : 'instance creation' }
CGWeaponScopeEvent class >> scopedWith: aMagnification for: aWeapon at: aTime [
	CGAttributeValue validateMagnitude: aMagnification.
	aMagnification > 0
		ifFalse: [ self error: 'Expected positive scope magnification' ].
	^ (self
		confirmedFor: aWeapon
		kind: #weaponScoped
		at: aTime) initializeMagnification: aMagnification
]

{ #category : 'instance creation' }
CGWeaponScopeEvent class >> unscopedFor: aWeapon at: aTime [
	^ self
		confirmedFor: aWeapon
		kind: #weaponUnscoped
		at: aTime
]

{ #category : 'combat facts' }
CGWeaponScopeEvent >> factAt: aName [
	aName == #scopeMagnification ifTrue: [ ^ magnification ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGWeaponScopeEvent >> initializeMagnification: aMagnification [
	magnification := aMagnification.
	^ self
]
