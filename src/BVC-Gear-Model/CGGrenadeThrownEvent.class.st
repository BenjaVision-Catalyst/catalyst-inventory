Class {
	#name : 'CGGrenadeThrownEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'gadgetTier',
		'combatMode'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGGrenadeThrownEvent class >> confirmedFor: aWearer grenade: aGrenade gadgetTier: tier combatMode: mode at: time [
	(aWearer isNil or: [ aGrenade isNil ])
		ifTrue: [ self error: 'Expected a thrower and grenade' ].
	self validateGadgetTier: tier.
	self validateCombatMode: mode.
	^ (self
		confirmed: #grenadeThrown
		source: aWearer
		target: aGrenade
		at: time) initializeGadgetTier: tier combatMode: mode
]

{ #category : 'accessing' }
CGGrenadeThrownEvent >> factAt: name [
	name == #gadgetTier ifTrue: [ ^ gadgetTier ].
	name == #combatMode ifTrue: [ ^ combatMode ].
	^ super factAt: name
]

{ #category : 'initialization' }
CGGrenadeThrownEvent >> initializeGadgetTier: tier combatMode: mode [
	gadgetTier := tier.
	combatMode := mode.
	^ self
]
