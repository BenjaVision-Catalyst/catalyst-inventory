"
Alternates scoped weapon bonuses after eligible swaps.
"
Class {
	#name : 'CGTGCounterRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage',
		'weaponDamageGroup',
		'rateOfFire',
		'rateGroup',
		'magazine',
		'magazineGroup',
		'reloadSpeed'
	],
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'publishing' }
CGTGCounterRule >> catalogDependencies [
	^ {weaponDamage.
		weaponDamageGroup.
		rateOfFire.
		rateGroup.
		magazine.
		magazineGroup.
		reloadSpeed}
]

{ #category : 'profiles' }
CGTGCounterRule >> durationFor: aMode [
	^ aMode == #pvp ifTrue: [ 10 ] ifFalse: [ 12 ]
]

{ #category : 'gameplay' }
CGTGCounterRule >> effectsFor: anEvent in: aBuild origin: anItem [
	| previous next |
	previous := aBuild ruleStateFor: self origin: anItem.
	next := self
			nextStateAfter: anEvent
			state: previous
			in: aBuild
			origin: anItem.
	(next isNil or: [ next == previous ]) ifTrue: [ ^ #() ].
	next activeGroup
		ifNil: [ (previous notNil
				and: [ previous expiresAt notNil and: [ anEvent time < previous expiresAt ] ])
				ifTrue: [ ^ {CGGameplayEffect
							kind: #counterBonusEnded
							target: anItem
							value: previous activeGroup} ].
			^ #() ].
	^ {(CGGameplayEffect
			kind: #counterBonusActivated
			target: anEvent target
			value: next activeGroup)
			initializeDurationSeconds: (self durationFor: next combatMode)}
]

{ #category : 'encounter state' }
CGTGCounterRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anItem [
	| swap period next result mode |
	swap := anEvent weaponSwap ifNil: [ ^ previous ].
	(aBuild includesWeaponsInSwap: swap) ifFalse: [ ^ previous ].
	period := (aBuild equipmentPeriodFor: anItem) ifNil: [ ^ previous ].
	next := (previous notNil and: [ previous period == period ])
			ifTrue: [ previous nextGroup ]
			ifFalse: [ #firepower ].
	swap target type auxiliary
		ifTrue: [ ^ CGTGCounterState during: period nextGroup: next ].
	result := CGTGCounterState
			during: period
			nextGroup: (next == #firepower ifTrue: [ #magazine ] ifFalse: [ #firepower ]).
	mode := anEvent combatMode.
	^ result
		activate: next
		for: swap target
		mode: mode
		until: anEvent time + (self durationFor: mode)
]

{ #category : 'stat calculation' }
CGTGCounterRule >> statContributionsFor: aContext in: aBuild origin: anItem [
	| state scope fraction |
	state := (aBuild ruleStateFor: self origin: anItem) ifNil: [ ^ #() ].
	(state period == (aBuild equipmentPeriodFor: anItem)
		and: [ state appliesTo: aContext sourceItem at: aBuild confirmedServerTime ])
		ifFalse: [ ^ #() ].
	scope := CGStatScope unrestricted.
	state activeGroup == #firepower
		ifTrue: [ fraction := state combatMode == #pvp ifTrue: [ 0.10 ] ifFalse: [ 0.20 ].
			^ {CGStatContribution
					groupBonus: fraction
					to: weaponDamage
					group: weaponDamageGroup
					scope: scope.
				CGStatContribution
					groupBonus: fraction
					to: rateOfFire
					group: rateGroup
					scope: scope} ].
	fraction := state combatMode == #pvp ifTrue: [ 0.25 ] ifFalse: [ 0.50 ].
	^ {CGStatContribution
			groupBonus: fraction
			to: magazine
			group: magazineGroup
			scope: scope.
		CGStatContribution
			flat: 0.50
			to: reloadSpeed
			scope: scope}
]

{ #category : 'configuring' }
CGTGCounterRule >> weaponDamage: damageAttribute group: damageGroup rateOfFire: rateAttribute group: fireGroup magazine: magazineAttribute group: capacityGroup reloadSpeed: reloadAttribute [
	self requireCatalogDraft.
	weaponDamage := damageAttribute.
	weaponDamageGroup := damageGroup.
	rateOfFire := rateAttribute.
	rateGroup := fireGroup.
	magazine := magazineAttribute.
	magazineGroup := capacityGroup.
	reloadSpeed := reloadAttribute
]
