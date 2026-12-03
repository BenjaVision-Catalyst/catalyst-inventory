Class {
	#name : 'CGGadgetInteractionEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'alternateGadget'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGGadgetInteractionEvent class >> confirmedKind: aKind for: aGadget alternate: anotherGadget at: aTime [
	((#(gadgetUsed gadgetCancelled) includes: aKind)
		and: [ aGadget notNil and: [ aGadget item isGadget ] ])
		ifFalse: [ self error: 'Expected a confirmed use or cancellation of a gadget' ].
	(anotherGadget notNil
		and: [ anotherGadget == aGadget or: [ anotherGadget item isGadget not ] ])
		ifTrue: [ self error: 'The alternate must be a different gadget' ].
	^ (self
		confirmed: aKind
		source: aGadget
		target: nil
		at: aTime) initializeAlternate: anotherGadget
]

{ #category : 'accessing' }
CGGadgetInteractionEvent >> factAt: aName [
	aName == #alternateGadget ifTrue: [ ^ alternateGadget ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGGadgetInteractionEvent >> initializeAlternate: anotherGadget [
	alternateGadget := anotherGadget
]
