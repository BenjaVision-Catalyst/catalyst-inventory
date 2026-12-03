Class {
	#name : 'CGCombatModeChangedEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'mode'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGCombatModeChangedEvent class >> confirmed: aMode at: time [
	self validateCombatMode: aMode.
	^ (self
		confirmed: #combatModeChanged
		source: nil
		target: nil
		at: time) initializeMode: aMode
]

{ #category : 'accessing' }
CGCombatModeChangedEvent >> factAt: aName [
	aName == #combatMode ifTrue: [ ^ mode ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGCombatModeChangedEvent >> initializeMode: aMode [
	mode := aMode.
	^ self
]
