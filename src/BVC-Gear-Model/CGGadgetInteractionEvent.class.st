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
	((#(gadgetUsed gadgetCancelled gadgetTargetChanged gadgetRepaired)
		includes: aKind) and: [ aGadget notNil and: [ aGadget item isGadget ] ])
		ifFalse: [ self error: 'Expected a confirmed gadget interaction' ].
	(anotherGadget notNil
		and: [ (#(gadgetUsed gadgetCancelled) includes: aKind) not
				or: [ anotherGadget == aGadget or: [ anotherGadget item isGadget not ] ] ])
		ifTrue: [ self error: 'The alternate must be a different gadget' ].
	^ (self
		confirmed: aKind
		source: aGadget
		target: nil
		at: aTime) initializeAlternate: anotherGadget
]

{ #category : 'instance creation' }
CGGadgetInteractionEvent class >> confirmedKind: aKind for: aGadget at: aTime [
	^ self
		confirmedKind: aKind
		for: aGadget
		alternate: nil
		at: aTime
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
