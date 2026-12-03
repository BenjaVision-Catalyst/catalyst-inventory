Class {
	#name : 'CGTGTheTrapRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'movementSpeed'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'private' }
CGTGTheTrapRule >> addsMarkOn: anEvent state: state in: aBuild origin: aWeapon [
	(anEvent kind == #weaponCrosshairDwell and: [ anEvent source == aWeapon ])
		ifFalse: [ ^ false ].
	(aBuild includesEquippedWeapon: aWeapon) ifFalse: [ ^ false ].
	^ anEvent duration >= 1
		and: [ state markedEnemies size < 10 and: [ (state hasMarkOn: anEvent target) not ] ]
]

{ #category : 'private' }
CGTGTheTrapRule >> applicationsFor: anEvent to: someEnemies [
	| mode factor speed |
	someEnemies ifEmpty: [ ^ #() ].
	mode := anEvent factAt: #combatMode.
	(#(pve pvp) includes: mode)
		ifFalse: [ self error: 'The Trap needs the confirmed combat mode' ].
	factor := mode == #pve ifTrue: [ 1 / 2 ] ifFalse: [ 1 / 5 ].
	speed := CGStatContribution
			amplifier: factor
			to: movementSpeed
			scope: CGStatScope unrestricted.
	^ someEnemies
		flatCollect: [ :target | 
			{CGGameplayEffect
					applyStatus: #burn
					to: target
					forSeconds: 10.
				CGReplacingTimedStatEffect
					grant: {speed}
					to: target
					expiresAt: anEvent time + 10
					replacing: self} ]
]

{ #category : 'catalog' }
CGTGTheTrapRule >> catalogDependencies [
	^ {movementSpeed}
]

{ #category : 'private' }
CGTGTheTrapRule >> cooldownAfter: anEvent state: state in: aBuild origin: aWeapon [
	((aBuild includesEquippedWeapon: aWeapon)
		and: [ anEvent isWearerHeadshotDefeatIn: aBuild ]) ifFalse: [ ^ nil ].
	(state isCoolingAt: anEvent time)
		ifTrue: [ ^ state readyAt - 10 max: anEvent time ].
	(state hasMarkOn: anEvent defeatedEnemy) ifTrue: [ ^ anEvent time + 30 ].
	^ nil
]

{ #category : 'gameplay' }
CGTGTheTrapRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| state defeated effects cooldown |
	state := (aBuild ruleStateFor: self origin: aWeapon)
			ifNil: [ CGTGTrapState empty ].
	(self
		addsMarkOn: anEvent
		state: state
		in: aBuild
		origin: aWeapon)
		ifTrue: [ ^ {CGGameplayEffect
					kind: #markTrapTarget
					target: anEvent target
					value: nil} ].
	(anEvent kind == #encounterTick
		and: [ state readyAt notNil and: [ (state isCoolingAt: anEvent time) not ] ])
		ifTrue: [ ^ {CGGameplayEffect
					kind: #trapReady
					target: aWeapon
					value: nil} ].
	defeated := anEvent defeatedEnemy ifNil: [ ^ #() ].
	effects := OrderedCollection new.
	(state hasMarkOn: defeated)
		ifTrue: [ effects
				add: (CGGameplayEffect
						kind: #clearTrapTarget
						target: defeated
						value: nil) ].
	cooldown := self
			cooldownAfter: anEvent
			state: state
			in: aBuild
			origin: aWeapon.
	cooldown
		ifNotNil: [ effects
				add: (CGGameplayEffect
						kind: #trapReadyAtChanged
						target: aWeapon
						value: cooldown).
			(state isCoolingAt: anEvent time)
				ifFalse: [ effects
						addAll: (self
								applicationsFor: anEvent
								to: (state markedEnemies reject: [ :enemy | enemy == defeated ])) ] ].
	^ effects
]

{ #category : 'catalog' }
CGTGTheTrapRule >> movementSpeed: anAttribute [
	self requireCatalogDraft.
	movementSpeed := anAttribute
]

{ #category : 'gameplay' }
CGTGTheTrapRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aWeapon [
	| state defeated next cooldown |
	state := previous ifNil: [ CGTGTrapState empty ].
	(self
		addsMarkOn: anEvent
		state: state
		in: aBuild
		origin: aWeapon) ifTrue: [ ^ state marking: anEvent target ].
	(anEvent kind == #encounterTick
		and: [ state readyAt notNil and: [ (state isCoolingAt: anEvent time) not ] ])
		ifTrue: [ ^ (state readyAt: nil) asRuleState ].
	defeated := anEvent defeatedEnemy ifNil: [ ^ previous ].
	next := (state hasMarkOn: defeated)
			ifTrue: [ state removing: defeated ]
			ifFalse: [ state ].
	cooldown := self
			cooldownAfter: anEvent
			state: state
			in: aBuild
			origin: aWeapon.
	cooldown ifNotNil: [ next := next readyAt: cooldown ].
	^ next asRuleState
]

{ #category : 'testing' }
CGTGTheTrapRule >> receivesEventsWhileUnequipped [
	^ true
]
