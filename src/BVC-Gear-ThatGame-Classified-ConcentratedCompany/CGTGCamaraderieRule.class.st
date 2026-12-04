Class {
	#name : 'CGTGCamaraderieRule',
	#superclass : 'CGClassifiedSetRule',
	#instVars : [
		'weaponDamage',
		'criticalHitDamage',
		'damageGroup',
		'chestTalent',
		'backpackTalent'
	],
	#category : 'BVC-Gear-ThatGame-Classified-ConcentratedCompany',
	#package : 'BVC-Gear-ThatGame-Classified-ConcentratedCompany'
}

{ #category : 'catalog support' }
CGTGCamaraderieRule >> catalogDependencies [
	^ {weaponDamage.
		damageGroup.
		criticalHitDamage.
		chestTalent.
		backpackTalent}
]

{ #category : 'initialization' }
CGTGCamaraderieRule >> chestTalent: aChestTalent backpackTalent: aBackpackTalent [
	chestTalent := aChestTalent.
	backpackTalent := aBackpackTalent
]

{ #category : 'private' }
CGTGCamaraderieRule >> decaySecondsInMode: aMode [
	^ aMode == #pvp ifTrue: [ 8 ] ifFalse: [ 10 ]
]

{ #category : 'gameplay' }
CGTGCamaraderieRule >> effectsFor: anEvent in: aBuild origin: anActivation [
	| previous state oldMarks newMarks effects oldStacks newStacks |
	previous := aBuild ruleStateFor: self origin: anActivation.
	state := self
			nextStateAfter: anEvent
			state: previous
			in: aBuild
			origin: anActivation.
	oldMarks := previous
			ifNil: [ #() ]
			ifNotNil: [ :presentValue | presentValue marks ].
	newMarks := state
			ifNil: [ #() ]
			ifNotNil: [ :presentValue | presentValue marks ].
	effects := OrderedCollection new.
	oldMarks
		do: [ :mark | 
			(state ifNotNil: [ state markOn: mark key ]) = mark
				ifFalse: [ effects
						add: (CGGameplayEffect
								kind: #camaraderieMarkCleared
								target: mark key
								value: nil) ] ].
	newMarks
		do: [ :mark | 
			(previous ifNotNil: [ previous markOn: mark key ]) = mark
				ifFalse: [ effects
						add: ((CGGameplayEffect
								kind: #camaraderieMarked
								target: mark key
								value: nil)
								initializeDurationSeconds: mark value - anEvent time;
								yourself) ] ].
	oldStacks := previous
			ifNil: [ 0 ]
			ifNotNil: [ :presentValue | presentValue stacks ].
	newStacks := state
			ifNil: [ 0 ]
			ifNotNil: [ :presentValue | presentValue stacks ].
	oldStacks = newStacks
		ifFalse: [ effects
				add: (CGGameplayEffect
						kind: #camaraderieStacksChanged
						target: anActivation itemSet
						value: newStacks) ].
	^ effects
]

{ #category : 'private' }
CGTGCamaraderieRule >> markLimitInMode: aMode in: anActivation [
	| upgraded |
	upgraded := anActivation activeTalents identityIncludes: chestTalent.
	^ aMode == #pvp
		ifTrue: [ upgraded ifTrue: [ 4 ] ifFalse: [ 2 ] ]
		ifFalse: [ upgraded ifTrue: [ 8 ] ifFalse: [ 4 ] ]
]

{ #category : 'private' }
CGTGCamaraderieRule >> markSecondsInMode: aMode [
	^ aMode == #pvp ifTrue: [ 8 ] ifFalse: [ 10 ]
]

{ #category : 'gameplay' }
CGTGCamaraderieRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anActivation [
	| mode state markable duration defeat mark contributors |
	mode := aBuild combatModeForEvent: anEvent.
	markable := anEvent hitEnemy
			and: [ aBuild includesEquippedWeapon: anEvent source ].
	(previous isNil and: [ markable not ]) ifTrue: [ ^ nil ].
	duration := self decaySecondsInMode: mode.
	state := (previous notNil and: [ previous combatMode == mode ])
			ifTrue: [ previous copy ]
			ifFalse: [ CGTGCamaraderieState mode: mode ].
	state advanceTo: anEvent time decayEvery: duration.
	anEvent kind == #enemyDefeated
		ifTrue: [ defeat := anEvent defeatedEnemy.
			mark := state markOn: defeat.
			mark
				ifNotNil: [ state removeMark: mark.
					contributors := (anEvent factAt: #contributors) ifNil: [ #() ].
					state
						gain: (IdentitySet withAll: contributors) size
						maximum: (self stackLimitInMode: mode)
						at: anEvent time
						decayEvery: duration ] ].
	(markable
		and: [ (state markOn: anEvent target) isNil
				and: [ state marks size < (self markLimitInMode: mode in: anActivation) ] ])
		ifTrue: [ state
				markEnemy: anEvent target
				until: anEvent time + (self markSecondsInMode: mode) ].
	^ (state marks isEmpty and: [ state stacks = 0 ]) ifFalse: [ state ]
]

{ #category : 'private' }
CGTGCamaraderieRule >> stackLimitInMode: aMode [
	^ aMode == #pvp ifTrue: [ 6 ] ifFalse: [ 35 ]
]

{ #category : 'gameplay' }
CGTGCamaraderieRule >> statContributionsFor: aContext in: aBuild origin: anActivation [
	| state mode count critical damage |
	state := (aBuild ruleStateFor: self origin: anActivation) ifNil: [ ^ #() ].
	mode := aContext effectiveCombatMode.
	state combatMode == mode ifFalse: [ ^ #() ].
	count := state
			stacksAt: aBuild confirmedServerTime
			decayEvery: (self decaySecondsInMode: mode).
	count = 0 ifTrue: [ ^ #() ].
	critical := count * (mode == #pvp ifTrue: [ 0.05 ] ifFalse: [ 0.03 ]).
	damage := count * (self weaponBonusPerStackInMode: mode origin: anActivation).
	^ {CGStatContribution
			groupBonus: damage
			to: weaponDamage
			group: damageGroup
			scope: CGStatScope unrestricted.
		CGStatContribution
			flat: critical
			to: criticalHitDamage
			scope: CGStatScope unrestricted}
]

{ #category : 'private' }
CGTGCamaraderieRule >> weaponBonusPerStackInMode: aMode origin: anActivation [
	(anActivation activeTalents identityIncludes: backpackTalent)
		ifTrue: [ ^ 0.06 ].
	^ aMode == #pvp ifTrue: [ 0.04 ] ifFalse: [ 0.03 ]
]

{ #category : 'initialization' }
CGTGCamaraderieRule >> weaponDamage: damage group: aGroup criticalHitDamage: critical [
	weaponDamage := damage.
	damageGroup := aGroup.
	criticalHitDamage := critical
]
