"
A confirmed weapon reload and the number of rounds present before it.
"
Class {
	#name : 'CGWeaponReloadEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'roundsBeforeReload'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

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
	^ aName == #roundsBeforeReload ifTrue: [ roundsBeforeReload ]
]

{ #category : 'initialization' }
CGWeaponReloadEvent >> initializeRoundsBeforeReload: rounds [
	roundsBeforeReload
		ifNotNil: [ self error: 'A confirmed reload already has its facts' ].
	(rounds isInteger and: [ rounds >= 0 ])
		ifFalse: [ self error: 'A confirmed reload needs a nonnegative round count' ].
	roundsBeforeReload := rounds.
	^ self
]
