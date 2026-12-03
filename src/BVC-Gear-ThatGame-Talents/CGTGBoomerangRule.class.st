"
Requests a round return on a qualifying critical hit and spends the confirmed return on the next shot.
"
Class {
	#name : 'CGTGBoomerangRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'returnChance',
		'shotBonus'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'catalog' }
CGTGBoomerangRule >> catalogDependencies [
	^ {shotBonus}
]

{ #category : 'gameplay' }
CGTGBoomerangRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| sample |
	anEvent source == aWeapon ifFalse: [ ^ #() ].
	anEvent kind == #weaponShot
		ifTrue: [ ^ (aBuild ruleStateFor: self origin: aWeapon) == true
				ifTrue: [ {CGGameplayEffect modifyShotDamageOf: aWeapon with: shotBonus} ]
				ifFalse: [ #() ] ].
	(anEvent kind == #weaponHit
		and: [ anEvent target notNil and: [ (anEvent factAt: #critical) == true ] ])
		ifFalse: [ ^ #() ].
	sample := (anEvent factAt: #refillSample) ifNil: [ ^ #() ].
	sample < returnChance ifFalse: [ ^ #() ].
	^ {CGGameplayEffect restoreMagazineRoundOf: aWeapon}
]

{ #category : 'encounter state' }
CGTGBoomerangRule >> nextStateAfter: anEvent state: wasArmed origin: aWeapon [
	| cause |
	anEvent source == aWeapon ifFalse: [ ^ wasArmed ].
	anEvent kind == #weaponShot ifTrue: [ ^ nil ].
	anEvent kind == #magazineRoundsRestored ifFalse: [ ^ wasArmed ].
	cause := anEvent cause.
	(cause notNil and: [ cause rule == self and: [ cause origin == aWeapon ] ])
		ifTrue: [ ^ true ].
	^ wasArmed
]

{ #category : 'configuring' }
CGTGBoomerangRule >> returnChance: aChance shotBonus: aContribution [
	self requireCatalogDraft.
	CGAttributeValue validateMagnitude: aChance.
	(aChance between: 0 and: 1)
		ifFalse: [ self error: 'A round return chance must be between zero and one' ].
	returnChance := aChance.
	shotBonus := aContribution
]
