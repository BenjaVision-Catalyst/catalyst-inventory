"
Defines one gadget stat, its tier adjustments and the resolved value where documented.
"
Class {
	#name : 'CGGadgetStatTrack',
	#superclass : 'CGLabelledCatalogDefinition',
	#instVars : [
		'unit',
		'baseMagnitude',
		'tierAdjustments'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGGadgetStatTrack class >> named: aLabel unit: aUnit base: aMagnitude tiers: someAdjustments [
	^ self new
		label: aLabel;
		initializeUnit: aUnit
			base: aMagnitude
			tiers: someAdjustments
]

{ #category : 'tier values' }
CGGadgetStatTrack >> adjustmentAtTier: aTier [
	| index |
	aTier == 0 ifTrue: [ ^ #unchanged ].
	aTier == #overcharge
		ifTrue: [ index := 7 ]
		ifFalse: [ (aTier isInteger and: [ aTier between: 1 and: 6 ])
				ifFalse: [ self error: 'Invalid gadget tier' ].
			index := aTier ].
	^ (tierAdjustments at: index) copy
]

{ #category : 'accessing' }
CGGadgetStatTrack >> baseMagnitude [
	^ baseMagnitude
]

{ #category : 'initialization' }
CGGadgetStatTrack >> initializeUnit: aUnit base: aMagnitude tiers: someAdjustments [
	self requireCatalogDraft.
	(aUnit isNil or: [ aUnit isSymbol ])
		ifFalse: [ self error: 'Expected a stat unit' ].
	aMagnitude ifNotNil: [ CGAttributeValue validateMagnitude: aMagnitude ].
	someAdjustments size = 7
		ifFalse: [ self error: 'Specify six tier adjustments and one Overcharge adjustment' ].
	someAdjustments do: [ :entry | self validateAdjustment: entry ].
	unit := aUnit.
	baseMagnitude := aMagnitude.
	tierAdjustments := someAdjustments asArray collect: #copy.
	^ self
]

{ #category : 'tier values' }
CGGadgetStatTrack >> magnitudeAtTier: aTier [
	| adjustment |
	adjustment := self adjustmentAtTier: aTier.
	baseMagnitude ifNil: [ ^ nil ].
	adjustment == #unchanged ifTrue: [ ^ baseMagnitude ].
	(adjustment isNil or: [ adjustment isString ]) ifTrue: [ ^ nil ].
	adjustment first == #relative
		ifTrue: [ ^ baseMagnitude * (1 + adjustment second) ].
	adjustment first == #flat ifTrue: [ ^ baseMagnitude + adjustment second ].
	^ baseMagnitude / (1 + adjustment second)
]

{ #category : 'catalog authoring' }
CGGadgetStatTrack >> requiresCatalogRegistration [
	^ false
]

{ #category : 'tier values' }
CGGadgetStatTrack >> secondsAtTier: aTier additionalHaste: aHaste [
	| adjustment duration totalHaste |
	CGAttributeValue validateMagnitude: aHaste.
	aHaste > -1
		ifFalse: [ self error: 'Gadget haste must be greater than minus one' ].
	adjustment := self adjustmentAtTier: aTier.
	(adjustment isArray and: [ adjustment first == #haste ])
		ifTrue: [ totalHaste := adjustment second + aHaste.
			totalHaste > -1
				ifFalse: [ self error: 'Combined gadget haste must be greater than minus one' ].
			^ baseMagnitude ifNotNil: [ baseMagnitude / (1 + totalHaste) ] ].
	duration := self magnitudeAtTier: aTier.
	^ duration ifNotNil: [ duration / (1 + aHaste) ]
]

{ #category : 'accessing' }
CGGadgetStatTrack >> unit [
	^ unit
]

{ #category : 'validation' }
CGGadgetStatTrack >> validateAdjustment: anEntry [
	(anEntry isNil or: [ anEntry == #unchanged or: [ anEntry isString ] ])
		ifTrue: [ ^ self ].
	(anEntry isArray
		and: [ anEntry size = 2 and: [ #(relative flat haste) includes: anEntry first ] ])
		ifFalse: [ self error: 'Expected a documented gadget tier adjustment' ].
	CGAttributeValue validateMagnitude: anEntry second.
	(anEntry first == #haste and: [ anEntry second <= -1 ])
		ifTrue: [ self error: 'A haste adjustment must be greater than minus one' ]
]
