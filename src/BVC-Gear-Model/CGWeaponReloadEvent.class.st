"
A confirmed weapon reload and the number of rounds present before it.
"
Class {
	#name : 'CGWeaponReloadEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'roundsBeforeReload',
		'magazineCapacity',
		'roundsAfterReload',
		'reloadFacts'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGWeaponReloadEvent class >> confirmedFrom: aWeapon at: aTime facts: someFacts [
	^ self
		confirmedFrom: aWeapon
		at: aTime
		facts: someFacts
		cause: nil
]

{ #category : 'instance creation' }
CGWeaponReloadEvent class >> confirmedFrom: aWeapon at: aTime facts: someFacts cause: anEffect [
	^ (self
		confirmed: #weaponReloaded
		source: aWeapon
		target: nil
		at: aTime
		cause: anEffect) initializeFacts: someFacts
]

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
CGWeaponReloadEvent class >> confirmedFrom: aWeapon magazineCapacity: capacity roundsBeforeReload: before roundsAfterReload: after at: aTime [
	(capacity notNil and: [ after notNil ])
		ifFalse: [ self error: 'A completed reload needs capacity and a final round count' ].
	^ (self
		confirmed: #weaponReloaded
		source: aWeapon
		target: nil
		at: aTime)
		initializeRoundsBeforeReload: before
		magazineCapacity: capacity
		roundsAfterReload: after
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
	| value |
	aName == #magazineCapacity ifTrue: [ ^ magazineCapacity ].
	aName == #roundsAfterReload ifTrue: [ ^ roundsAfterReload ].
	aName == #roundsBeforeReload ifTrue: [ ^ roundsBeforeReload ].
	value := reloadFacts ifNotNil: [ reloadFacts at: aName ifAbsent: [ nil ] ].
	(aName == #nearbyEnemies and: [ value notNil ])
		ifTrue: [ ^ value collect: [ :entry | entry key -> entry value ] ].
	^ value
]

{ #category : 'initialization' }
CGWeaponReloadEvent >> initializeFacts: someFacts [
	| facts |
	reloadFacts
		ifNotNil: [ self error: 'A confirmed reload already has its facts' ].
	facts := Dictionary new.
	someFacts
		do: [ :entry | 
			| name value |
			name := entry key.
			(facts includesKey: name) ifTrue: [ self error: 'Duplicate reload fact' ].
			value := self validatedReloadFact: name value: entry value.
			facts at: name put: value ].
	self
		initializeRoundsBeforeReload: (facts at: #roundsBeforeReload ifAbsent: [ nil ])
		magazineCapacity: (facts at: #magazineCapacity ifAbsent: [ nil ])
		roundsAfterReload: (facts at: #roundsAfterReload ifAbsent: [ nil ]).
	reloadFacts := facts.
	^ self
]

{ #category : 'initialization' }
CGWeaponReloadEvent >> initializeRoundsBeforeReload: rounds [
	^ self initializeRoundsBeforeReload: rounds magazineCapacity: nil
]

{ #category : 'initialization' }
CGWeaponReloadEvent >> initializeRoundsBeforeReload: rounds magazineCapacity: capacity [
	^ self
		initializeRoundsBeforeReload: rounds
		magazineCapacity: capacity
		roundsAfterReload: nil
]

{ #category : 'initialization' }
CGWeaponReloadEvent >> initializeRoundsBeforeReload: before magazineCapacity: capacity roundsAfterReload: after [
	roundsBeforeReload
		ifNotNil: [ self error: 'A confirmed reload already has its facts' ].
	(before isInteger and: [ before >= 0 ])
		ifFalse: [ self error: 'A confirmed reload needs a nonnegative round count' ].
	(capacity isNil
		or: [ capacity isInteger and: [ capacity > 0 and: [ before <= capacity ] ] ])
		ifFalse: [ self
				error: 'A confirmed reload needs a positive magazine capacity that covers its round count' ].
	(after isNil
		or: [ capacity notNil
				and: [ after isInteger and: [ after between: 0 and: capacity ] ] ])
		ifFalse: [ self error: 'The final round count must be within magazine capacity' ].
	roundsBeforeReload := before.
	magazineCapacity := capacity.
	roundsAfterReload := after.
	^ self
]

{ #category : 'weapon events' }
CGWeaponReloadEvent >> isMagazineLoad [
	^ roundsAfterReload isNil or: [ roundsAfterReload > roundsBeforeReload ]
]

{ #category : 'initialization' }
CGWeaponReloadEvent >> validatedReloadFact: aName value: aValue [
	(#(roundsBeforeReload magazineCapacity roundsAfterReload) includes: aName)
		ifTrue: [ ^ aValue ].
	aName == #nearbyEnemies
		ifTrue: [ ^ CGNearbyEnemies validatedDistances: aValue ].
	aName == #targetSample
		ifTrue: [ CGWeaponTargetScanEvent validateTargetSample: aValue.
			^ aValue ].
	aName == #wearer
		ifTrue: [ aValue ifNil: [ self error: 'Expected the wearer on reload' ].
			^ aValue ].
	((#(viaParkour inCombat) includes: aName)
		and: [ #(true false) includes: aValue ]) ifTrue: [ ^ aValue ].
	self error: 'Invalid confirmed reload fact'
]
