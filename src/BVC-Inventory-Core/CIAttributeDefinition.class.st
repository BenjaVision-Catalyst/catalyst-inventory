Class {
	#name : 'CIAttributeDefinition',
	#superclass : 'Object',
	#instVars : [
		'id',
		'label',
		'context',
		'group',
		'values',
		'notes'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIAttributeDefinition class >> id: identifier label: aLabel context: aContext group: aGroup values: workbookValues notes: workbookNotes [
	^ self new
		initializeId: identifier
		label: aLabel
		context: aContext
		group: aGroup
		values: workbookValues
		notes: workbookNotes
]

{ #category : 'accessing' }
CIAttributeDefinition >> context [
	^ context
]

{ #category : 'descriptions' }
CIAttributeDefinition >> contextDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: (MAPluggableAccessor
				read: [ :object | object context ifNotNil: #asString ]
				write: nil);
		label: 'Context';
		yourself)
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIAttributeDefinition >> group [
	^ group copy
]

{ #category : 'descriptions' }
CIAttributeDefinition >> groupDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: #group;
		label: 'Group';
		yourself)
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIAttributeDefinition >> id [
	^ id copy
]

{ #category : 'initialization' }
CIAttributeDefinition >> initializeId: identifier label: aLabel context: aContext group: aGroup values: workbookValues notes: workbookNotes [
	id := identifier copy.
	label := aLabel copy.
	context := aContext.
	group := aGroup copy.
	values := workbookValues copy.
	notes := workbookNotes collect: #copy.
	^ self
]

{ #category : 'accessing' }
CIAttributeDefinition >> label [
	^ label copy
]

{ #category : 'descriptions' }
CIAttributeDefinition >> labelDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: #label;
		label: 'Name';
		yourself)
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIAttributeDefinition >> notes [
	^ notes collect: #copy
]

{ #category : 'descriptions' }
CIAttributeDefinition >> prototypeMaximumDescription [
	<magritteDescription>
	^ (MAToOneRelationDescription new
		accessor: (MAPluggableAccessor
				read: [ :definition | definition valueFor: #prototypeMaximum ]
				write: nil);
		label: 'Prototype maximum';
		classes: {CIAttributeValue};
		yourself)
		priority: 50;
		beReadOnly;
		yourself
]

{ #category : 'descriptions' }
CIAttributeDefinition >> standardMaximumDescription [
	<magritteDescription>
	^ (MAToOneRelationDescription new
		accessor: (MAPluggableAccessor
				read: [ :definition | definition valueFor: #standardMaximum ]
				write: nil);
		label: 'Standard maximum';
		classes: {CIAttributeValue};
		yourself)
		priority: 40;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIAttributeDefinition >> valueFor: usage [
	^ values at: usage ifAbsent: [ nil ]
]
