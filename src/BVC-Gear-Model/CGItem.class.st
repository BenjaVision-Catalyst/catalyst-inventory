"
An authored Catalyst Gear item definition with a direct reference to its item type.
"
Class {
	#name : 'CGItem',
	#superclass : 'CFLabelledObject',
	#instVars : [
		'type'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'accessing' }
CGItem class >> itemTypeClass [
	^ CGItemType
]

{ #category : 'instance creation' }
CGItem >> newInstance [
	^ CGItemInstance for: self
]

{ #category : 'accessing' }
CGItem >> type [
	^ type
]

{ #category : 'accessing' }
CGItem >> type: anItemType [
	(anItemType isNil or: [ anItemType isKindOf: self class itemTypeClass ])
		ifFalse: [ self error: 'Expected an item type of kind ' , self class itemTypeClass name ].
	type := anItemType
]

{ #category : 'descriptions' }
CGItem >> typeDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #type;
		label: 'Item type';
		classes: {self class itemTypeClass};
		priority: 30;
		beRequired;
		yourself
]
