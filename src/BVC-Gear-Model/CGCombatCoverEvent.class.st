Class {
	#name : 'CGCombatCoverEvent',
	#superclass : 'CGCoverChangedEvent',
	#instVars : [
		'inCombat',
		'premadeParty'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGCombatCoverEvent class >> confirmedFor: aWearer state: aPosition allies: someAllies inCombat: isFighting premadeParty: isPremade combatMode: aMode at: aTime [
	((isFighting == true or: [ isFighting == false ])
		and: [ isPremade == true or: [ isPremade == false ] ])
		ifFalse: [ self error: 'Expected confirmed combat and premade party flags' ].
	^ (self
		confirmedFor: aWearer
		state: aPosition
		allies: someAllies
		combatMode: aMode
		at: aTime) initializeInCombat: isFighting premadeParty: isPremade
]

{ #category : 'accessing' }
CGCombatCoverEvent >> factAt: aName [
	aName == #inCombat ifTrue: [ ^ inCombat ].
	aName == #premadeParty ifTrue: [ ^ premadeParty ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGCombatCoverEvent >> initializeInCombat: isFighting premadeParty: isPremade [
	inCombat := isFighting.
	premadeParty := isPremade
]
