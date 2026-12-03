Class {
	#name : 'CGCombatRosterEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'enemies'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGCombatRosterEvent class >> confirmedEnemies: someEnemies for: aWearer at: aTime [
	| roster actors |
	roster := someEnemies asArray copy.
	actors := roster collect: #actor.
	(aWearer notNil
		and: [ (actors noneSatisfy: [ :actor | actor isNil or: [ actor == aWearer ] ])
				and: [ actors asIdentitySet size = actors size ] ])
		ifFalse: [ self error: 'Expected distinct hostile actors and a wearer' ].
	^ (self
		confirmed: #combatRosterObserved
		source: aWearer
		target: nil
		at: aTime) initializeEnemies: roster
]

{ #category : 'accessing' }
CGCombatRosterEvent >> factAt: aName [
	aName == #combatEnemies ifTrue: [ ^ enemies copy ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGCombatRosterEvent >> initializeEnemies: aRoster [
	enemies := aRoster
]
