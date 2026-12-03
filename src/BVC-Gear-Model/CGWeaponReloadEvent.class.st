"
A confirmed weapon reload and the number of rounds present before it.
"
Class {
	#name : 'CGWeaponReloadEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'roundsBeforeReload',
		'magazineCapacity'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGWeaponReloadEvent class >> confirmedFrom: aWeapon magazineCapacity: capacity roundsBeforeReload: rounds at: aTime [
	capacity ifNil: [ self error: 'A magazine capacity is required' ].
	^ (self
		confirmed: #weaponReloaded
		source: aWeapon
		target: nil
		at: aTime) initializeRoundsBeforeReload: rounds magazineCapacity: capacity
]

{ #category : 'instance creation' }
CGWeaponReloadEvent class >> confirmedFrom: aWeapon roundsBeforeReload: rounds at: aTime [
	^ (self
		confirmed: #weaponReloaded
		source: aWeapon
		target: nil
		at: aTime) initializeRoundsBeforeReload: rounds
]

{ #category : 'facts' }
CGWeaponReloadEvent >> factAt: aName [
	aName == #magazineCapacity ifTrue: [ ^ magazineCapacity ].
	^ aName == #roundsBeforeReload ifTrue: [ roundsBeforeReload ]
]

{ #category : 'initialization' }
CGWeaponReloadEvent >> initializeRoundsBeforeReload: rounds [
	^ self initializeRoundsBeforeReload: rounds magazineCapacity: nil
]

{ #category : 'initialization' }
CGWeaponReloadEvent >> initializeRoundsBeforeReload: rounds magazineCapacity: capacity [
	roundsBeforeReload
		ifNotNil: [ self error: 'A confirmed reload already has its facts' ].
	(rounds isInteger and: [ rounds >= 0 ])
		ifFalse: [ self error: 'A confirmed reload needs a nonnegative round count' ].
	(capacity isNil
		or: [ capacity isInteger and: [ capacity > 0 and: [ rounds <= capacity ] ] ])
		ifFalse: [ self
				error: 'A confirmed reload needs a positive magazine capacity that covers its round count' ].
	roundsBeforeReload := rounds.
	magazineCapacity := capacity.
	^ self
]
