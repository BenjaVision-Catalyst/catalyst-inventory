Class {
	#name : 'CGTGIncessantChatterRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'rateOfFire',
		'talentGroup',
		'magazineCapacity'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'catalog' }
CGTGIncessantChatterRule >> catalogDependencies [
	^ {rateOfFire.
		talentGroup.
		magazineCapacity}
]

{ #category : 'gameplay' }
CGTGIncessantChatterRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| capacity remaining refill |
	(anEvent source == aWeapon and: [ anEvent defeatedEnemy notNil ])
		ifFalse: [ ^ #() ].
	capacity := (anEvent factAt: #magazineCapacity)
			ifNil: [ (aBuild fittedMagazineCapacityFor: aWeapon rule: magazineCapacity) floor ].
	remaining := anEvent factAt: #roundsRemaining.
	(remaining notNil and: [ capacity > 0 and: [ remaining <= capacity ] ])
		ifFalse: [ self error: 'The Chatterbox requires the confirmed remaining rounds on defeat' ].
	refill := capacity // 2 min: capacity - remaining.
	^ refill > 0
		ifTrue: [ {CGGameplayEffect restoreMagazineRounds: refill to: aWeapon} ]
		ifFalse: [ #() ]
]

{ #category : 'gameplay' }
CGTGIncessantChatterRule >> nextStateAfter: anEvent state: previous origin: aWeapon [
	| nearby count |
	anEvent source == aWeapon ifFalse: [ ^ previous ].
	anEvent kind == #weaponMagazineEnded ifTrue: [ ^ nil ].
	anEvent isMagazineLoad ifFalse: [ ^ previous ].
	nearby := (anEvent factAt: #nearbyEnemies)
			ifNil: [ self error: 'The Chatterbox requires confirmed enemy distances at reload' ].
	count := (nearby count: [ :entry | entry value <= 15 ]) min: 5.
	^ count = 0 ifFalse: [ count ]
]

{ #category : 'catalog' }
CGTGIncessantChatterRule >> rateOfFire: anAttribute group: aGroup magazineCapacity: aStatRule [
	self requireCatalogDraft.
	rateOfFire := anAttribute.
	talentGroup := aGroup.
	magazineCapacity := aStatRule.
	^ self
]

{ #category : 'gameplay' }
CGTGIncessantChatterRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	| count |
	aContext sourceItem == aWeapon ifFalse: [ ^ #() ].
	count := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	^ {CGStatContribution
			groupBonus: count / 4
			to: rateOfFire
			group: talentGroup
			scope: CGStatScope equippedItem}
]
