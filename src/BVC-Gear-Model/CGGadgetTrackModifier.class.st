"
A fitted gadget modification contributes an attribute value to one stat track.
"
Class {
	#name : 'CGGadgetTrackModifier',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'track',
		'attribute',
		'operation'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'initialization' }
CGGadgetTrackModifier >> attribute: anAttribute operation: anOperation [
	(#(flat relative) includes: anOperation)
		ifFalse: [ self error: 'Expected a flat or relative gadget modifier' ].
	attribute := anAttribute.
	operation := anOperation
]

{ #category : 'catalog' }
CGGadgetTrackModifier >> catalogDependencies [
	^ super catalogDependencies
		, {attribute.
				track}
]

{ #category : 'gameplay' }
CGGadgetTrackModifier >> effectsFor: anEvent in: aBuild origin: anOrigin [
	^ #()
]

{ #category : 'gadget stats' }
CGGadgetTrackModifier >> gadgetStatBonusFor: aTrack base: aMagnitude fitting: aFitting [
	| value |
	track == aTrack ifFalse: [ ^ 0 ].
	value := aFitting attributeValues
			detect: [ :each | each attribute == attribute ]
			ifNone: [ ^ 0 ].
	^ operation == #relative
		ifTrue: [ aMagnitude * value magnitude ]
		ifFalse: [ value magnitude ]
]

{ #category : 'initialization' }
CGGadgetTrackModifier >> track: aStatTrack [
	track := aStatTrack
]
