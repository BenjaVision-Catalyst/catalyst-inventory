Class {
	#name : 'CGGadgetThreatEntryEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'threatKind'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGGadgetThreatEntryEvent class >> confirmedFor: aGadget threat: anObject kind: aKind at: aTime [
	(aGadget notNil and: [ aGadget item isGadget ])
		ifFalse: [ self error: 'Expected the deployed gadget whose area the threat entered' ].
	(anObject notNil
		and: [ (#(mortar enemyGadget) includes: aKind) and: [ anObject ~~ aGadget ] ])
		ifFalse: [ self error: 'Expected a confirmed mortar or hostile gadget' ].
	^ (self
		confirmed: #gadgetThreatEnteredArea
		source: aGadget
		target: anObject
		at: aTime) initializeThreatKind: aKind
]

{ #category : 'accessing' }
CGGadgetThreatEntryEvent >> factAt: aName [
	aName == #threatKind ifTrue: [ ^ threatKind ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGGadgetThreatEntryEvent >> initializeThreatKind: aKind [
	threatKind := aKind.
	^ self
]
