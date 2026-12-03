"
A confirmed suppression of an enemy and whether that enemy was already suppressed.
"
Class {
	#name : 'CGWeaponSuppressionEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'previouslySuppressed'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGWeaponSuppressionEvent class >> confirmedFrom: aWeapon target: aTarget previouslySuppressed: wasSuppressed at: aTime [
	aTarget ifNil: [ self error: 'Confirmed suppression needs a target' ].
	^ (self
		confirmed: #enemySuppressed
		source: aWeapon
		target: aTarget
		at: aTime) initializePreviouslySuppressed: wasSuppressed
]

{ #category : 'facts' }
CGWeaponSuppressionEvent >> factAt: aName [
	^ aName == #previouslySuppressed ifTrue: [ previouslySuppressed ]
]

{ #category : 'initialization' }
CGWeaponSuppressionEvent >> initializePreviouslySuppressed: wasSuppressed [
	previouslySuppressed
		ifNotNil: [ self error: 'Confirmed suppression already has its facts' ].
	(#(true false) includes: wasSuppressed)
		ifFalse: [ self error: 'Confirmed suppression needs the previous suppression fact' ].
	previouslySuppressed := wasSuppressed.
	^ self
]
