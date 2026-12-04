Class {
	#name : 'CGTGApexPredatorRule',
	#superclass : 'CGClassifiedSetRule',
	#instVars : [
		'weaponDamage',
		'endlessHunger',
		'overwhelmingForce'
	],
	#category : 'BVC-Gear-ThatGame-Classified-HuntersFury',
	#package : 'BVC-Gear-ThatGame-Classified-HuntersFury'
}

{ #category : 'catalog' }
CGTGApexPredatorRule >> catalogDependencies [
	^ {weaponDamage.
		endlessHunger.
		overwhelmingForce}
]

{ #category : 'balance' }
CGTGApexPredatorRule >> disorientRadiusIn: anActivation [
	^ (anActivation activeTalents identityIncludes: overwhelmingForce)
		ifTrue: [ 10 ]
		ifFalse: [ 5 ]
]

{ #category : 'gameplay' }
CGTGApexPredatorRule >> effectsFor: anEvent in: aBuild origin: anActivation [
	| previous updated effects defeated radius nearby count |
	previous := aBuild ruleStateFor: self origin: anActivation.
	updated := self
			nextStateAfter: anEvent
			state: previous
			in: aBuild
			origin: anActivation.
	updated == previous ifTrue: [ ^ #() ].
	count := updated ifNil: [ 0 ] ifNotNil: [ :presentValue | presentValue count ].
	effects := OrderedCollection
			with: (CGGameplayEffect
					kind: #apexPredatorStacks
					target: anActivation itemSet
					value: count).
	updated ifNil: [ ^ effects ].
	defeated := anEvent defeatedEnemy.
	radius := self disorientRadiusIn: anActivation.
	nearby := (anEvent nearbyEnemiesOf: defeated) ifNil: [ #() ].
	nearby
		do: [ :entry | 
			(entry key ~~ defeated and: [ entry value <= radius ])
				ifTrue: [ effects
						add: (CGGameplayEffect
								kind: #applyStatus
								target: entry key
								value: #confuse
								confirms: #statusApplied) ] ].
	^ effects
]

{ #category : 'initialization' }
CGTGApexPredatorRule >> endlessHunger: aChestTalent overwhelmingForce: aBackpackTalent [
	self requireCatalogDraft.
	endlessHunger := aChestTalent.
	overwhelmingForce := aBackpackTalent
]

{ #category : 'testing' }
CGTGApexPredatorRule >> includesDistance: aDistance [
	^ aDistance notNil and: [ aDistance <= 15 ]
]

{ #category : 'gameplay' }
CGTGApexPredatorRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anActivation [
	| mode state count |
	mode := aBuild combatModeForEvent: anEvent.
	state := (previous notNil
			and: [ previous isActiveAt: anEvent time inMode: mode ]) ifTrue: [ previous ].
	(self qualifiesDefeat: anEvent in: aBuild) ifFalse: [ ^ state ].
	count := state ifNil: [ 1 ] ifNotNil: [ 5 min: state count + 1 ].
	^ CGTGApexPredatorStacks
		count: count
		expiresAt: anEvent time + (self stackSecondsIn: anActivation)
		mode: mode
]

{ #category : 'testing' }
CGTGApexPredatorRule >> qualifiesDefeat: anEvent in: aBuild [
	^ anEvent defeatedEnemy notNil
		and: [ (aBuild includesEquippedWeapon: anEvent source)
				and: [ self includesDistance: (anEvent factAt: #distanceMetres) ] ]
]

{ #category : 'balance' }
CGTGApexPredatorRule >> stackSecondsIn: anActivation [
	^ (anActivation activeTalents identityIncludes: endlessHunger)
		ifTrue: [ 30 ]
		ifFalse: [ 10 ]
]

{ #category : 'calculating' }
CGTGApexPredatorRule >> statContributionsFor: aContext in: aBuild origin: anActivation [
	| facts mode factors state |
	facts := aContext weaponContext ifNil: [ ^ #() ].
	(aBuild includesEquippedWeapon: aContext sourceItem) ifFalse: [ ^ #() ].
	mode := aContext effectiveCombatMode.
	factors := OrderedCollection new.
	(self includesDistance: facts distanceMetres)
		ifTrue: [ factors add: (mode == #pvp ifTrue: [ 1.15 ] ifFalse: [ 1.20 ]) ].
	state := aBuild ruleStateFor: self origin: anActivation.
	(state notNil
		and: [ state isActiveAt: aBuild confirmedServerTime inMode: mode ])
		ifTrue: [ factors
				add: ((mode == #pvp ifTrue: [ 1.04 ] ifFalse: [ 1.05 ]) raisedTo: state count) ].
	^ factors
		collect: [ :factor | 
			CGStatContribution
				amplifier: factor
				to: weaponDamage
				scope: CGStatScope unrestricted ]
]

{ #category : 'initialization' }
CGTGApexPredatorRule >> weaponDamage: anAttribute [
	self requireCatalogDraft.
	weaponDamage := anAttribute
]
