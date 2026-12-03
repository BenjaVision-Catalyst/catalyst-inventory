Class {
	#name : 'CGReviveEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'attempt',
		'wearer',
		'gadgetTier',
		'combatMode'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGReviveEvent class >> confirmed: kind attempt: anAttempt wearer: aWearer gadgetTier: tier combatMode: mode at: time [
	(anAttempt class == CGReviveAttempt
		and: [ anAttempt participants identityIncludes: aWearer ])
		ifFalse: [ self error: 'Expected a revive attempt involving the wearer' ].
	self validateCombatMode: mode.
	^ (self
		confirmed: kind
		source: anAttempt reviver
		target: anAttempt revived
		at: time)
		initializeAttempt: anAttempt
		wearer: aWearer
		gadgetTier: tier
		combatMode: mode
]

{ #category : 'instance creation' }
CGReviveEvent class >> interrupted: anAttempt wearer: aWearer at: time [
	^ self
		confirmed: #reviveInterrupted
		attempt: anAttempt
		wearer: aWearer
		gadgetTier: nil
		combatMode: #pve
		at: time
]

{ #category : 'instance creation' }
CGReviveEvent class >> started: anAttempt wearer: aWearer at: time [
	^ self
		started: anAttempt
		wearer: aWearer
		combatMode: #pve
		at: time
]

{ #category : 'instance creation' }
CGReviveEvent class >> started: anAttempt wearer: aWearer combatMode: aMode at: time [
	^ self
		confirmed: #reviveStarted
		attempt: anAttempt
		wearer: aWearer
		gadgetTier: nil
		combatMode: aMode
		at: time
]

{ #category : 'instance creation' }
CGReviveEvent class >> succeeded: anAttempt wearer: aWearer gadgetTier: tier combatMode: mode at: time [
	self validateGadgetTier: tier.
	^ self
		confirmed: #reviveSucceeded
		attempt: anAttempt
		wearer: aWearer
		gadgetTier: tier
		combatMode: mode
		at: time
]

{ #category : 'accessing' }
CGReviveEvent >> factAt: name [
	name == #reviveAttempt ifTrue: [ ^ attempt ].
	name == #wearer ifTrue: [ ^ wearer ].
	name == #gadgetTier ifTrue: [ ^ gadgetTier ].
	name == #combatMode ifTrue: [ ^ combatMode ].
	^ super factAt: name
]

{ #category : 'initialization' }
CGReviveEvent >> initializeAttempt: anAttempt wearer: aWearer gadgetTier: tier combatMode: mode [
	attempt := anAttempt.
	wearer := aWearer.
	gadgetTier := tier.
	combatMode := mode.
	^ self
]
