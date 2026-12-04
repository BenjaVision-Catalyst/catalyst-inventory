Class {
	#name : 'CGTGChemicalAgentRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage',
		'damageGroup',
		'statusEffects',
		'reloadSpeed'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'private' }
CGTGChemicalAgentRule >> activeStateIn: aBuild for: aMask [
	| state |
	state := aBuild ruleStateFor: self origin: aMask.
	^ (state notNil and: [ state period == (aBuild equipmentPeriodFor: aMask) ])
		ifTrue: [ state ]
]

{ #category : 'validation' }
CGTGChemicalAgentRule >> catalogDependencies [
	^ {weaponDamage.
		damageGroup.
		statusEffects.
		reloadSpeed}
]

{ #category : 'gameplay' }
CGTGChemicalAgentRule >> effectsFor: anEvent in: aBuild origin: aMask [
	| before after wearer effects wasBurning mode |
	before := self activeStateIn: aBuild for: aMask.
	after := (self
			stateAfter: anEvent
			from: before
			in: aBuild
			origin: aMask) ifNil: [ ^ #() ].
	before == after ifTrue: [ ^ #() ].
	wearer := after exposure target.
	mode := aBuild combatModeForEvent: anEvent.
	effects := OrderedCollection new.
	after stacks
		= (before ifNil: [ 0 ] ifNotNil: [ :presentValue | presentValue stacks ])
		ifFalse: [ effects
				add: (CGGameplayEffect
						kind: #catalysisStacks
						target: wearer
						value: after stacks) ].
	wasBurning := before notNil and: [ before wearerBurning ].
	wasBurning = after wearerBurning
		ifFalse: [ effects
				add: (CGGameplayEffect
						kind: #preserveAimWhileBurning
						target: wearer
						value: after wearerBurning) ].
	(self
		reactsTo: anEvent
		in: aBuild
		with: after)
		ifTrue: [ effects
				add: (CGBonusArmorEffect
						on: wearer
						armorFraction: (mode == #pvp ifTrue: [ 0.20 ] ifFalse: [ 0.25 ])
						forSeconds: (self reactantDurationIn: mode)) ].
	^ effects
]

{ #category : 'gameplay' }
CGTGChemicalAgentRule >> nextStateAfter: anEvent state: ignored in: aBuild origin: aMask [
	^ self
		stateAfter: anEvent
		from: (self activeStateIn: aBuild for: aMask)
		in: aBuild
		origin: aMask
]

{ #category : 'private' }
CGTGChemicalAgentRule >> observes: anEvent [
	^ anEvent kind == #statusExposureChanged
]

{ #category : 'private' }
CGTGChemicalAgentRule >> reactantDurationIn: aMode [
	^ aMode == #pvp ifTrue: [ 4 ] ifFalse: [ 5 ]
]

{ #category : 'private' }
CGTGChemicalAgentRule >> reactsTo: anEvent in: aBuild with: state [
	^ state notNil
		and: [ state stacks = 12
				and: [ (anEvent isWearerDefeatIn: aBuild)
						and: [ (anEvent factAt: #targetStatusAffected) == true ] ] ]
]

{ #category : 'stats' }
CGTGChemicalAgentRule >> statContributionsFor: aContext in: aBuild origin: aMask [
	| state time current bonuses pvp |
	state := (self activeStateIn: aBuild for: aMask) ifNil: [ ^ #() ].
	time := aBuild confirmedServerTime.
	current := state advancedTo: time.
	pvp := aContext effectiveCombatMode == #pvp.
	bonuses := OrderedCollection new.
	current stacks > 0
		ifTrue: [ bonuses
				add: (CGStatContribution
						groupBonus: current stacks * (pvp ifTrue: [ 0.012 ] ifFalse: [ 0.02 ])
						to: weaponDamage
						group: damageGroup
						scope: CGStatScope unrestricted);
				add: (CGStatContribution
						flat: current stacks * (pvp ifTrue: [ 0.008 ] ifFalse: [ 0.02 ])
						to: statusEffects
						scope: CGStatScope unrestricted) ].
	(current reloadUntil notNil and: [ time < current reloadUntil ])
		ifTrue: [ bonuses
				add: (CGStatContribution
						flat: 0.20
						to: reloadSpeed
						scope: CGStatScope unrestricted) ].
	^ bonuses
]

{ #category : 'private' }
CGTGChemicalAgentRule >> stateAfter: anEvent from: previous in: aBuild origin: aMask [
	| state |
	(self observes: anEvent)
		ifTrue: [ previous ifNotNil: [ ^ previous observing: anEvent ].
			^ CGTGCatalysisState
				exposure: anEvent
				stacks: 0
				accountedAt: anEvent time
				reloadUntil: nil
				period: (aBuild equipmentPeriodFor: aMask) ].
	previous ifNil: [ ^ nil ].
	(anEvent kind == #encounterTick or: [ anEvent isWearerDefeatIn: aBuild ])
		ifFalse: [ ^ previous ].
	state := previous advancedTo: anEvent time.
	(self
		reactsTo: anEvent
		in: aBuild
		with: state)
		ifTrue: [ ^ state
				withReloadUntil: anEvent time + (self reactantDurationIn: (aBuild combatModeForEvent: anEvent)) ].
	^ state
]

{ #category : 'initialization' }
CGTGChemicalAgentRule >> weaponDamage: damage group: group statusEffects: status reloadSpeed: reload [
	weaponDamage := damage.
	damageGroup := group.
	statusEffects := status.
	reloadSpeed := reload
]
