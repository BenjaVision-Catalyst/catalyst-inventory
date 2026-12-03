"
Reports ordered recipient distances around owned deployed gadgets.
"
Class {
	#name : 'CGGadgetSupportObservedEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'groups'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGGadgetSupportObservedEvent class >> confirmedFor: aWearer around: gadgetDistances at: aTime [
	aWearer ifNil: [ self error: 'Expected the observed gadget owner' ].
	^ (self
		confirmed: #gadgetSupportObserved
		source: aWearer
		target: nil
		at: aTime) initializeAround: gadgetDistances
]

{ #category : 'facts' }
CGGadgetSupportObservedEvent >> factAt: aName [
	aName == #gadgetDistances
		ifTrue: [ ^ groups
				collect: [ :group | group key -> (group value collect: [ :entry | entry key -> entry value ]) ] ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGGadgetSupportObservedEvent >> initializeAround: gadgetDistances [
	| seen |
	gadgetDistances isSequenceable
		ifFalse: [ self error: 'Expected ordered gadget observations' ].
	seen := IdentitySet new.
	groups := gadgetDistances asArray
			collect: [ :entry | 
				| gadget |
				gadget := entry key.
				(gadget isNil or: [ gadget item isGadget not or: [ seen includes: gadget ] ])
					ifTrue: [ self error: 'Expected one observation for each carried gadget' ].
				seen add: gadget.
				gadget -> (CGNearbyEnemies validatedDistances: entry value) ].
	^ self
]
