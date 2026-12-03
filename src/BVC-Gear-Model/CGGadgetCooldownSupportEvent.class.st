"
Confirms delivery of an issued cooldown support effect to one recipient's build.
"
Class {
	#name : 'CGGadgetCooldownSupportEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'support'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGGadgetCooldownSupportEvent class >> confirmed: anOffer for: aRecipient at: aTime [
	(anOffer event notNil
		and: [ anOffer cooldownSupportSeconds notNil
				and: [ aRecipient == anOffer target and: [ aTime >= anOffer event time ] ] ])
		ifFalse: [ self error: 'Expected issued cooldown support for this recipient' ].
	^ (self
		confirmed: #gadgetCooldownSupportReceived
		source: anOffer event source
		target: aRecipient
		at: aTime) initializeSupport: anOffer
]

{ #category : 'gameplay' }
CGGadgetCooldownSupportEvent >> encounterEffectsIn: aBuild [
	(aBuild gameplayOutcomes
		anySatisfy: [ :outcome | (outcome event factAt: #cooldownSupport) == support ])
		ifTrue: [ ^ #() ].
	^ (aBuild coolingGadgetsAt: self time)
		flatCollect: [ :gadget | 
			| timer seconds |
			timer := aBuild currentGadgetCooldownFor: gadget.
			seconds := support secondsForCooldown: timer.
			seconds <= 0
				ifTrue: [ #() ]
				ifFalse: [ {(CGGadgetCooldownReduction
							of: gadget
							seconds: seconds
							token: timer resetToken)
							issuedFrom: self
							origin: support origin
							rule: support rule} ] ]
]

{ #category : 'facts' }
CGGadgetCooldownSupportEvent >> factAt: aName [
	aName == #cooldownSupport ifTrue: [ ^ support ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGGadgetCooldownSupportEvent >> initializeSupport: anOffer [
	support := anOffer.
	^ self
]
