Class {
	#name : 'CGTGPassiveStatRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'bonuses'
	],
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'initialization' }
CGTGPassiveStatRule >> addBonuses: contributions [
	bonuses := bonuses , contributions asArray
]

{ #category : 'initialization' }
CGTGPassiveStatRule >> bonuses: contributions [
	bonuses := contributions asArray copy
]

{ #category : 'validation' }
CGTGPassiveStatRule >> catalogDependencies [
	^ bonuses flatCollect: #catalogDependencies
]

{ #category : 'gameplay' }
CGTGPassiveStatRule >> effectsFor: anEvent in: aBuild origin: anOrigin [
	^ #()
]

{ #category : 'stats' }
CGTGPassiveStatRule >> statContributionsFor: aContext in: aBuild origin: anOrigin [
	^ bonuses copy
]
