"
An authored equipment modification definition.
"
Class {
	#name : 'CGMod',
	#superclass : 'CGItem',
	#instVars : [
		'reusable'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'accessing' }
CGMod class >> itemTypeClass [
	^ CGModificationType
]

{ #category : 'fittings' }
CGMod >> fixedFittingValues [
	| layout attributeSlots |
	layout := self attributeLayout.
	attributeSlots := layout majorSlots , layout minorSlots.
	(attributeSlots allSatisfy: [ :slot | slot presetValue notNil ])
		ifFalse: [ self
				error: 'This modification needs a realized item instance to supply its rolls' ].
	^ layout fixedValues , (attributeSlots collect: #presetValue)
]

{ #category : 'accessing' }
CGMod >> reusable [
	^ reusable == true
]

{ #category : 'accessing' }
CGMod >> reusable: aBoolean [
	self requireCatalogDraft.
	(aBoolean == true or: [ aBoolean == false ])
		ifFalse: [ self error: 'Reusable must be a Boolean' ].
	reusable := aBoolean
]

{ #category : 'descriptions' }
CGMod >> reusableDescription [
	<magritteDescription>
	^ MABooleanDescription new
		accessor: #reusable;
		label: 'Reusable fitting';
		priority: 70;
		yourself
]
