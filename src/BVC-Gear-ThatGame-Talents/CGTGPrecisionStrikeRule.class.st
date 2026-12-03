"
Spends distant defeat stacks to activate close-range damage amplification.
"
Class {
	#name : 'CGTGPrecisionStrikeRule',
	#superclass : 'CGTGWeaponDamageTalentRule',
	#instVars : [
		'rangeMetres',
		'maximumStacks',
		'durationSeconds'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'stats' }
CGTGPrecisionStrikeRule >> damageBonusFor: facts [
	^ facts distanceMetres
		ifNil: [ 0 ]
		ifNotNil: [ :distance | distance <= rangeMetres ifTrue: [ magnitude ] ifFalse: [ 0 ] ]
]

{ #category : 'encounter state' }
CGTGPrecisionStrikeRule >> nextStateAfter: anEvent state: previousState origin: aWeapon [
	| distance current |
	(anEvent kind == #weaponHit
		and: [ anEvent source == aWeapon and: [ anEvent target notNil ] ])
		ifFalse: [ ^ previousState ].
	distance := (anEvent factAt: #distanceMetres) ifNil: [ ^ previousState ].
	distance > rangeMetres
		ifTrue: [ (anEvent factAt: #defeatedTarget) == true ifFalse: [ ^ previousState ].
			current := previousState
					ifNil: [ CGTGPrecisionStrikeState stacks: 0 expiresAt: nil ].
			^ current withStackAddedUpTo: maximumStacks ].
	previousState ifNil: [ ^ nil ].
	(previousState stacks isZero or: [ previousState isActiveAt: anEvent time ])
		ifTrue: [ ^ previousState ].
	^ CGTGPrecisionStrikeState stacks: 0 expiresAt: anEvent time + durationSeconds
]

{ #category : 'configuring' }
CGTGPrecisionStrikeRule >> rangeMetres: aRange maximumStacks: aCount durationSeconds: seconds [
	self requireCatalogDraft.
	CGAttributeValue validateMagnitude: aRange.
	CGAttributeValue validateMagnitude: seconds.
	(aRange > 0 and: [ seconds > 0 and: [ aCount isInteger and: [ aCount > 0 ] ] ])
		ifFalse: [ self error: 'Precision Strike needs a positive range, duration and stack cap' ].
	rangeMetres := aRange.
	maximumStacks := aCount.
	durationSeconds := seconds
]

{ #category : 'stats' }
CGTGPrecisionStrikeRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	| state |
	aContext sourceItem == aWeapon ifFalse: [ ^ #() ].
	state := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	(state isActiveAt: aBuild confirmedServerTime) ifFalse: [ ^ #() ].
	^ super
		statContributionsFor: aContext
		in: aBuild
		origin: aWeapon
]
