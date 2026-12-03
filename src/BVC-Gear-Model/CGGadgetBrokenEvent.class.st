Class {
	#name : 'CGGadgetBrokenEvent',
	#superclass : 'CGGameplayEvent',
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGGadgetBrokenEvent class >> confirmedFor: aGadget at: aTime [
	(aGadget notNil and: [ aGadget item isGadget ])
		ifFalse: [ self error: 'Expected the carried gadget that broke' ].
	^ self
		confirmed: #gadgetBroken
		source: aGadget
		target: nil
		at: aTime
]
