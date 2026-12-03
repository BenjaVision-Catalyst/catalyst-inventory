"
Uses the confirmed defeat sample to decide a magazine refill.
"
Class {
	#name : 'CGTGSalvageRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'refillChance'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'gameplay' }
CGTGSalvageRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| sample |
	(anEvent isWeaponDefeatFrom: aWeapon) ifFalse: [ ^ #() ].
	sample := (anEvent factAt: #refillSample) ifNil: [ ^ #() ].
	sample < refillChance ifFalse: [ ^ #() ].
	^ {CGGameplayEffect refillMagazineOf: aWeapon}
]

{ #category : 'configuring' }
CGTGSalvageRule >> refillChance: aFraction [
	self requireCatalogDraft.
	CGAttributeValue validateMagnitude: aFraction.
	(aFraction between: 0 and: 1)
		ifFalse: [ self error: 'A refill chance must be between zero and one' ].
	refillChance := aFraction
]
