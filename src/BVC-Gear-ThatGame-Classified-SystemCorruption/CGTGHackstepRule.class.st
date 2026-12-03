Class {
	#name : 'CGTGHackstepRule',
	#superclass : 'CGClassifiedSetRule',
	#instVars : [
		'hackstepProtocol',
		'compilerOptimization',
		'multithreadedExecution',
		'damageAttributes'
	],
	#category : 'BVC-Gear-ThatGame-Classified-SystemCorruption',
	#package : 'BVC-Gear-ThatGame-Classified-SystemCorruption'
}

{ #category : 'gameplay' }
CGTGHackstepRule >> armorKitReplacementIn: aBuild origin: anActivation [
	anActivation pieceCount < 4 ifTrue: [ ^ nil ].
	^ CGArmorKitReplacement
		talent: hackstepProtocol
		readyAt: (aBuild ruleStateFor: self origin: anActivation)
]

{ #category : 'balance' }
CGTGHackstepRule >> bonusArmorInMode: aMode origin: anActivation [
	| upgraded |
	upgraded := anActivation activeTalents identityIncludes: multithreadedExecution.
	^ aMode == #pvp
		ifTrue: [ upgraded ifTrue: [ 0.50 ] ifFalse: [ 0.30 ] ]
		ifFalse: [ upgraded ifTrue: [ 1 ] ifFalse: [ 0.50 ] ]
]

{ #category : 'catalog' }
CGTGHackstepRule >> catalogDependencies [
	^ {hackstepProtocol.
		compilerOptimization.
		multithreadedExecution} , damageAttributes
]

{ #category : 'balance' }
CGTGHackstepRule >> cooldownInMode: aMode origin: anActivation [
	| upgraded |
	upgraded := anActivation activeTalents identityIncludes: compilerOptimization.
	^ aMode == #pvp
		ifTrue: [ upgraded ifTrue: [ 14 ] ifFalse: [ 18 ] ]
		ifFalse: [ upgraded ifTrue: [ 15 ] ifFalse: [ 20 ] ]
]

{ #category : 'initialization' }
CGTGHackstepRule >> damageAttributes: attributes [
	self requireCatalogDraft.
	damageAttributes := attributes asArray copy
]

{ #category : 'gameplay' }
CGTGHackstepRule >> effectsFor: anEvent in: aBuild origin: anActivation [
	| mode armor points effects wearer |
	(anActivation pieceCount >= 4 and: [ anEvent kind == #armorKitAbilityUsed ])
		ifFalse: [ ^ #() ].
	mode := aBuild combatModeForEvent: anEvent.
	armor := anEvent factAt: #wearerArmor.
	wearer := armor wearer.
	points := armor maximum - armor current
			min: armor maximum * (mode == #pvp ifTrue: [ 0.30 ] ifFalse: [ 0.20 ]).
	effects := OrderedCollection new.
	points > 0
		ifTrue: [ effects
				add: (CGGameplayEffect
						kind: #repairArmor
						target: wearer
						value: points
						confirms: #armorRepaired) ].
	effects
		add: (CGBonusArmorEffect
				on: wearer
				armorFraction: (self bonusArmorInMode: mode origin: anActivation)
				forSeconds: 5).
	effects
		add: ((CGGameplayEffect
				kind: #hideNameplate
				target: wearer
				value: true) initializeDurationSeconds: 5).
	^ effects
]

{ #category : 'initialization' }
CGTGHackstepRule >> hackstepProtocol: ability compilerOptimization: chestTalent multithreadedExecution: backpackTalent [
	self requireCatalogDraft.
	hackstepProtocol := ability.
	compilerOptimization := chestTalent.
	multithreadedExecution := backpackTalent
]

{ #category : 'gameplay' }
CGTGHackstepRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anActivation [
	(anActivation pieceCount >= 4 and: [ anEvent kind == #armorKitAbilityUsed ])
		ifTrue: [ ^ anEvent time
				+ (self cooldownInMode: (aBuild combatModeForEvent: anEvent) origin: anActivation) ].
	^ (previous notNil and: [ anEvent time < previous ]) ifTrue: [ previous ]
]

{ #category : 'testing' }
CGTGHackstepRule >> receivesEventsWhileUnequipped [
	^ true
]

{ #category : 'calculating' }
CGTGHackstepRule >> statContributionsFor: aContext in: aBuild origin: anActivation [
	| pvp steps amplification |
	anActivation pieceCount < 4 ifTrue: [ ^ #() ].
	pvp := aContext effectiveCombatMode == #pvp.
	steps := (aContext wearerBonusArmorFraction
			* (pvp ifTrue: [ 25 ] ifFalse: [ 20 ]) + 0.000000001) floor.
	steps := steps min: (pvp ifTrue: [ 13 ] ifFalse: [ 10 ]).
	steps = 0 ifTrue: [ ^ #() ].
	amplification := 1 + (0.02 * steps).
	^ damageAttributes
		collect: [ :attribute | 
			CGStatContribution
				amplifier: amplification
				to: attribute
				scope: CGStatScope unrestricted ]
]
