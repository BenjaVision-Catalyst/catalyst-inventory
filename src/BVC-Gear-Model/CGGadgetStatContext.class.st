Class {
	#name : 'CGGadgetStatContext',
	#superclass : 'CGStatContext',
	#instVars : [
		'gadgetTier'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGGadgetStatContext class >> sourceItem: aGadget recipient: anActor effectiveTier: aTier [
	CGGameplayEvent validateGadgetTier: aTier.
	(aGadget notNil and: [ aGadget item isGadget ])
		ifFalse: [ self error: 'Expected the carried gadget whose stats are being calculated' ].
	^ (self sourceItem: aGadget recipient: anActor) initializeGadgetTier: aTier
]

{ #category : 'accessing' }
CGGadgetStatContext >> gadgetTier [
	^ gadgetTier
]

{ #category : 'initialization' }
CGGadgetStatContext >> initializeGadgetTier: aTier [
	gadgetTier := aTier
]
