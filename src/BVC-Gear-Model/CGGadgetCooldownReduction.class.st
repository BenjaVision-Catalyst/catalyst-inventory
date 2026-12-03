"
Requests a reduction to the exact gadget cooldown that was observed.
"
Class {
	#name : 'CGGadgetCooldownReduction',
	#superclass : 'CGGameplayEffect',
	#instVars : [
		'seconds'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGGadgetCooldownReduction class >> of: aGadget seconds: aDuration token: aToken [
	CGAttributeValue validateMagnitude: aDuration.
	(aDuration > 0 and: [ aToken notNil ])
		ifFalse: [ self error: 'Expected seconds and a cooldown token' ].
	^ (self
		kind: #reduceGadgetCooldown
		target: aGadget
		value: aToken
		confirms: #gadgetCooldownReduced) initializeSeconds: aDuration
]

{ #category : 'cooldown effects' }
CGGadgetCooldownReduction >> cooldownReductionSeconds [
	^ seconds
]

{ #category : 'initialization' }
CGGadgetCooldownReduction >> initializeSeconds: aDuration [
	seconds := aDuration.
	^ self
]
