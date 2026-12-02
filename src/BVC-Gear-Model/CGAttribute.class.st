"
Defines the meaning and unit of a Gear statistic.
"
Class {
	#name : 'CGAttribute',
	#superclass : 'CGLabelledCatalogDefinition',
	#instVars : [
		'unit'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'accessing' }
CGAttribute >> unit [
	^ unit
]

{ #category : 'accessing' }
CGAttribute >> unit: aUnit [
	self requireCatalogDraft.
	(aUnit isNil or: [ aUnit isSymbol ])
		ifFalse: [ self error: 'An attribute unit must be a symbol' ].
	unit := aUnit
]

{ #category : 'descriptions' }
CGAttribute >> unitDescription [
	<magritteDescription>
	^ MASymbolDescription new
		accessor: #unit;
		label: 'Unit';
		priority: 30;
		yourself
]
