"
The shared item type for wielded tools and weapons. Auxiliary types are restricted to the Auxiliary equipment slot.
"
Class {
	#name : 'CGToolType',
	#superclass : 'CGItemType',
	#instVars : [
		'auxiliary'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'testing' }
CGToolType >> acceptsEquipmentRole: aRole [
	^ aRole ~~ #signature and: [ self auxiliary = (aRole == #auxiliary) ]
]

{ #category : 'accessing' }
CGToolType >> auxiliary [
	^ auxiliary == true
]

{ #category : 'accessing' }
CGToolType >> auxiliary: aBoolean [
	self requireCatalogDraft.
	(aBoolean == true or: [ aBoolean == false ])
		ifFalse: [ self error: 'Auxiliary must be a Boolean' ].
	auxiliary := aBoolean
]

{ #category : 'descriptions' }
CGToolType >> auxiliaryDescription [
	<magritteDescription>
	^ MABooleanDescription new
		accessor: #auxiliary;
		label: 'Auxiliary';
		priority: 30;
		yourself
]

{ #category : 'testing' }
CGToolType >> canPairWith: anotherType [
	^ self auxiliary not
		and: [ (anotherType isKindOf: CGToolType) and: [ anotherType auxiliary not ] ]
]
