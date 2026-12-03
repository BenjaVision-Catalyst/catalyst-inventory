Class {
	#name : 'CGGadgetSpec',
	#superclass : 'CGItemSpec',
	#instVars : [
		'expertiseConfiguration',
		'overchargeRule'
	],
	#category : 'BVC-Gear-Model-Catalog',
	#package : 'BVC-Gear-Model',
	#tag : 'Catalog'
}

{ #category : 'building' }
CGGadgetSpec >> configureDefinition: aGadget [
	super configureDefinition: aGadget.
	expertiseConfiguration
		ifNotNil: [ aGadget expertise: (expertiseConfiguration value: aGadget) ].
	overchargeRule ifNotNil: [ aGadget overchargeRule: overchargeRule ]
]

{ #category : 'authoring' }
CGGadgetSpec >> expertiseBonus: aFraction on: aLabel [
	expertiseConfiguration := [ :gadget | 
		CGGadgetTrackExpertise
			track: (gadget statTrackNamed: aLabel)
			perLevel: aFraction ]
]

{ #category : 'authoring' }
CGGadgetSpec >> markedHitExpertiseBonus: aFraction [
	expertiseConfiguration := [ :gadget | CGMarkedHitExpertise perLevel: aFraction ]
]

{ #category : 'authoring' }
CGGadgetSpec >> overchargeRule: aRule [
	overchargeRule := aRule
]
