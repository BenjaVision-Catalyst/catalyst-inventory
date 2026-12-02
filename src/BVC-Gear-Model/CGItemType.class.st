"
A reusable description of the values and relationships a Catalyst Gear item can author or generate.
"
Class {
	#name : 'CGItemType',
	#superclass : 'CFObject',
	#instVars : [
		'attributeLayout',
		'talentSlots'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'accessing' }
CGItemType >> attributeLayout [
	^ attributeLayout ifNil: [ attributeLayout := CGAttributeLayout new ]
]

{ #category : 'accessing' }
CGItemType >> attributeLayout: aLayout [
	(aLayout isKindOf: CGAttributeLayout)
		ifFalse: [ self error: 'Expected an attribute layout' ].
	attributeLayout := aLayout
]

{ #category : 'descriptions' }
CGItemType >> attributeLayoutDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #attributeLayout;
		label: 'Attribute layout';
		classes: {CGAttributeLayout};
		priority: 40;
		yourself
]

{ #category : 'accessing' }
CGItemType >> talentSlots [
	^ talentSlots ifNil: [ #() ] ifNotNil: [ talentSlots copy ]
]

{ #category : 'accessing' }
CGItemType >> talentSlots: someSlots [
	talentSlots := CGTalentSlot validatedCopyOf: someSlots
]

{ #category : 'descriptions' }
CGItemType >> talentSlotsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #talentSlots;
		label: 'Talent slots';
		classes: {CGTalentSlot};
		priority: 50;
		yourself
]
