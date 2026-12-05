"
The realized value of an attribute slot on an item instance.
"
Class {
	#name : 'CGAttributeRoll',
	#superclass : 'CFObject',
	#instVars : [
		'slot',
		'value',
		'generationBounds'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGAttributeRoll class >> slot: aSlot value: anAttributeValue [
	^ self new initializeSlot: aSlot value: anAttributeValue
]

{ #category : 'accessing' }
CGAttributeRoll >> generationBounds [
	^ generationBounds ifNotNil: #copy
]

{ #category : 'initialization' }
CGAttributeRoll >> generationBounds: aRange [
	generationBounds ifNotNil: [ self error: 'Generation bounds are already set' ].
	generationBounds := aRange asArray copy
]

{ #category : 'accessing' }
CGAttributeRoll >> generationMaximum [
	^ generationBounds ifNil: [ self hardMaximum ] ifNotNil: #second
]

{ #category : 'accessing' }
CGAttributeRoll >> hardMaximum [
	^ slot hardMaximumFor: value attribute
]

{ #category : 'descriptions' }
CGAttributeRoll >> hardMaximumDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #hardMaximum;
		label: 'Hard maximum';
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CGAttributeRoll >> initializeSlot: aSlot value: anAttributeValue [
	(aSlot isKindOf: CGAttributeSlot)
		ifFalse: [ self error: 'Expected an attribute slot' ].
	(anAttributeValue isKindOf: CGAttributeValue)
		ifFalse: [ self error: 'Expected an attribute value' ].
	anAttributeValue magnitude > (aSlot hardMaximumFor: anAttributeValue attribute)
		ifTrue: [ self error: 'The rolled value exceeds the slot maximum' ].
	slot := aSlot.
	value := anAttributeValue.
	^ self
]

{ #category : 'accessing' }
CGAttributeRoll >> slot [
	^ slot
]

{ #category : 'descriptions' }
CGAttributeRoll >> slotDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #slot;
		label: 'Slot';
		classes: {CGAttributeSlot};
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGAttributeRoll >> value [
	^ value
]

{ #category : 'descriptions' }
CGAttributeRoll >> valueDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #value;
		label: 'Rolled value';
		classes: {CGAttributeValue};
		priority: 20;
		beReadOnly;
		yourself
]
