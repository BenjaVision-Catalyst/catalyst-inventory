Class {
	#name : 'CGTGCoverArmorRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'bonusArmor',
		'coverState',
		'bonusFraction'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay'
}

{ #category : 'initialization' }
CGTGCoverArmorRule >> bonusArmor: anAttribute state: aState fraction: aFraction [
	bonusArmor := anAttribute.
	coverState := aState.
	bonusFraction := aFraction
]

{ #category : 'catalog' }
CGTGCoverArmorRule >> catalogDependencies [
	^ super catalogDependencies , {bonusArmor}
]

{ #category : 'gameplay' }
CGTGCoverArmorRule >> effectsFor: anEvent in: aBuild origin: aPerk [
	^ #()
]

{ #category : 'calculating' }
CGTGCoverArmorRule >> statContributionsFor: aContext in: aBuild origin: aPerk [
	(aBuild coverObservation
		ifNil: [ nil ]
		ifNotNil: [ :observation | observation factAt: #coverState ]) == coverState
		ifFalse: [ ^ #() ].
	^ {CGStatContribution
			flat: bonusFraction
			to: bonusArmor
			scope: CGStatScope unrestricted}
]
