Class {
	#name : 'CGMarkedHitExpertise',
	#superclass : 'CGGadgetExpertise',
	#category : 'BVC-Gear-Model-Progression',
	#package : 'BVC-Gear-Model',
	#tag : 'Progression'
}

{ #category : 'calculation' }
CGMarkedHitExpertise >> markedHitMultiplierAtLevel: aLevel whenMarked: aBoolean [
	^ aBoolean ifTrue: [ 1 + (self fractionAtLevel: aLevel) ] ifFalse: [ 1 ]
]
