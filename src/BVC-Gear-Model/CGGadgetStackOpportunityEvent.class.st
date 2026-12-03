"
Confirms a gadget’s opportunity to gain one combat stack.
"
Class {
	#name : 'CGGadgetStackOpportunityEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'inCombat'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGGadgetStackOpportunityEvent class >> confirmedFor: aGadget inCombat: aBoolean at: aTime [
	(aGadget notNil and: [ aGadget item isGadget ])
		ifFalse: [ self error: 'Expected a carried gadget' ].
	(#(true false) includes: aBoolean)
		ifFalse: [ self error: 'Expected the confirmed combat state' ].
	^ (self
		confirmed: #gadgetStackOpportunity
		source: aGadget
		target: nil
		at: aTime) initializeInCombat: aBoolean
]

{ #category : 'facts' }
CGGadgetStackOpportunityEvent >> factAt: aName [
	aName == #inCombat ifTrue: [ ^ inCombat ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGGadgetStackOpportunityEvent >> initializeInCombat: aBoolean [
	inCombat := aBoolean.
	^ self
]
