Class {
	#name : 'CGTGFaradayFieldRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame-Specialization-Technician',
	#package : 'BVC-Gear-ThatGame-Specialization-Technician'
}

{ #category : 'gameplay' }
CGTGFaradayFieldRule >> effectsFor: anEvent in: aBuild origin: aPerk [
	^ #()
]

{ #category : 'gameplay' }
CGTGFaradayFieldRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aPerk [
	| selection fields gadget |
	selection := aBuild activeSpecializationSelection.
	fields := (previous notNil and: [ previous first == selection ])
			ifTrue: [ previous second ]
			ifFalse: [ IdentityDictionary new ].
	gadget := anEvent source.
	(anEvent kind == #gadgetFieldObserved
		and: [ (aBuild includesEquippedGadget: gadget)
				and: [ aBuild isGadgetDeployed: gadget ] ])
		ifTrue: [ ^ {selection.
				fields copy
					at: gadget put: anEvent;
					yourself} ].
	((#(gadgetDeploymentEnded gadgetBroken gadgetDetonated gadgetCancelled)
		includes: anEvent kind) and: [ fields includesKey: gadget ])
		ifTrue: [ ^ {selection.
				fields copy
					removeKey: gadget;
					yourself} ].
	^ previous
]

{ #category : 'calculating' }
CGTGFaradayFieldRule >> statusImmunitiesFor: anActor in: aBuild origin: aPerk [
	| state |
	state := aBuild ruleStateFor: self origin: aPerk.
	(state isNil or: [ state first ~~ aBuild activeSpecializationSelection ])
		ifTrue: [ ^ #() ].
	state second
		keysAndValuesDo: [ :gadget :observation | 
			((aBuild includesEquippedGadget: gadget)
				and: [ (aBuild isGadgetDeployed: gadget)
						and: [ (aBuild confirmedGadgetDeploymentStartedAt: gadget) <= observation time
								and: [ (observation factAt: #disrupted) == false
										and: [ (observation factAt: #partyDistances)
												anySatisfy: [ :entry | entry key == anActor and: [ entry value <= 5 ] ] ] ] ] ])
				ifTrue: [ ^ #(shock disrupt) ] ].
	^ #()
]
