Class {
	#name : 'CGTGStoicRule',
	#superclass : 'CGClassifiedSetRule',
	#instVars : [
		'damageTaken',
		'decoyType',
		'deceit',
		'polyethylenePlating'
	],
	#category : 'BVC-Gear-ThatGame-Classified-Aegis',
	#package : 'BVC-Gear-ThatGame-Classified-Aegis'
}

{ #category : 'catalog support' }
CGTGStoicRule >> catalogDependencies [
	^ {damageTaken.
		decoyType.
		deceit.
		polyethylenePlating}
]

{ #category : 'initialization' }
CGTGStoicRule >> damageTaken: anAttribute [
	damageTaken := anAttribute
]

{ #category : 'initialization' }
CGTGStoicRule >> decoyType: aType chestTalent: aChestTalent backpackTalent: aBackpackTalent [
	decoyType := aType.
	deceit := aChestTalent.
	polyethylenePlating := aBackpackTalent
]

{ #category : 'gameplay' }
CGTGStoicRule >> effectsFor: anEvent in: aBuild origin: anActivation [
	| observation mode |
	mode := aBuild combatModeForEvent: anEvent.
	observation := anEvent kind == #threatObserved
			ifTrue: [ anEvent ]
			ifFalse: [ mode == aBuild confirmedCombatMode ifTrue: [ ^ #() ].
				aBuild ruleStateFor: self origin: anActivation ].
	observation ifNil: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #stoicResistanceChanged
			target: observation source
			value: (self
					resistanceFor: observation
					mode: mode
					in: aBuild
					origin: anActivation)}
]

{ #category : 'gameplay' }
CGTGStoicRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anActivation [
	^ anEvent kind == #threatObserved ifTrue: [ anEvent ] ifFalse: [ previous ]
]

{ #category : 'private' }
CGTGStoicRule >> rateIn: aMode upgraded: upgraded [
	aMode == #pvp ifTrue: [ ^ upgraded ifTrue: [ 0.07 ] ifFalse: [ 0.05 ] ].
	^ upgraded ifTrue: [ 0.05 ] ifFalse: [ 0.04 ]
]

{ #category : 'private' }
CGTGStoicRule >> resistanceFor: observation mode: aMode in: aBuild origin: anActivation [
	| actors upgrades carriedDecoy rate groupFactor |
	upgrades := anActivation activeUpgrades collect: #talent.
	actors := (observation
			factAt: (aMode == #pvp
					ifTrue: [ #enemiesFiringAtWearer ]
					ifFalse: [ #enemiesTargetingWearer ])) asIdentitySet.
	carriedDecoy := observation factAt: #targetedDecoy.
	((upgrades identityIncludes: deceit)
		and: [ carriedDecoy notNil
				and: [ carriedDecoy type == decoyType
						and: [ (aBuild includesEquippedGadget: carriedDecoy)
								and: [ aBuild isGadgetDeployed: carriedDecoy ] ] ] ])
		ifTrue: [ actors addAll: (observation factAt: #enemiesTargetingDecoy) ].
	rate := self
			rateIn: aMode
			upgraded: (upgrades identityIncludes: polyethylenePlating).
	groupFactor := ('1.' , (observation factAt: #groupAgentCount) printString)
			asNumber.
	^ 1 min: actors size * rate * groupFactor
]

{ #category : 'gameplay' }
CGTGStoicRule >> statContributionsFor: aContext in: aBuild origin: anActivation [
	| observation reduction |
	observation := (aBuild ruleStateFor: self origin: anActivation)
			ifNil: [ ^ #() ].
	(aContext recipient notNil and: [ aContext recipient ~~ observation source ])
		ifTrue: [ ^ #() ].
	reduction := self
			resistanceFor: observation
			mode: aContext effectiveCombatMode
			in: aBuild
			origin: anActivation.
	reduction = 0 ifTrue: [ ^ #() ].
	^ {CGStatContribution
			amplifier: 1 - reduction
			to: damageTaken
			scope: CGStatScope unrestricted}
]
