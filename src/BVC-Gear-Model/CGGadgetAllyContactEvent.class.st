Class {
	#name : 'CGGadgetAllyContactEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'gadgetTier'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGGadgetAllyContactEvent class >> confirmedFrom: aGadget to: anAlly tier: aTier at: aTime [
	(aGadget notNil and: [ aGadget item isGadget and: [ anAlly notNil ] ])
		ifFalse: [ self error: 'Expected a gadget and its confirmed allied contact' ].
	aTier ~~ #overcharge ifTrue: [ self validateGadgetTier: aTier ].
	^ (self
		confirmed: #gadgetAllyContact
		source: aGadget
		target: anAlly
		at: aTime) initializeGadgetTier: aTier
]

{ #category : 'accessing' }
CGGadgetAllyContactEvent >> factAt: aName [
	aName == #gadgetTier ifTrue: [ ^ gadgetTier ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGGadgetAllyContactEvent >> initializeGadgetTier: aTier [
	gadgetTier := aTier.
	^ self
]
