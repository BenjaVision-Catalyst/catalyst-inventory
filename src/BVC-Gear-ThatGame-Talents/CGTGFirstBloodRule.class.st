"
Spends the first shots after an out-of-combat start or full reload from empty.
"
Class {
	#name : 'CGTGFirstBloodRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'preparedShots',
		'minimumMagnification'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'gameplay' }
CGTGFirstBloodRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| remaining magnification |
	(anEvent source == aWeapon and: [ anEvent shotHitEnemy ]) ifFalse: [ ^ #() ].
	remaining := aBuild ruleStateFor: self origin: aWeapon.
	remaining ifNil: [ ^ #() ].
	magnification := (anEvent factAt: #scopeMagnification) ifNil: [ ^ #() ].
	magnification < minimumMagnification ifTrue: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #useHeadshotDamage
			target: aWeapon
			value: nil
			confirms: #weaponHit}
]

{ #category : 'testing' }
CGTGFirstBloodRule >> fullyReloadsFromEmpty: anEvent [
	| capacity |
	(anEvent kind == #weaponReloaded
		and: [ (anEvent factAt: #roundsBeforeReload) == 0 ]) ifFalse: [ ^ false ].
	capacity := anEvent factAt: #magazineCapacity.
	^ capacity notNil and: [ (anEvent factAt: #roundsAfterReload) = capacity ]
]

{ #category : 'encounter state' }
CGTGFirstBloodRule >> nextStateAfter: anEvent state: remaining origin: aWeapon [
	anEvent source == aWeapon ifFalse: [ ^ remaining ].
	(anEvent kind == #weaponStartedOutOfCombat
		or: [ self fullyReloadsFromEmpty: anEvent ]) ifTrue: [ ^ preparedShots ].
	(anEvent kind == #weaponShot and: [ remaining notNil ])
		ifFalse: [ ^ remaining ].
	^ remaining > 1 ifTrue: [ remaining - 1 ]
]

{ #category : 'configuring' }
CGTGFirstBloodRule >> preparedShots: aCount minimumMagnification: aMagnification [
	self requireCatalogDraft.
	CGAttributeValue validateMagnitude: aMagnification.
	(aCount isInteger and: [ aCount > 0 and: [ aMagnification > 0 ] ])
		ifFalse: [ self error: 'First Blood needs a positive shot count and magnification' ].
	preparedShots := aCount.
	minimumMagnification := aMagnification
]
