Class {
	#name : 'CGTGUmbraRule',
	#superclass : 'CGClassifiedSetRule',
	#instVars : [
		'criticalHitDamage',
		'rateOfFire',
		'rateOfFireGroup',
		'fromTheShadows',
		'intoTheLight'
	],
	#category : 'BVC-Gear-ThatGame-Classified-UmbraInitiative',
	#package : 'BVC-Gear-ThatGame-Classified-UmbraInitiative'
}

{ #category : 'balance' }
CGTGUmbraRule >> armorGainIn: anActivation [
	^ (anActivation activeTalents identityIncludes: intoTheLight)
		ifTrue: [ 20 ]
		ifFalse: [ 10 ]
]

{ #category : 'catalog' }
CGTGUmbraRule >> catalogDependencies [
	^ {criticalHitDamage.
		rateOfFire.
		rateOfFireGroup.
		fromTheShadows.
		intoTheLight}
]

{ #category : 'initialization' }
CGTGUmbraRule >> criticalHitDamage: critical rateOfFire: rate group: aGroup [
	self requireCatalogDraft.
	criticalHitDamage := critical.
	rateOfFire := rate.
	rateOfFireGroup := aGroup
]

{ #category : 'gameplay' }
CGTGUmbraRule >> effectsFor: anEvent in: aBuild origin: anActivation [
	| previous transition after effects regen numbers before |
	previous := aBuild ruleStateFor: self origin: anActivation.
	transition := self
			transitionAfter: anEvent
			state: previous
			in: aBuild
			origin: anActivation.
	after := transition first.
	effects := OrderedCollection new.
	numbers := {after armourStacks.
			after weaponStacks}.
	before := previous
			ifNil: [ #(0 0) ]
			ifNotNil: [ {previous armourStacks.
					previous weaponStacks} ].
	numbers = before
		ifFalse: [ effects
				add: (CGGameplayEffect
						kind: #umbraStacks
						target: anActivation itemSet
						value: numbers) ].
	regen := transition second
			* (after combatMode == #pvp ifTrue: [ 0.004 ] ifFalse: [ 0.008 ]).
	(regen > 0 and: [ after wearer notNil ])
		ifTrue: [ effects
				add: (CGGameplayEffect
						kind: #restoreArmor
						target: after wearer
						value: regen
						confirms: #armorRestored) ].
	^ effects
]

{ #category : 'initialization' }
CGTGUmbraRule >> fromTheShadows: chestTalent intoTheLight: backpackTalent [
	self requireCatalogDraft.
	fromTheShadows := chestTalent.
	intoTheLight := backpackTalent
]

{ #category : 'gameplay' }
CGTGUmbraRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anActivation [
	^ (self
		transitionAfter: anEvent
		state: previous
		in: aBuild
		origin: anActivation) first
]

{ #category : 'calculating' }
CGTGUmbraRule >> statContributionsFor: aContext in: aBuild origin: anActivation [
	| state count pvp |
	(aContext inCover == true
		or: [ (aBuild includesEquippedWeapon: aContext sourceItem) not ])
		ifTrue: [ ^ #() ].
	state := (aBuild ruleStateFor: self origin: anActivation) ifNil: [ ^ #() ].
	(state isOutOfCover and: [ state combatMode == aContext effectiveCombatMode ])
		ifFalse: [ ^ #() ].
	count := state weaponStacks min: 5 * (self weaponGainIn: anActivation).
	count = 0 ifTrue: [ ^ #() ].
	pvp := state combatMode == #pvp.
	^ {CGStatContribution
			flat: count * (pvp ifTrue: [ 0.005 ] ifFalse: [ 0.012 ])
			to: criticalHitDamage
			scope: CGStatScope unrestricted.
		CGStatContribution
			groupBonus: count * (pvp ifTrue: [ 0.002 ] ifFalse: [ 0.004 ])
			to: rateOfFire
			group: rateOfFireGroup
			scope: CGStatScope unrestricted}
]

{ #category : 'gameplay' }
CGTGUmbraRule >> transitionAfter: anEvent state: previous in: aBuild origin: anActivation [
	| mode state consumed |
	mode := aBuild combatModeForEvent: anEvent.
	state := (previous notNil and: [ previous combatMode == mode ])
			ifTrue: [ previous copy ]
			ifFalse: [ CGTGUmbraState
					mode: mode
					at: anEvent time
					observing: aBuild coverObservation ].
	consumed := state
			advanceTo: anEvent time
			armorGain: (self armorGainIn: anActivation)
			weaponGain: (self weaponGainIn: anActivation).
	state observe: anEvent.
	^ {state.
		consumed}
]

{ #category : 'balance' }
CGTGUmbraRule >> weaponGainIn: anActivation [
	^ (anActivation activeTalents identityIncludes: fromTheShadows)
		ifTrue: [ 20 ]
		ifFalse: [ 10 ]
]
