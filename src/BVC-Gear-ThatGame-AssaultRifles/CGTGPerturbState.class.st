"
Agitator’s holster time or active bonus expiry.
"
Class {
	#name : 'CGTGPerturbState',
	#superclass : 'CFObject',
	#instVars : [
		'holsteredAt',
		'bonusesUntil'
	],
	#category : 'BVC-Gear-ThatGame-AssaultRifles',
	#package : 'BVC-Gear-ThatGame-AssaultRifles'
}

{ #category : 'instance creation' }
CGTGPerturbState class >> bonusesUntil: aTime [
	^ self new initializeHolsteredAt: nil bonusesUntil: aTime
]

{ #category : 'instance creation' }
CGTGPerturbState class >> holsteredAt: aTime [
	^ self new initializeHolsteredAt: aTime bonusesUntil: nil
]

{ #category : 'testing' }
CGTGPerturbState >> hasBonusesAt: aTime [
	^ bonusesUntil notNil and: [ aTime < bonusesUntil ]
]

{ #category : 'initialization' }
CGTGPerturbState >> initializeHolsteredAt: aTime bonusesUntil: expiry [
	holsteredAt := aTime.
	bonusesUntil := expiry.
	^ self
]

{ #category : 'testing' }
CGTGPerturbState >> isPrimedAt: aTime [
	^ holsteredAt notNil and: [ aTime - holsteredAt >= 10 ]
]
