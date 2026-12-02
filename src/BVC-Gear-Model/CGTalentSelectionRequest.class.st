"
Requests an exact talent object for an item talent slot during generation.
"
Class {
	#name : 'CGTalentSelectionRequest',
	#superclass : 'CFObject',
	#instVars : [
		'slot',
		'talent'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGTalentSelectionRequest class >> slot: aSlot talent: aTalent [
	^ self new initializeSlot: aSlot talent: aTalent
]

{ #category : 'initialization' }
CGTalentSelectionRequest >> initializeSlot: aSlot talent: aTalent [
	(aSlot isKindOf: CGTalentSlot)
		ifFalse: [ self error: 'Expected a talent slot' ].
	(aTalent isKindOf: CGTalent) ifFalse: [ self error: 'Expected a Gear talent' ].
	slot := aSlot.
	talent := aTalent.
	^ self
]

{ #category : 'accessing' }
CGTalentSelectionRequest >> slot [
	^ slot
]

{ #category : 'accessing' }
CGTalentSelectionRequest >> talent [
	^ talent
]
