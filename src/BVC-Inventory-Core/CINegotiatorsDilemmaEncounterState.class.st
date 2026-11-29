Class {
	#name : 'CINegotiatorsDilemmaEncounterState',
	#superclass : 'Object',
	#instVars : [
		'parameters',
		'marks',
		'stacks',
		'currentTime'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CINegotiatorsDilemmaEncounterState class >> forActivation: activation [
	^ self new initializeFromActivation: activation
]

{ #category : 'combat' }
CINegotiatorsDilemmaEncounterState >> advanceTo: seconds [
	seconds < currentTime ifTrue: [ self error: 'Events must be in time order' ].
	currentTime := seconds.
	marks := marks select: [ :expiry | expiry > seconds ]
]

{ #category : 'accessing' }
CINegotiatorsDilemmaEncounterState >> criticalHitDamageBonus [
	^ parameters
		ifNil: [ 0 ]
		ifNotNil: [ stacks * (parameters at: #criticalHitDamagePerMarkedDeath) ]
]

{ #category : 'descriptions' }
CINegotiatorsDilemmaEncounterState >> criticalHitDamageBonusDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #criticalHitDamageBonus;
		label: 'Critical hit damage bonus';
		priority: 11;
		beReadOnly;
		yourself
]

{ #category : 'combat' }
CINegotiatorsDilemmaEncounterState >> damageTransferredFromCriticalHitOn: enemy damageDealt: damage at: seconds [
	self advanceTo: seconds.
	(marks includesKey: enemy) ifFalse: [ ^ Dictionary new ].
	^ ((marks keys reject: [ :target | target = enemy ])
		collect: [ :target | target -> (damage * (parameters at: #damageTransferFraction)) ])
		asDictionary
]

{ #category : 'combat' }
CINegotiatorsDilemmaEncounterState >> endCombat [
	marks removeAll.
	stacks := 0
]

{ #category : 'initialization' }
CINegotiatorsDilemmaEncounterState >> initializeFromActivation: activation [
	activation family id = 'negotiatorsDilemma'
		ifFalse: [ self error: 'Expected a Negotiator''s Dilemma activation' ].
	parameters := activation effectiveSetParameters.
	marks := Dictionary new.
	stacks := 0.
	currentTime := 0.
	^ self
]

{ #category : 'combat' }
CINegotiatorsDilemmaEncounterState >> markOnCriticalHit: enemy at: seconds [
	self advanceTo: seconds.
	parameters ifNil: [ ^ false ].
	(marks includesKey: enemy) ifTrue: [ ^ true ].
	marks size >= (parameters at: #maxMarks) ifTrue: [ ^ false ].
	marks at: enemy put: seconds + (parameters at: #markDurationSeconds).
	^ true
]

{ #category : 'accessing' }
CINegotiatorsDilemmaEncounterState >> markedEnemyCount [
	^ marks size
]

{ #category : 'descriptions' }
CINegotiatorsDilemmaEncounterState >> markedEnemyCountDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #markedEnemyCount;
		label: 'Marked enemies';
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'combat' }
CINegotiatorsDilemmaEncounterState >> recordEnemyDeath: enemy at: seconds [
	self advanceTo: seconds.
	marks removeKey: enemy ifAbsent: [ ^ stacks ].
	stacks := stacks + 1 min: (parameters at: #maxDeathStacks).
	^ stacks
]
