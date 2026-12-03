"
Selects authored weapon stat contributions from the round's position in its magazine.
"
Class {
	#name : 'CGTGMagazineHalfRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'firstHalfContributions',
		'secondHalfContributions'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'instance creation' }
CGTGMagazineHalfRule class >> firstHalf: firstContributions secondHalf: secondContributions [
	^ self new
		initializeFirstHalf: firstContributions
		secondHalf: secondContributions
]

{ #category : 'catalog' }
CGTGMagazineHalfRule >> catalogDependencies [
	^ firstHalfContributions , secondHalfContributions
]

{ #category : 'gameplay' }
CGTGMagazineHalfRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	^ #()
]

{ #category : 'initialization' }
CGTGMagazineHalfRule >> initializeFirstHalf: firstContributions secondHalf: secondContributions [
	self requireCatalogDraft.
	firstHalfContributions := firstContributions asArray copy.
	secondHalfContributions := secondContributions asArray copy.
	^ self
]

{ #category : 'stats' }
CGTGMagazineHalfRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	| magazine remaining doubledRemaining doubledMidpoint |
	aContext sourceItem == aWeapon ifFalse: [ ^ #() ].
	magazine := aContext weaponContext ifNil: [ ^ #() ].
	remaining := magazine roundsRemaining ifNil: [ ^ #() ].
	remaining isZero ifTrue: [ ^ #() ].
	doubledRemaining := remaining * 2.
	doubledMidpoint := magazine magazineCapacity + 1.
	doubledRemaining = doubledMidpoint ifTrue: [ ^ #() ].
	^ (doubledRemaining > doubledMidpoint
		ifTrue: [ firstHalfContributions ]
		ifFalse: [ secondHalfContributions ]) copy
]
