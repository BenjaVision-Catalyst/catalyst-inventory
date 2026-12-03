Class {
	#name : 'CGTGMementoRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage',
		'weaponDamageGroup',
		'offenseCore',
		'armorCore',
		'utilityCore',
		'regenRate',
		'efficiency'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'validation' }
CGTGMementoRule >> catalogDependencies [
	^ {weaponDamage.
		weaponDamageGroup.
		offenseCore.
		armorCore.
		utilityCore.
		regenRate} , efficiency catalogDependencies
]

{ #category : 'private' }
CGTGMementoRule >> coreCountsIn: aBuild [
	| counts |
	counts := IdentityDictionary new.
	(aBuild equippedItems select: [ :piece | piece item isGear ])
		do: [ :piece | 
			piece fixedAttributes , (piece majorAttributeRolls collect: #value)
				do: [ :value | 
					| attribute |
					attribute := value attribute.
					counts at: attribute put: (counts at: attribute ifAbsent: [ 0 ]) + 1 ] ].
	^ counts
]

{ #category : 'gameplay' }
CGTGMementoRule >> effectsFor: anEvent in: aBuild origin: aBag [
	| counts mode state armorFraction enemies |
	enemies := anEvent defeatedEnemiesIn: aBuild.
	enemies
		ifNotEmpty: [ ^ enemies
				collect: [ :enemy | 
					CGTrophyDropEffect
						fromDefeated: enemy
						for: anEvent defeatCreditActor
						equipmentPeriod: (aBuild equipmentPeriodFor: aBag) ] ].
	(self
		isPickup: anEvent
		in: aBuild
		from: aBag) ifFalse: [ ^ #() ].
	counts := self coreCountsIn: aBuild.
	mode := anEvent combatMode.
	state := self
			stateForPickup: anEvent
			in: aBuild
			from: aBag
			cores: counts.
	armorFraction := (counts at: armorCore ifAbsent: [ 0 ])
			* (mode == #pvp ifTrue: [ 0.06 ] ifFalse: [ 0.10 ]).
	^ {(CGGameplayEffect
			kind: #mementoTrophyStacks
			target: anEvent source
			value: state stacks) initializeDurationSeconds: (self longSecondsIn: mode)}
		, (armorFraction > 0
				ifTrue: [ {CGBonusArmorEffect
							on: anEvent source
							armorFraction: armorFraction
							forSeconds: (self shortSecondsIn: mode)} ]
				ifFalse: [ #() ])
]

{ #category : 'initialization' }
CGTGMementoRule >> efficiency: aProfile [
	efficiency := aProfile
]

{ #category : 'private' }
CGTGMementoRule >> isPickup: anEvent in: aBuild from: aBag [
	| trophy |
	anEvent kind == #trophyCollected ifFalse: [ ^ false ].
	trophy := anEvent cause.
	^ trophy notNil
		and: [ trophy rule == self
				and: [ trophy origin == aBag
						and: [ trophy event combatMode == anEvent combatMode
								and: [ trophy equipmentPeriod == (aBuild equipmentPeriodFor: aBag) ] ] ] ]
]

{ #category : 'private' }
CGTGMementoRule >> longSecondsIn: mode [
	^ mode == #pvp ifTrue: [ 120 ] ifFalse: [ 300 ]
]

{ #category : 'gameplay' }
CGTGMementoRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aBag [
	(self
		isPickup: anEvent
		in: aBuild
		from: aBag) ifFalse: [ ^ previous ].
	^ self
		stateForPickup: anEvent
		in: aBuild
		from: aBag
		cores: (self coreCountsIn: aBuild)
]

{ #category : 'initialization' }
CGTGMementoRule >> offenseCore: offense armorCore: armor utilityCore: utility [
	offenseCore := offense.
	armorCore := armor.
	utilityCore := utility
]

{ #category : 'private' }
CGTGMementoRule >> shortSecondsIn: mode [
	^ mode == #pvp ifTrue: [ 8 ] ifFalse: [ 10 ]
]

{ #category : 'private' }
CGTGMementoRule >> stackCapIn: mode [
	^ mode == #pvp ifTrue: [ 15 ] ifFalse: [ 30 ]
]

{ #category : 'stats' }
CGTGMementoRule >> statContributionsFor: aContext in: aBuild origin: aBag [
	| state time count weaponAmount bonuses scope |
	state := (self
			stateIn: aBuild
			for: aBag
			mode: aContext effectiveCombatMode) ifNil: [ ^ #() ].
	time := aBuild confirmedServerTime.
	count := state stacksAt: time.
	weaponAmount := 0.01 * count + (state weaponBonusAt: time).
	bonuses := OrderedCollection new.
	scope := CGStatScope unrestricted.
	weaponAmount > 0
		ifTrue: [ bonuses
				add: (CGStatContribution
						groupBonus: weaponAmount
						to: weaponDamage
						group: weaponDamageGroup
						scope: scope) ].
	count > 0
		ifTrue: [ bonuses
				add: (CGStatContribution
						flat: 0.001 * count
						to: regenRate
						scope: scope) ].
	bonuses
		addAll: (efficiency contributionsFor: 0.01 * count + (state efficiencyBonusAt: time)).
	^ bonuses
]

{ #category : 'private' }
CGTGMementoRule >> stateForPickup: anEvent in: aBuild from: aBag cores: counts [
	| previous count mode time shortDamage shortEfficiency |
	mode := anEvent combatMode.
	time := anEvent time.
	previous := self
			stateIn: aBuild
			for: aBag
			mode: mode.
	count := previous ifNil: [ 0 ] ifNotNil: [ previous stacksAt: time ].
	shortDamage := (counts at: offenseCore ifAbsent: [ 0 ])
			* (mode == #pvp ifTrue: [ 0.04 ] ifFalse: [ 0.05 ]).
	shortEfficiency := (counts at: utilityCore ifAbsent: [ 0 ])
			* (mode == #pvp ifTrue: [ 0.02 ] ifFalse: [ 0.05 ]).
	^ CGTGMementoState
		period: (aBuild equipmentPeriodFor: aBag)
		mode: mode
		stacks: (count + 1 min: (self stackCapIn: mode))
		longUntil: time + (self longSecondsIn: mode)
		shortUntil: time + (self shortSecondsIn: mode)
		weaponBonus: shortDamage
		efficiencyBonus: shortEfficiency
]

{ #category : 'private' }
CGTGMementoRule >> stateIn: aBuild for: aBag mode: aMode [
	| state |
	state := aBuild ruleStateFor: self origin: aBag.
	^ (state notNil
		and: [ state period == (aBuild equipmentPeriodFor: aBag)
				and: [ state combatMode == aMode ] ]) ifTrue: [ state ]
]

{ #category : 'initialization' }
CGTGMementoRule >> weaponDamage: damage group: group regenRate: rate [
	weaponDamage := damage.
	weaponDamageGroup := group.
	regenRate := rate
]
