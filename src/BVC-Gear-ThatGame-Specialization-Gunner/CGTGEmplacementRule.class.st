Class {
	#name : 'CGTGEmplacementRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponHandling'
	],
	#category : 'BVC-Gear-ThatGame-Specialization-Gunner',
	#package : 'BVC-Gear-ThatGame-Specialization-Gunner'
}

{ #category : 'catalog' }
CGTGEmplacementRule >> catalogDependencies [
	^ super catalogDependencies , {weaponHandling}
]

{ #category : 'gameplay' }
CGTGEmplacementRule >> effectsFor: anEvent in: aBuild origin: aPerk [
	^ #()
]

{ #category : 'gameplay' }
CGTGEmplacementRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aPerk [
	(anEvent kind == #weaponMovement
		and: [ aBuild includesEquippedWeapon: anEvent source ])
		ifTrue: [ ^ anEvent mode == #stationary ifTrue: [ anEvent startsAt ] ].
	^ previous
]

{ #category : 'calculating' }
CGTGEmplacementRule >> statContributionsFor: aContext in: aBuild origin: aPerk [
	| stationarySince |
	(aBuild includesEquippedWeapon: aContext sourceItem) ifFalse: [ ^ #() ].
	stationarySince := aBuild ruleStateFor: self origin: aPerk.
	(stationarySince isNil or: [ aBuild confirmedServerTime - stationarySince < 1 ])
		ifTrue: [ ^ #() ].
	^ {CGStatContribution
			flat: 0.10
			to: weaponHandling
			scope: CGStatScope unrestricted}
]

{ #category : 'initialization' }
CGTGEmplacementRule >> weaponHandling: anAttribute [
	weaponHandling := anAttribute
]
