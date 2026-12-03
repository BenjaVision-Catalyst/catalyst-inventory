"
Confirms a gadget cooldown with the server’s resolved tier and haste.
"
Class {
	#name : 'CGGadgetCooldownStartedEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'tier',
		'haste'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGGadgetCooldownStartedEvent class >> confirmedFor: aGadget tier: aTier haste: aHaste at: aTime [
	(aGadget notNil and: [ aGadget item isGadget ])
		ifFalse: [ self error: 'Expected the cooling gadget' ].
	^ (self
		confirmed: #gadgetCooldownStarted
		source: aGadget
		target: nil
		at: aTime) initializeTier: aTier haste: aHaste
]

{ #category : 'facts' }
CGGadgetCooldownStartedEvent >> factAt: aName [
	aName == #gadgetTier ifTrue: [ ^ tier ].
	aName == #gadgetHaste ifTrue: [ ^ haste ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGGadgetCooldownStartedEvent >> initializeTier: aTier haste: aHaste [
	(aTier == #overcharge or: [ aTier isInteger and: [ aTier between: 0 and: 6 ] ])
		ifFalse: [ self error: 'Expected a confirmed gadget tier' ].
	CGAttributeValue validateMagnitude: aHaste.
	aHaste > -1
		ifFalse: [ self error: 'Gadget haste must be greater than minus one' ].
	tier := aTier.
	haste := aHaste.
	^ self
]
