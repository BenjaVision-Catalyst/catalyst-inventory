Class {
	#name : 'CGTGCrowdControlRule',
	#superclass : 'CGClassifiedSetRule',
	#instVars : [
		'criticalHitDamage',
		'targetRichEnvironment',
		'criticalMeasures'
	],
	#category : 'BVC-Gear-ThatGame-Classified-NegotiatorsDilemma',
	#package : 'BVC-Gear-ThatGame-Classified-NegotiatorsDilemma'
}

{ #category : 'catalog' }
CGTGCrowdControlRule >> catalogDependencies [
	^ {criticalHitDamage.
		targetRichEnvironment.
		criticalMeasures}
]

{ #category : 'initialization' }
CGTGCrowdControlRule >> criticalHitDamage: anAttribute [
	self requireCatalogDraft.
	criticalHitDamage := anAttribute
]

{ #category : 'balance' }
CGTGCrowdControlRule >> deathStackLimitInMode: aMode [
	^ aMode == #pvp ifTrue: [ 15 ] ifFalse: [ 10 ]
]

{ #category : 'gameplay' }
CGTGCrowdControlRule >> effectsFor: anEvent in: aBuild origin: anActivation [
	| mode previous active after effects target priorStacks stacks |
	mode := aBuild combatModeForEvent: anEvent.
	previous := aBuild ruleStateFor: self origin: anActivation.
	active := self
			stateBefore: anEvent
			from: previous
			mode: mode.
	after := self
			stateAfter: anEvent
			before: active
			mode: mode
			in: aBuild
			origin: anActivation.
	effects := OrderedCollection new.
	priorStacks := previous
			ifNil: [ 0 ]
			ifNotNil: [ :presentValue | presentValue stacks ].
	stacks := after ifNil: [ 0 ] ifNotNil: [ :presentValue | presentValue stacks ].
	priorStacks = stacks
		ifFalse: [ effects
				add: (CGGameplayEffect
						kind: #crowdControlDeathStacks
						target: anActivation itemSet
						value: stacks) ].
	((self endsCombat: anEvent)
		or: [ (self isEligibleCriticalHit: anEvent in: aBuild) not ])
		ifTrue: [ ^ effects ].
	target := anEvent target.
	effects
		addAll: (self
				sharedDamageFrom: anEvent
				markedIn: active
				mode: mode
				origin: anActivation).
	((after notNil and: [ after hasMarked: target ])
		and: [ active isNil or: [ (active hasMarked: target) not ] ])
		ifTrue: [ effects
				add: (CGGameplayEffect
						kind: #crowdControlMarked
						target: target
						value: (self markDurationInMode: mode)) ].
	^ effects
]

{ #category : 'testing' }
CGTGCrowdControlRule >> endsCombat: anEvent [
	^ anEvent kind == #combatEnded or: [ (anEvent factAt: #inCombat) == false ]
]

{ #category : 'testing' }
CGTGCrowdControlRule >> isEligibleCriticalHit: anEvent in: aBuild [
	^ anEvent hitEnemy
		and: [ (anEvent factAt: #critical) == true
				and: [ aBuild includesEquippedWeapon: anEvent source ] ]
]

{ #category : 'balance' }
CGTGCrowdControlRule >> markDurationInMode: aMode [
	^ aMode == #pvp ifTrue: [ 10 ] ifFalse: [ 20 ]
]

{ #category : 'balance' }
CGTGCrowdControlRule >> markLimitInMode: aMode origin: anActivation [
	(anActivation activeTalents identityIncludes: targetRichEnvironment)
		ifFalse: [ ^ 3 ].
	^ aMode == #pvp ifTrue: [ 4 ] ifFalse: [ 5 ]
]

{ #category : 'gameplay' }
CGTGCrowdControlRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anActivation [
	| mode |
	mode := aBuild combatModeForEvent: anEvent.
	^ self
		stateAfter: anEvent
		before: (self
				stateBefore: anEvent
				from: previous
				mode: mode)
		mode: mode
		in: aBuild
		origin: anActivation
]

{ #category : 'gameplay' }
CGTGCrowdControlRule >> sharedDamageFrom: anEvent markedIn: active mode: aMode origin: anActivation [
	| base targets distances nearby damage |
	(active notNil and: [ active hasMarked: anEvent target ]) ifFalse: [ ^ #() ].
	base := (anEvent factAt: #damage) ifNil: [ ^ #() ].
	base <= 0 ifTrue: [ ^ #() ].
	targets := active markedTargets reject: [ :target | target == anEvent target ].
	aMode == #pvp
		ifTrue: [ distances := (anEvent nearbyEnemiesOf: anEvent target) ifNil: [ #() ].
			nearby := ((distances select: [ :entry | entry value <= 12 ]) collect: #key)
					asIdentitySet.
			targets := targets select: [ :target | nearby includes: target ] ].
	damage := base * (self sharedFractionInMode: aMode origin: anActivation).
	^ targets
		collect: [ :target | 
			(CGGameplayEffect applyDamage: damage to: target)
				combatMode: aMode;
				yourself ]
]

{ #category : 'balance' }
CGTGCrowdControlRule >> sharedFractionInMode: aMode origin: anActivation [
	| upgraded |
	upgraded := anActivation activeTalents identityIncludes: criticalMeasures.
	^ aMode == #pvp
		ifTrue: [ upgraded ifTrue: [ 0.70 ] ifFalse: [ 0.35 ] ]
		ifFalse: [ upgraded ifTrue: [ 1.12 ] ifFalse: [ 0.60 ] ]
]

{ #category : 'calculating' }
CGTGCrowdControlRule >> statContributionsFor: aContext in: aBuild origin: anActivation [
	| state mode fraction |
	mode := aContext effectiveCombatMode.
	state := (aBuild ruleStateFor: self origin: anActivation) ifNil: [ ^ #() ].
	(state combatMode == mode and: [ state stacks > 0 ]) ifFalse: [ ^ #() ].
	fraction := state stacks * (mode == #pvp ifTrue: [ 0.02 ] ifFalse: [ 0.10 ]).
	^ {CGStatContribution
			flat: fraction
			to: criticalHitDamage
			scope: CGStatScope unrestricted}
]

{ #category : 'gameplay' }
CGTGCrowdControlRule >> stateAfter: anEvent before: active mode: aMode in: aBuild origin: anActivation [
	| state defeat marksNewTarget |
	(self endsCombat: anEvent) ifTrue: [ ^ nil ].
	defeat := anEvent defeatedEnemy.
	marksNewTarget := defeat isNil
			and: [ self isEligibleCriticalHit: anEvent in: aBuild ].
	state := active
			ifNil: [ marksNewTarget ifFalse: [ ^ nil ].
				CGTGCrowdControlState mode: aMode ]
			ifNotNil: [ active copy ].
	defeat
		ifNotNil: [ state recordDefeat: defeat maximumStacks: (self deathStackLimitInMode: aMode) ].
	marksNewTarget
		ifTrue: [ state
				mark: anEvent target
				until: anEvent time + (self markDurationInMode: aMode)
				upTo: (self markLimitInMode: aMode origin: anActivation) ].
	^ state isEmpty ifFalse: [ state ]
]

{ #category : 'gameplay' }
CGTGCrowdControlRule >> stateBefore: anEvent from: previous mode: aMode [
	| active |
	(previous notNil and: [ previous combatMode == aMode ]) ifFalse: [ ^ nil ].
	active := previous copy.
	active expireMarksAt: anEvent time.
	^ active
]

{ #category : 'initialization' }
CGTGCrowdControlRule >> targetRichEnvironment: aChestTalent criticalMeasures: aBackpackTalent [
	self requireCatalogDraft.
	targetRichEnvironment := aChestTalent.
	criticalMeasures := aBackpackTalent
]
