"
Counts single-target pellet hits and amplifies the next shot.
"
Class {
	#name : 'CGTGBrazenRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage',
		'minimumPellets',
		'maximumPellets',
		'pveRate',
		'pvpRate'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'catalog' }
CGTGBrazenRule >> catalogDependencies [
	^ {weaponDamage}
]

{ #category : 'gameplay' }
CGTGBrazenRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| pellets mode rate |
	(anEvent kind == #weaponShot and: [ anEvent source == aWeapon ])
		ifFalse: [ ^ #() ].
	pellets := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	mode := (anEvent factAt: #combatMode) ifNil: [ ^ #() ].
	rate := mode == #pve ifTrue: [ pveRate ] ifFalse: [ pvpRate ].
	^ {CGGameplayEffect
			modifyShotDamageOf: aWeapon
			with: (CGStatContribution
					amplifier: 1 + (pellets * rate)
					to: weaponDamage
					scope: CGStatScope equippedItem)}
]

{ #category : 'configuring' }
CGTGBrazenRule >> minimumPellets: aMinimum maximumPellets: aMaximum [
	self requireCatalogDraft.
	(aMinimum isInteger
		and: [ aMaximum isInteger and: [ aMinimum > 0 and: [ aMaximum >= aMinimum ] ] ])
		ifFalse: [ self error: 'A pellet threshold needs positive, ordered counts' ].
	minimumPellets := aMinimum.
	maximumPellets := aMaximum
]

{ #category : 'encounter state' }
CGTGBrazenRule >> nextStateAfter: anEvent state: previousPellets origin: aWeapon [
	| pellets |
	(anEvent kind == #weaponShot and: [ anEvent source == aWeapon ])
		ifFalse: [ ^ previousPellets ].
	anEvent shotHitEnemy ifFalse: [ ^ nil ].
	pellets := (anEvent factAt: #pelletsOnTarget) ifNil: [ ^ nil ].
	^ pellets >= minimumPellets ifTrue: [ pellets min: maximumPellets ]
]

{ #category : 'configuring' }
CGTGBrazenRule >> pveRate: aPvERate pvpRate: aPvPRate [
	self requireCatalogDraft.
	CGAttributeValue validateMagnitude: aPvERate.
	CGAttributeValue validateMagnitude: aPvPRate.
	(aPvERate >= 0 and: [ aPvPRate >= 0 ])
		ifFalse: [ self error: 'A pellet bonus cannot be negative' ].
	pveRate := aPvERate.
	pvpRate := aPvPRate
]

{ #category : 'configuring' }
CGTGBrazenRule >> weaponDamage: anAttribute [
	self requireCatalogDraft.
	weaponDamage := anAttribute
]
