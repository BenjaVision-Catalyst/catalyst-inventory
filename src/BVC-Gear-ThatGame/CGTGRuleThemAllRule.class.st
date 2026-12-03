Class {
	#name : 'CGTGRuleThemAllRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'magazineCapacity'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'catalog' }
CGTGRuleThemAllRule >> catalogDependencies [
	^ {magazineCapacity}
]

{ #category : 'gameplay' }
CGTGRuleThemAllRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| previous loaded |
	anEvent source == aWeapon ifFalse: [ ^ #() ].
	previous := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	anEvent isMagazineLoad
		ifTrue: [ loaded := self
					stateAfterLoad: anEvent
					previous: previous
					in: aBuild
					origin: aWeapon.
			(loaded isNil or: [ loaded chargedRounds = 0 ]) ifTrue: [ ^ #() ].
			^ {CGGameplayEffect
					kind: #chargeMagazineStatus
					target: aWeapon
					value: loaded} ].
	(anEvent shotHitEnemy
		and: [ previous chargedRounds > 0 and: [ (anEvent factAt: #inCombat) == true ] ])
		ifFalse: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #applyStatus
			target: anEvent target
			value: previous loadedStatus
			confirms: #statusApplied}
]

{ #category : 'catalog' }
CGTGRuleThemAllRule >> magazineCapacity: aStatRule [
	self requireCatalogDraft.
	magazineCapacity := aStatRule
]

{ #category : 'gameplay' }
CGTGRuleThemAllRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aWeapon [
	| next |
	(self receivesWearerStatus: anEvent)
		ifTrue: [ ^ (previous ifNil: [ CGTGRuleThemAllState empty ])
				remembering: (anEvent factAt: #status) ].
	(anEvent source == aWeapon and: [ previous notNil ]) ifFalse: [ ^ previous ].
	anEvent isMagazineLoad
		ifTrue: [ next := self
					stateAfterLoad: anEvent
					previous: previous
					in: aBuild
					origin: aWeapon.
			^ (next isNil or: [ next isEmpty ]) ifFalse: [ next ] ].
	next := anEvent kind
			caseOf: {[ #weaponShot ] -> [ previous spendingRound ].
					[ #weaponMagazineEnded ] -> [ previous emptying ]}
			otherwise: [ previous ].
	^ next isEmpty ifFalse: [ next ]
]

{ #category : 'private' }
CGTGRuleThemAllRule >> receivesWearerStatus: anEvent [
	| wearer |
	anEvent kind == #statusApplied ifFalse: [ ^ false ].
	wearer := anEvent factAt: #wearer.
	^ wearer notNil
		and: [ anEvent target == wearer and: [ (anEvent factAt: #inCombat) == true ] ]
]

{ #category : 'private' }
CGTGRuleThemAllRule >> stateAfterLoad: anEvent previous: previous in: aBuild origin: aWeapon [
	| rounds |
	(previous isNil
		or: [ previous pendingStatus isNil or: [ (anEvent factAt: #inCombat) ~~ true ] ])
		ifTrue: [ ^ nil ].
	rounds := (anEvent factAt: #roundsAfterReload)
			ifNil: [ (anEvent factAt: #magazineCapacity)
					ifNil: [ (aBuild fittedMagazineCapacityFor: aWeapon rule: magazineCapacity) floor ] ].
	^ previous loading: rounds
]
