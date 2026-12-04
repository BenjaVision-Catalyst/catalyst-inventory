Class {
	#name : 'CGTGStrikersGambleRule',
	#superclass : 'CGClassifiedSetRule',
	#instVars : [
		'weaponDamage',
		'pressTheAdvantage',
		'riskManagement'
	],
	#category : 'BVC-Gear-ThatGame-Classified-StrikersBattlegear',
	#package : 'BVC-Gear-ThatGame-Classified-StrikersBattlegear'
}

{ #category : 'catalog' }
CGTGStrikersGambleRule >> catalogDependencies [
	^ {weaponDamage.
		pressTheAdvantage.
		riskManagement}
]

{ #category : 'gameplay' }
CGTGStrikersGambleRule >> effectsFor: anEvent in: aBuild origin: anActivation [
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
	^ previousCount = count
		ifTrue: [ #() ]
		ifFalse: [ {CGGameplayEffect
					kind: #strikersGambleStacks
					target: anActivation itemSet
					value: count} ]
]

{ #category : 'balance' }
CGTGStrikersGambleRule >> fractionPerStackIn: aMode origin: anActivation [
	| upgraded |
	upgraded := anActivation activeTalents identityIncludes: riskManagement.
	^ aMode == #pvp
		ifTrue: [ upgraded ifTrue: [ 0.005 ] ifFalse: [ 0.0035 ] ]
		ifFalse: [ upgraded ifTrue: [ 0.009 ] ifFalse: [ 0.0065 ] ]
]

{ #category : 'gameplay' }
CGTGStrikersGambleRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anActivation [
	| mode state cap |
	mode := aBuild combatModeForEvent: anEvent.
	state := (previous notNil and: [ previous combatMode == mode ])
			ifTrue: [ previous copy ]
			ifFalse: [ CGTGStrikerStacks mode: mode ].
	cap := self stackCapIn: anActivation.
	state advanceTo: anEvent time cappedAt: cap.
	(anEvent hitEnemy and: [ aBuild includesEquippedWeapon: anEvent source ])
		ifTrue: [ state recordHitAt: anEvent time cappedAt: cap ].
	^ state count = 0 ifFalse: [ state ]
]

{ #category : 'initialization' }
CGTGStrikersGambleRule >> pressTheAdvantage: aChestTalent riskManagement: aBackpackTalent [
	self requireCatalogDraft.
	pressTheAdvantage := aChestTalent.
	riskManagement := aBackpackTalent
]

{ #category : 'balance' }
CGTGStrikersGambleRule >> stackCapIn: anActivation [
	^ (anActivation activeTalents identityIncludes: pressTheAdvantage)
		ifTrue: [ 200 ]
		ifFalse: [ 100 ]
]

{ #category : 'calculating' }
CGTGStrikersGambleRule >> statContributionsFor: aContext in: aBuild origin: anActivation [
	| state mode snapshot count |
	(aBuild includesEquippedWeapon: aContext sourceItem) ifFalse: [ ^ #() ].
	mode := aContext effectiveCombatMode.
	state := (aBuild ruleStateFor: self origin: anActivation) ifNil: [ ^ #() ].
	state combatMode == mode ifFalse: [ ^ #() ].
	snapshot := state copy.
	snapshot
		advanceTo: aBuild confirmedServerTime
		cappedAt: (self stackCapIn: anActivation).
	count := snapshot count.
	count = 0 ifTrue: [ ^ #() ].
	^ {CGStatContribution
			amplifier: 1 + (count * (self fractionPerStackIn: mode origin: anActivation))
			to: weaponDamage
			scope: CGStatScope unrestricted}
]

{ #category : 'initialization' }
CGTGStrikersGambleRule >> weaponDamage: anAttribute [
	self requireCatalogDraft.
	weaponDamage := anAttribute
]
