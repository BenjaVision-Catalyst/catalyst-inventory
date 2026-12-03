Class {
	#name : 'CGGadgetAimStateEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'aiming'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGGadgetAimStateEvent class >> confirmedFrom: aGadget by: aWearer aiming: aBoolean at: aTime [
	(aGadget notNil
		and: [ aGadget item isGadget
				and: [ aWearer notNil and: [ #(true false) includes: aBoolean ] ] ])
		ifFalse: [ self error: 'Expected confirmed gadget aiming and its wearer' ].
	^ (self
		confirmed: #gadgetAimChanged
		source: aGadget
		target: aWearer
		at: aTime) initializeAiming: aBoolean
]

{ #category : 'accessing' }
CGGadgetAimStateEvent >> factAt: aName [
	aName == #aiming ifTrue: [ ^ aiming ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGGadgetAimStateEvent >> initializeAiming: aBoolean [
	aiming := aBoolean.
	^ self
]
