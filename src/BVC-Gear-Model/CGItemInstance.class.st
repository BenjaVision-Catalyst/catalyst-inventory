"
A realized copy that references its authored item definition.
"
Class {
	#name : 'CGItemInstance',
	#superclass : 'CFObject',
	#instVars : [
		'item'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGItemInstance class >> for: anItem [
	^ self new initializeFor: anItem
]

{ #category : 'initialization' }
CGItemInstance >> initializeFor: anItem [
	(anItem isKindOf: CGItem)
		ifFalse: [ self error: 'Expected a Gear item definition' ].
	anItem type
		ifNil: [ self error: 'An item definition needs a type before it can be realized' ].
	item := anItem.
	^ self
]

{ #category : 'accessing' }
CGItemInstance >> item [
	^ item
]

{ #category : 'descriptions' }
CGItemInstance >> itemDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #item;
		label: 'Item definition';
		classes: {CGItem};
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGItemInstance >> type [
	^ self item type
]
