Class {
	#name : 'CGTGThrottleControlRule',
	#superclass : 'CGClassifiedSetRule',
	#instVars : [
		'weaponHandling',
		'criticalHitDamage',
		'sustainability',
		'snowball'
	],
	#category : 'BVC-Gear-ThatGame-Classified-TippingScales',
	#package : 'BVC-Gear-ThatGame-Classified-TippingScales'
}

{ #category : 'balance' }
CGTGThrottleControlRule >> capIn: aMode origin: anActivation [
	| upgraded |
	upgraded := anActivation activeTalents identityIncludes: sustainability.
	^ aMode == #pvp
		ifTrue: [ upgraded ifTrue: [ 60 ] ifFalse: [ 40 ] ]
		ifFalse: [ upgraded ifTrue: [ 75 ] ifFalse: [ 50 ] ]
]

{ #category : 'catalog' }
CGTGThrottleControlRule >> catalogDependencies [
	^ {weaponHandling.
		criticalHitDamage.
		sustainability.
		snowball}
]

{ #category : 'balance' }
CGTGThrottleControlRule >> criticalDamagePerStackIn: aMode origin: anActivation [
	| upgraded |
	upgraded := anActivation activeTalents identityIncludes: snowball.
	^ aMode == #pvp
		ifTrue: [ upgraded ifTrue: [ 0.03 ] ifFalse: [ 0.02 ] ]
		ifFalse: [ upgraded ifTrue: [ 0.08 ] ifFalse: [ 0.05 ] ]
]

{ #category : 'gameplay' }
CGTGThrottleControlRule >> effectsFor: anEvent in: aBuild origin: anActivation [
	| previous after previousCount count |
	previous := aBuild ruleStateFor: self origin: anActivation.
	after := self
			nextStateAfter: anEvent
			state: previous
			in: aBuild
			origin: anActivation.
	previousCount := previous
			ifNil: [ 0 ]
			ifNotNil: [ :presentValue | presentValue count ].
	count := after ifNil: [ 0 ] ifNotNil: [ :presentValue | presentValue count ].
	^ count = previousCount
		ifTrue: [ #() ]
		ifFalse: [ {CGGameplayEffect
					kind: #throttleControlStacks
					target: anActivation itemSet
					value: count} ]
]

{ #category : 'gameplay' }
CGTGThrottleControlRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anActivation [
	| mode state cap |
	mode := aBuild combatModeForEvent: anEvent.
	state := (previous notNil and: [ previous combatMode == mode ])
			ifTrue: [ previous copy ]
			ifFalse: [ CGTGThrottleControlState mode: mode ].
	cap := self capIn: mode origin: anActivation.
	state advanceTo: anEvent time cappedAt: cap.
	self
		observeSuppression: anEvent
		inMode: mode
		on: state.
	(anEvent kind == #weaponShot
		and: [ aBuild includesEquippedWeapon: anEvent source ])
		ifTrue: [ state recordShotAt: anEvent time cappedAt: cap ].
	^ state isEmpty ifFalse: [ state ]
]

{ #category : 'gameplay' }
CGTGThrottleControlRule >> observeSuppression: anEvent inMode: aMode on: aState [
	| enemy |
	enemy := anEvent target.
	(anEvent kind == #enemySuppressed
		and: [ enemy notNil
				and: [ aMode == #pve or: [ (anEvent factAt: #targetIsAgent) == false ] ] ])
		ifTrue: [ aState suppress: enemy ].
	(anEvent kind == #enemySuppressionEnded or: [ anEvent defeatedEnemy notNil ])
		ifTrue: [ aState
				endSuppressionOf: (anEvent defeatedEnemy ifNil: [ enemy ])
				at: anEvent time ].
	anEvent kind == #combatEnded
		ifTrue: [ aState endAllSuppressionAt: anEvent time ]
]

{ #category : 'calculating' }
CGTGThrottleControlRule >> statContributionsFor: aContext in: aBuild origin: anActivation [
	| state snapshot mode count handling damage |
	(aBuild includesEquippedWeapon: aContext sourceItem) ifFalse: [ ^ #() ].
	mode := aContext effectiveCombatMode.
	state := (aBuild ruleStateFor: self origin: anActivation) ifNil: [ ^ #() ].
	state combatMode == mode ifFalse: [ ^ #() ].
	snapshot := state copy.
	snapshot
		advanceTo: aBuild confirmedServerTime
		cappedAt: (self capIn: mode origin: anActivation).
	count := snapshot count.
	count = 0 ifTrue: [ ^ #() ].
	handling := count * (mode == #pvp ifTrue: [ 0.006 ] ifFalse: [ 0.005 ]).
	damage := count * (self criticalDamagePerStackIn: mode origin: anActivation).
	^ {CGStatContribution
			flat: handling
			to: weaponHandling
			scope: CGStatScope unrestricted.
		CGStatContribution
			flat: damage
			to: criticalHitDamage
			scope: CGStatScope unrestricted}
]

{ #category : 'initialization' }
CGTGThrottleControlRule >> sustainability: aChestTalent snowball: aBackpackTalent [
	self requireCatalogDraft.
	sustainability := aChestTalent.
	snowball := aBackpackTalent
]

{ #category : 'initialization' }
CGTGThrottleControlRule >> weaponHandling: handling criticalHitDamage: damage [
	self requireCatalogDraft.
	weaponHandling := handling.
	criticalHitDamage := damage
]
