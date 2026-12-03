"
A confirmed suppression of an enemy and whether that enemy was already suppressed.
"
Class {
	#name : 'CGWeaponSuppressionEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'previouslySuppressed',
		'targetIsAgent'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGWeaponSuppressionEvent class >> confirmedEndedFor: anEnemy at: aTime [
	anEnemy ifNil: [ self error: 'Expected the enemy whose suppression ended' ].
	^ self
		confirmed: #enemySuppressionEnded
		source: nil
		target: anEnemy
		at: aTime
]

{ #category : 'instance creation' }
CGWeaponSuppressionEvent class >> confirmedFrom: aWeapon target: aTarget previouslySuppressed: wasSuppressed at: aTime [
	aTarget ifNil: [ self error: 'Confirmed suppression needs a target' ].
	^ (self
		confirmed: #enemySuppressed
		source: aWeapon
		target: aTarget
		at: aTime) initializePreviouslySuppressed: wasSuppressed
]

{ #category : 'instance creation' }
CGWeaponSuppressionEvent class >> confirmedFrom: aWeapon target: anEnemy previouslySuppressed: wasSuppressed playerControlled: isAgent at: aTime [
	^ (self
		confirmedFrom: aWeapon
		target: anEnemy
		previouslySuppressed: wasSuppressed
		at: aTime) initializeTargetIsAgent: isAgent
]

{ #category : 'facts' }
CGWeaponSuppressionEvent >> factAt: aName [
	aName == #previouslySuppressed ifTrue: [ ^ previouslySuppressed ].
	aName == #targetIsAgent ifTrue: [ ^ targetIsAgent ].
	^ super factAt: aName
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

{ #category : 'initialization' }
CGWeaponSuppressionEvent >> initializeTargetIsAgent: isAgent [
	(#(true false) includes: isAgent)
		ifFalse: [ self error: 'Expected a confirmed player-controlled target flag' ].
	targetIsAgent := isAgent.
	^ self
]
