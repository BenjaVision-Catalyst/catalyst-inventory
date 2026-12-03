"
A confirmed status application by this build, before Gear adjusts its damage and duration.
"
Class {
	#name : 'CGStatusAppliedEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'status',
		'wearer',
		'inCombat',
		'targetIsEnemy',
		'combatMode',
		'armorSnapshot',
		'alliedDistances',
		'statusDuration',
		'nearbyStatusEnemies',
		'concussionGrenadeDamage',
		'procObservation'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGStatusAppliedEvent class >> confirmed: aStatus from: anActor target: anEnemy armor: anArmorSnapshot allyDistances: someDistances combatMode: aMode at: aTime cause: anEffect [
	^ (self
		confirmed: aStatus
		from: anActor
		target: anEnemy
		enemy: true
		combatMode: aMode
		at: aTime
		cause: anEffect) initializeArmor: anArmorSnapshot allyDistances: someDistances
]

{ #category : 'instance creation' }
CGStatusAppliedEvent class >> confirmed: aStatus from: anActor target: aTarget at: aTime [
	^ self
		confirmed: aStatus
		from: anActor
		target: aTarget
		at: aTime
		cause: nil
]

{ #category : 'instance creation' }
CGStatusAppliedEvent class >> confirmed: aStatus from: anActor target: aTarget at: aTime cause: anEffect [
	(aStatus isSymbol and: [ anActor notNil and: [ aTarget notNil ] ])
		ifFalse: [ self error: 'A confirmed status needs a status, an applier and a target' ].
	(anEffect notNil and: [ anEffect value ~= aStatus ])
		ifTrue: [ self error: 'Confirmed status differs from the issued status' ].
	^ (self
		confirmed: #statusApplied
		source: anActor
		target: aTarget
		at: aTime
		cause: anEffect) initializeStatus: aStatus
]

{ #category : 'instance creation' }
CGStatusAppliedEvent class >> confirmed: aStatus from: anActor target: aTarget at: aTime wearer: theWearer inCombat: aBoolean cause: anEffect [
	^ (self
		confirmed: aStatus
		from: anActor
		target: aTarget
		at: aTime
		cause: anEffect) initializeWearer: theWearer inCombat: aBoolean
]

{ #category : 'instance creation' }
CGStatusAppliedEvent class >> confirmed: aStatus from: anActor target: anEnemy duration: seconds nearbyEnemies: someDistances armor: anArmorSnapshot allyDistances: allyDistances combatMode: aMode at: aTime cause: anEffect [
	^ (self
		confirmed: aStatus
		from: anActor
		target: anEnemy
		duration: seconds
		nearbyEnemies: someDistances
		combatMode: aMode
		at: aTime
		cause: anEffect) initializeArmor: anArmorSnapshot allyDistances: allyDistances
]

{ #category : 'instance creation' }
CGStatusAppliedEvent class >> confirmed: aStatus from: anActor target: anEnemy duration: seconds nearbyEnemies: someDistances combatMode: aMode at: aTime cause: anEffect [
	^ (self
		confirmed: aStatus
		from: anActor
		target: anEnemy
		enemy: true
		combatMode: aMode
		at: aTime
		cause: anEffect)
		initializeStatusDuration: seconds
		nearbyEnemies: someDistances
]

{ #category : 'instance creation' }
CGStatusAppliedEvent class >> confirmed: aStatus from: anActor target: aTarget enemy: isEnemy combatMode: aMode at: aTime cause: anEffect [
	^ (self
		confirmed: aStatus
		from: anActor
		target: aTarget
		at: aTime
		cause: anEffect) initializeEnemy: isEnemy combatMode: aMode
]

{ #category : 'instance creation' }
CGStatusAppliedEvent class >> confirmed: aStatus from: anActor target: anEnemy wearer: theWearer concussionGrenadeDamage: aDamage combatMode: aMode at: aTime cause: anEffect [
	^ (self
		confirmed: aStatus
		from: anActor
		target: anEnemy
		enemy: true
		combatMode: aMode
		at: aTime
		cause: anEffect) initializeWearer: theWearer concussionGrenadeDamage: aDamage
]

{ #category : 'confirmation' }
CGStatusAppliedEvent >> confirmationTarget [
	^ self target
]

{ #category : 'facts' }
CGStatusAppliedEvent >> factAt: aName [
	aName == #procObservation ifTrue: [ ^ procObservation ].
	aName == #status ifTrue: [ ^ status ].
	aName == #concussionGrenadeDamage ifTrue: [ ^ concussionGrenadeDamage ].
	aName == #wearer ifTrue: [ ^ wearer ].
	aName == #inCombat ifTrue: [ ^ inCombat ].
	aName == #targetIsEnemy ifTrue: [ ^ targetIsEnemy ].
	aName == #combatMode ifTrue: [ ^ combatMode ].
	aName == #wearerArmor ifTrue: [ ^ armorSnapshot ].
	aName == #alliedDistances
		ifTrue: [ ^ alliedDistances
				ifNotNil: [ alliedDistances collect: [ :entry | entry key -> entry value ] ] ].
	aName == #statusDuration ifTrue: [ ^ statusDuration ].
	aName == #nearbyEnemies
		ifTrue: [ ^ nearbyStatusEnemies
				ifNotNil: [ nearbyStatusEnemies collect: [ :entry | entry key -> entry value ] ] ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGStatusAppliedEvent >> initializeArmor: anArmorSnapshot allyDistances: someDistances [
	anArmorSnapshot class == CGArmorSnapshot
		ifFalse: [ self error: 'Expected the status applier’s confirmed armor' ].
	armorSnapshot := anArmorSnapshot.
	alliedDistances := CGNearbyEnemies validatedDistances: someDistances.
	^ self
]

{ #category : 'initialization' }
CGStatusAppliedEvent >> initializeEnemy: isEnemy combatMode: aMode [
	(#(true false) includes: isEnemy)
		ifFalse: [ self error: 'Expected the target relationship' ].
	(#(pve pvp) includes: aMode)
		ifFalse: [ self error: 'Expected PvE or PvP for a confirmed status' ].
	targetIsEnemy := isEnemy.
	combatMode := aMode.
	^ self
]

{ #category : 'initialization' }
CGStatusAppliedEvent >> initializeProcObservation: anObservation [
	procObservation := anObservation
]

{ #category : 'initialization' }
CGStatusAppliedEvent >> initializeStatus: aStatus [
	status := aStatus.
	^ self
]

{ #category : 'initialization' }
CGStatusAppliedEvent >> initializeStatusDuration: seconds [
	seconds
		ifNotNil: [ CGAttributeValue validateMagnitude: seconds.
			seconds <= 0
				ifTrue: [ self error: 'Expected a positive confirmed status duration' ] ].
	statusDuration := seconds
]

{ #category : 'initialization' }
CGStatusAppliedEvent >> initializeStatusDuration: seconds nearbyEnemies: someDistances [
	self initializeStatusDuration: seconds.
	nearbyStatusEnemies := CGNearbyEnemies validatedDistances: someDistances.
	^ self
]

{ #category : 'initialization' }
CGStatusAppliedEvent >> initializeWearer: anActor concussionGrenadeDamage: aDamage [
	(anActor isNil or: [ wearer notNil ])
		ifTrue: [ self error: 'Expected the wearer' ].
	CGAttributeValue validateMagnitude: aDamage.
	aDamage < 0
		ifTrue: [ self error: 'Concussion Grenade damage must be nonnegative' ].
	wearer := anActor.
	concussionGrenadeDamage := aDamage.
	^ self
]

{ #category : 'initialization' }
CGStatusAppliedEvent >> initializeWearer: anActor inCombat: aBoolean [
	(wearer isNil and: [ anActor notNil and: [ #(true false) includes: aBoolean ] ])
		ifFalse: [ self error: 'Expected the wearer and confirmed combat state' ].
	wearer := anActor.
	inCombat := aBoolean.
	^ self
]

{ #category : 'instance creation' }
CGStatusAppliedEvent >> withConfirmedDuration: seconds [
	^ self copy initializeStatusDuration: seconds
]

{ #category : 'instance creation' }
CGStatusAppliedEvent >> withProcObservation: anObservation [
	^ self copy initializeProcObservation: anObservation
]
