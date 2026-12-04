"
Binds one socket on a host instance to a modification definition or an exact carried modification.
"
Class {
	#name : 'CGFittedMod',
	#superclass : 'CFObject',
	#instVars : [
		'host',
		'socket',
		'modification'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGFittedMod class >> host: anItem socket: aSocket modification: aModification [
	^ self new
		initializeHost: anItem
		socket: aSocket
		modification: aModification
]

{ #category : 'accessing' }
CGFittedMod >> attributeValues [
	^ self modInstance
		ifNil: [ self modDefinition fixedFittingValues ]
		ifNotNil: [ :presentValue | presentValue attributeValues ]
]

{ #category : 'accessing' }
CGFittedMod >> host [
	^ host
]

{ #category : 'descriptions' }
CGFittedMod >> hostDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #host;
		label: 'Host item';
		classes: {CGItemInstance};
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CGFittedMod >> initializeHost: anItem socket: aSocket modification: aModification [
	(anItem isKindOf: CGItemInstance)
		ifFalse: [ self error: 'Expected a host item instance' ].
	anItem requireSocket: aSocket.
	self validateModificationObject: aModification.
	(aSocket isLocked and: [ aModification ~~ aSocket fixedMod ])
		ifTrue: [ self error: 'The socket is locked to its factory modification' ].
	host := anItem.
	socket := aSocket.
	modification := aModification.
	socket validateMod: self modDefinition.
	socket validateValues: self attributeValues.
	^ self
]

{ #category : 'testing' }
CGFittedMod >> isAvailableWithSpecialization: aSpecialization [
	^ self modDefinition isAvailableWithSpecialization: aSpecialization
]

{ #category : 'testing' }
CGFittedMod >> isLocked [
	^ socket isLocked
]

{ #category : 'accessing' }
CGFittedMod >> modDefinition [
	^ self modInstance
		ifNil: [ modification ]
		ifNotNil: [ :presentValue | presentValue item ]
]

{ #category : 'accessing' }
CGFittedMod >> modInstance [
	^ (modification isKindOf: CGItemInstance) ifTrue: [ modification ]
]

{ #category : 'accessing' }
CGFittedMod >> modification [
	^ modification
]

{ #category : 'descriptions' }
CGFittedMod >> modificationDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #modification;
		label: 'Modification';
		classes: {CGMod.
				CGItemInstance};
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGFittedMod >> socket [
	^ socket
]

{ #category : 'descriptions' }
CGFittedMod >> socketDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #socket;
		label: 'Socket';
		classes: {CGItemSocket};
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'validation' }
CGFittedMod >> validateModificationObject: anObject [
	((anObject isKindOf: CGMod)
		or: [ (anObject isKindOf: CGItemInstance) and: [ anObject item isKindOf: CGMod ] ])
		ifFalse: [ self error: 'Expected a modification definition or carried modification' ]
]
