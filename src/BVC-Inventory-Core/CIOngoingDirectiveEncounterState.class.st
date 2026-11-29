Class {
	#name : 'CIOngoingDirectiveEncounterState',
	#superclass : 'Object',
	#instVars : [
		'parameters',
		'marks',
		'currentTime'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIOngoingDirectiveEncounterState class >> forActivation: activation [
	^ self new initializeFromActivation: activation
]

{ #category : 'combat' }
CIOngoingDirectiveEncounterState >> advanceTo: seconds [
	seconds < currentTime ifTrue: [ self error: 'Events must be in time order' ].
	currentTime := seconds.
	marks := marks select: [ :expiry | expiry > seconds ]
]

{ #category : 'combat' }
CIOngoingDirectiveEncounterState >> hollowPointAmmoOnMarkedKillOf: enemy at: seconds [
	self advanceTo: seconds.
	marks removeKey: enemy ifAbsent: [ ^ Dictionary new ].
	^ {#wearerMagazineFraction -> (parameters at: #wearerMagazineFraction).
		#partyMagazineFraction -> (parameters at: #partyMagazineFraction).
		#wearerDamageMultiplier -> (parameters at: #wearerAmmoDamageMultiplier).
		#partyDamageMultiplier -> (parameters at: #partyAmmoDamageMultiplier).
		#onHitStatus -> #bleed} asDictionary
]

{ #category : 'initialization' }
CIOngoingDirectiveEncounterState >> initializeFromActivation: activation [
	activation family id = 'ongoingDirective'
		ifFalse: [ self error: 'Expected an Ongoing Directive activation' ].
	parameters := activation effectiveSetParameters.
	marks := Dictionary new.
	currentTime := 0.
	^ self
]

{ #category : 'accessing' }
CIOngoingDirectiveEncounterState >> markedEnemyCount [
	^ marks size
]

{ #category : 'descriptions' }
CIOngoingDirectiveEncounterState >> markedEnemyCountDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #markedEnemyCount;
		label: 'Marked enemies';
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'combat' }
CIOngoingDirectiveEncounterState >> recordShotOn: enemy statusAffected: affected at: seconds [
	self advanceTo: seconds.
	(parameters notNil and: [ affected ]) ifFalse: [ ^ false ].
	marks
		at: enemy
		ifAbsentPut: [ seconds + (parameters at: #markDurationSeconds) ].
	^ true
]

{ #category : 'combat' }
CIOngoingDirectiveEncounterState >> wearerBleedModifiers [
	parameters ifNil: [ ^ Dictionary new ].
	^ {#durationMultiplier
			-> (parameters at: #bleedDurationMultiplier ifAbsent: [ 1 ]).
		#damageMultiplier -> (parameters at: #bleedDamageMultiplier ifAbsent: [ 1 ])}
		asDictionary
]
