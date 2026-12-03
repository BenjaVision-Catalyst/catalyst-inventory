Class {
	#name : 'CGTGMosquitoEncounter',
	#superclass : 'Object',
	#instVars : [
		'stacksByEnemy',
		'lastTime',
		'mutationLock'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'private' }
CGTGMosquitoEncounter >> activeExpiriesOn: anEnemy at: aTime [
	^ (stacksByEnemy at: anEnemy ifAbsent: [ #() ])
		select: [ :expiry | expiry > aTime ]
]

{ #category : 'private' }
CGTGMosquitoEncounter >> advanceTo: aTime [
	stacksByEnemy keys
		do: [ :enemy | 
			| active |
			active := self activeExpiriesOn: enemy at: aTime.
			active
				ifEmpty: [ stacksByEnemy removeKey: enemy ]
				ifNotEmpty: [ stacksByEnemy at: enemy put: active ] ].
	lastTime := aTime
]

{ #category : 'confirmed gameplay' }
CGTGMosquitoEncounter >> confirmHitFrom: aWeapon agent: anAgent target: anEnemy facts: someFacts at: aTime in: anEncounter [
	^ mutationLock
		critical: [ | active event effects |
			self validateConfirmedTime: aTime.
			active := self activeExpiriesOn: anEnemy at: aTime.
			event := CGTGMosquitoHitEvent
					confirmedFrom: aWeapon
					agent: anAgent
					target: anEnemy
					at: aTime
					facts: someFacts
					pendingStacks: active size.
			effects := anEncounter receiveConfirmedEvent: event.
			self advanceTo: aTime.
			(effects
				anySatisfy: [ :effect | effect origin == aWeapon and: [ effect kind == #forceEnemyTarget ] ])
				ifTrue: [ stacksByEnemy removeAll ]
				ifFalse: [ (effects
						detect: [ :effect | effect origin == aWeapon and: [ effect kind == #addMosquitoStack ] ]
						ifNone: [ nil ])
						ifNotNil: [ :stack | stacksByEnemy at: anEnemy put: (active copyWith: stack value) ] ].
			CGGameplayOutcome event: event effects: effects ]
]

{ #category : 'initialization' }
CGTGMosquitoEncounter >> initialize [
	super initialize.
	stacksByEnemy := IdentityDictionary new.
	mutationLock := Semaphore forMutualExclusion
]

{ #category : 'confirmed gameplay' }
CGTGMosquitoEncounter >> receiveConfirmedDefeat: anEvent [
	| enemy |
	enemy := anEvent defeatedEnemy
			ifNil: [ self error: 'Expected a confirmed enemy defeat' ].
	mutationLock
		critical: [ self validateConfirmedTime: anEvent time.
			self advanceTo: anEvent time.
			stacksByEnemy removeKey: enemy ifAbsent: [  ] ]
]

{ #category : 'accessing' }
CGTGMosquitoEncounter >> stackCountOn: anEnemy at: aTime [
	^ mutationLock
		critical: [ self validateConfirmedTime: aTime.
			self advanceTo: aTime.
			(self activeExpiriesOn: anEnemy at: aTime) size ]
]

{ #category : 'private' }
CGTGMosquitoEncounter >> validateConfirmedTime: aTime [
	CGGameplayEvent validateTime: aTime.
	(lastTime notNil and: [ aTime < lastTime ])
		ifTrue: [ self error: 'Shared Mosquito stacks need confirmed encounter order' ]
]
