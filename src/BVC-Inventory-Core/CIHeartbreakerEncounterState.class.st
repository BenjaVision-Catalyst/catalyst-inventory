Class {
	#name : 'CIHeartbreakerEncounterState',
	#superclass : 'Object',
	#instVars : [
		'activation',
		'stacks',
		'expiresAt',
		'currentTime'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIHeartbreakerEncounterState class >> forActivation: anActivation [
	^ self new initializeFromActivation: anActivation
]

{ #category : 'combat' }
CIHeartbreakerEncounterState >> advanceTo: seconds [
	seconds < currentTime ifTrue: [ self error: 'Events must be in time order' ].
	currentTime := seconds.
	(expiresAt notNil and: [ seconds >= expiresAt ])
		ifTrue: [ stacks := 0.
			expiresAt := nil ]
]

{ #category : 'combat' }
CIHeartbreakerEncounterState >> bonusArmorFraction [
	stacks = 0 ifTrue: [ ^ 0 ].
	^ stacks * (activation effectiveSetParameters at: #bonusArmorPerStack)
]

{ #category : 'descriptions' }
CIHeartbreakerEncounterState >> bonusArmorFractionDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #bonusArmorFraction;
		label: 'Bonus armor fraction';
		priority: 12;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIHeartbreakerEncounterState >> expiresAt [
	^ expiresAt
]

{ #category : 'descriptions' }
CIHeartbreakerEncounterState >> expiresAtDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #expiresAt;
		label: 'Expiry time (seconds)';
		priority: 11;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CIHeartbreakerEncounterState >> initializeFromActivation: anActivation [
	anActivation family id = 'heartbreaker'
		ifFalse: [ self error: 'Expected a Heartbreaker activation' ].
	activation := anActivation.
	stacks := 0.
	currentTime := 0.
	^ self
]

{ #category : 'combat' }
CIHeartbreakerEncounterState >> pulseDurationOnHeadshot [
	^ activation effectiveSetParameters
		ifNil: [ 0 ]
		ifNotNil: [ :parameters | parameters at: #pulseSeconds ]
]

{ #category : 'combat' }
CIHeartbreakerEncounterState >> recordDecayTickAt: seconds [
	self advanceTo: seconds.
	stacks = 0 ifTrue: [ ^ 0 ].
	stacks := stacks - (activation effectiveSetParameters at: #decayPerSecond)
			max: 0.
	^ stacks
]

{ #category : 'combat' }
CIHeartbreakerEncounterState >> recordWeaponHitAgainstPulsed: pulsed at: seconds [
	| parameters |
	self advanceTo: seconds.
	parameters := activation effectiveSetParameters.
	(pulsed and: [ parameters notNil ])
		ifTrue: [ stacks := stacks + 1 min: (parameters at: #maxStacks).
			expiresAt := seconds + (parameters at: #stackDurationSeconds) ].
	^ stacks
]

{ #category : 'accessing' }
CIHeartbreakerEncounterState >> stacks [
	^ stacks
]

{ #category : 'descriptions' }
CIHeartbreakerEncounterState >> stacksDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #stacks;
		label: 'Stacks';
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'combat' }
CIHeartbreakerEncounterState >> weaponDamageMultiplierAgainstPulsed: pulsed [
	(pulsed and: [ stacks > 0 ]) ifFalse: [ ^ 1 ].
	^ 1 + (stacks * (activation effectiveSetParameters at: #weaponDamagePerStack))
]
