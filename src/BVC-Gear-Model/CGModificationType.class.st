"
An item type for modifications that can be applied to equipment.
"
Class {
	#name : 'CGModificationType',
	#superclass : 'CGItemType',
	#instVars : [
		'socketInterfaces'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'publishing' }
CGModificationType >> catalogDependencies [
	^ super catalogDependencies , self socketInterfaces
]

{ #category : 'accessing' }
CGModificationType >> socketInterfaces [
	^ socketInterfaces ifNil: [ #() ] ifNotNil: [ socketInterfaces copy ]
]

{ #category : 'accessing' }
CGModificationType >> socketInterfaces: someInterfaces [
	self requireCatalogDraft.
	(someInterfaces allSatisfy: [ :each | each isKindOf: CGSocketInterface ])
		ifFalse: [ self error: 'Expected socket interfaces' ].
	socketInterfaces := someInterfaces asArray copy
]

{ #category : 'descriptions' }
CGModificationType >> socketInterfacesDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #socketInterfaces;
		label: 'Socket interfaces';
		classes: {CGSocketInterface};
		priority: 60;
		yourself
]

{ #category : 'testing' }
CGModificationType >> supportsSocketInterface: anInterface [
	^ socketInterfaces notNil
		and: [ socketInterfaces anySatisfy: [ :each | each == anInterface ] ]
]
