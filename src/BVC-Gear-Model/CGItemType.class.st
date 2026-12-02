"
A reusable description of the values and relationships a Catalyst Gear item can author or generate.
"
Class {
	#name : 'CGItemType',
	#superclass : 'CFObject',
	#instVars : [
		'attributeLayout'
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
