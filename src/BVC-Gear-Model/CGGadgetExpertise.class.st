Class {
	#name : 'CGGadgetExpertise',
	#superclass : 'CFObject',
	#instVars : [
		'fractionPerLevel'
	],
	#category : 'BVC-Gear-Model-Progression',
	#package : 'BVC-Gear-Model',
	#tag : 'Progression'
}

{ #category : 'instance creation' }
CGGadgetExpertise class >> perLevel: aFraction [
	^ self new initializeFractionPerLevel: aFraction
]

{ #category : 'catalog' }
CGGadgetExpertise >> catalogDependencies [
	^ #()
]

{ #category : 'calculation' }
CGGadgetExpertise >> fractionAtLevel: aLevel [
	^ fractionPerLevel * aLevel
]

{ #category : 'initialization' }
CGGadgetExpertise >> initializeFractionPerLevel: aFraction [
	CGAttributeValue validateMagnitude: aFraction.
	aFraction < 0
		ifTrue: [ self error: 'Expertise needs a nonnegative bonus per level' ].
	fractionPerLevel := aFraction.
	^ self
]

{ #category : 'calculation' }
CGGadgetExpertise >> markedHitMultiplierAtLevel: aLevel whenMarked: aBoolean [
	^ 1
]

{ #category : 'calculation' }
CGGadgetExpertise >> statBonusFor: aTrack atLevel: aLevel [
	^ 0
]
