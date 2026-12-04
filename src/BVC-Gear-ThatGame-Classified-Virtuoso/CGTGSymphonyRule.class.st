Class {
	#name : 'CGTGSymphonyRule',
	#superclass : 'CGClassifiedSetRule',
	#instVars : [
		'weaponDamage',
		'damageGroup',
		'headshotDamage',
		'closeWeapons',
		'farWeapons',
		'sharedWeapons',
		'fortissimo',
		'accelerando'
	],
	#category : 'BVC-Gear-ThatGame-Classified-Virtuoso',
	#package : 'BVC-Gear-ThatGame-Classified-Virtuoso'
}

{ #category : 'balance' }
CGTGSymphonyRule >> armorFractionIn: aMode [
	^ aMode == #pvp ifTrue: [ 0.30 ] ifFalse: [ 0.25 ]
]

{ #category : 'catalog' }
CGTGSymphonyRule >> catalogDependencies [
	^ {weaponDamage.
		damageGroup.
		headshotDamage.
		fortissimo.
		accelerando} , closeWeapons , farWeapons , sharedWeapons
]

{ #category : 'initialization' }
CGTGSymphonyRule >> closeWeapons: close farWeapons: far sharedWeapons: shared fortissimo: chestTalent accelerando: backpackTalent [
	self requireCatalogDraft.
	closeWeapons := close asArray copy.
	farWeapons := far asArray copy.
	sharedWeapons := shared asArray copy.
	fortissimo := chestTalent.
	accelerando := backpackTalent
]

{ #category : 'balance' }
CGTGSymphonyRule >> combinedFactorAt: aTime in: aState [
	^ (aState isCombinedAt: aTime) ifTrue: [ 1.5 ] ifFalse: [ 1 ]
]

{ #category : 'balance' }
CGTGSymphonyRule >> durationIn: aMode [
	^ aMode == #pvp ifTrue: [ 8 ] ifFalse: [ 15 ]
]

{ #category : 'gameplay' }
CGTGSymphonyRule >> effectsFor: anEvent in: aBuild origin: anActivation [
	| previous after effects factor |
	previous := aBuild ruleStateFor: self origin: anActivation.
	after := self
			nextStateAfter: anEvent
			state: previous
			in: aBuild
			origin: anActivation.
	(after notNil and: [ after ~~ previous ]) ifFalse: [ ^ #() ].
	effects := OrderedCollection
			with: ((CGGameplayEffect
					kind: #symphonyActivated
					target: anActivation itemSet
					value: {after band.
							after stacks})
					initializeDurationSeconds: (self durationIn: after combatMode)).
	(after includesBand: #far)
		ifTrue: [ factor := self combinedFactorAt: anEvent time in: after.
			effects
				add: (CGBonusArmorEffect
						on: (self wearerFor: anEvent in: aBuild)
						armorFraction: factor * (self armorFractionIn: after combatMode)
						forSeconds: (self durationIn: after combatMode)) ].
	^ effects
]

{ #category : 'balance' }
CGTGSymphonyRule >> headshotFractionIn: aMode [
	^ aMode == #pvp ifTrue: [ 0.26 ] ifFalse: [ 0.30 ]
]

{ #category : 'gameplay' }
CGTGSymphonyRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anActivation [
	| mode state nextBand |
	anEvent kind == #combatEnded ifTrue: [ ^ nil ].
	mode := aBuild combatModeForEvent: anEvent.
	state := (previous notNil and: [ previous combatMode == mode ])
			ifTrue: [ previous ].
	(self qualifiesDefeat: anEvent in: aBuild) ifFalse: [ ^ state ].
	(state notNil and: [ state isCombinedAt: anEvent time ]) ifTrue: [ ^ state ].
	state := state ifNil: [ CGTGSymphonyState mode: mode ] ifNotNil: [ state copy ].
	nextBand := (anEvent factAt: #distanceMetres) <= 25
			ifTrue: [ #close ]
			ifFalse: [ #far ].
	state
		recordKillIn: nextBand
		at: anEvent time
		seconds: (self durationIn: mode)
		threshold: (self thresholdIn: anActivation).
	^ state
]

{ #category : 'testing' }
CGTGSymphonyRule >> qualifiesDefeat: anEvent in: aBuild [
	^ anEvent defeatedEnemy notNil
		and: [ (aBuild equippedItems identityIncludes: anEvent source)
				and: [ (anEvent factAt: #distanceMetres) notNil ] ]
]

{ #category : 'calculating' }
CGTGSymphonyRule >> statContributionsFor: aContext in: aBuild origin: anActivation [
	| state when combined damage headshot contributions |
	(aBuild includesEquippedWeapon: aContext sourceItem) ifFalse: [ ^ #() ].
	state := (aBuild ruleStateFor: self origin: anActivation) ifNil: [ ^ #() ].
	when := aBuild confirmedServerTime.
	(state combatMode == aContext effectiveCombatMode
		and: [ state hasBonusAt: when ]) ifFalse: [ ^ #() ].
	combined := self combinedFactorAt: when in: state.
	damage := combined * (self weaponFractionFor: aContext sourceType in: state).
	(anActivation activeTalents identityIncludes: fortissimo)
		ifTrue: [ damage := damage * 2 ].
	contributions := OrderedCollection new.
	damage > 0
		ifTrue: [ contributions
				add: (CGStatContribution
						groupBonus: damage
						to: weaponDamage
						group: damageGroup
						scope: CGStatScope unrestricted) ].
	(state includesBand: #close)
		ifTrue: [ headshot := combined * (self headshotFractionIn: state combatMode).
			contributions
				add: (CGStatContribution
						flat: headshot
						to: headshotDamage
						scope: CGStatScope unrestricted) ].
	^ contributions
]

{ #category : 'balance' }
CGTGSymphonyRule >> thresholdIn: anActivation [
	^ (anActivation activeTalents identityIncludes: accelerando)
		ifTrue: [ 3 ]
		ifFalse: [ 4 ]
]

{ #category : 'initialization' }
CGTGSymphonyRule >> weaponDamage: damage group: group headshotDamage: headshot [
	self requireCatalogDraft.
	weaponDamage := damage.
	damageGroup := group.
	headshotDamage := headshot
]

{ #category : 'balance' }
CGTGSymphonyRule >> weaponFractionFor: aType in: aState [
	| pvp |
	pvp := aState combatMode == #pvp.
	(sharedWeapons identityIncludes: aType)
		ifTrue: [ ^ pvp ifTrue: [ 0.24 ] ifFalse: [ 0.20 ] ].
	((aState includesBand: #close) and: [ closeWeapons identityIncludes: aType ])
		ifTrue: [ ^ pvp ifTrue: [ 0.38 ] ifFalse: [ 0.40 ] ].
	((aState includesBand: #far) and: [ farWeapons identityIncludes: aType ])
		ifTrue: [ ^ pvp ifTrue: [ 0.22 ] ifFalse: [ 0.40 ] ].
	^ 0
]

{ #category : 'gameplay' }
CGTGSymphonyRule >> wearerFor: anEvent in: aBuild [
	^ (anEvent factAt: #wearerArmor)
		ifNotNil: [ :presentValue | presentValue wearer ]
		ifNil: [ (anEvent factAt: #attacker) ifNil: [ aBuild ] ]
]
