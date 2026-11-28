Class {
	#name : 'CIModCatalogue',
	#superclass : 'Object',
	#instVars : [
		'definitions',
		'socketsByItem'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'descriptions' }
CIModCatalogue >> catalogNameDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #magritteCatalogName;
		label: 'Name';
		beReadOnly;
		yourself
]

{ #category : 'compatibility' }
CIModCatalogue >> compatibleModsFor: itemDefinitionId socket: socketId [
	| sockets socket |
	sockets := socketsByItem at: itemDefinitionId ifAbsent: [ ^ #() ].
	socket := sockets at: socketId ifAbsent: [ ^ #() ].
	socket fixedModIdentifier ifNotNil: [ ^ #() ].
	^ ((definitions values
		select: [ :mod | mod fitsSocket: socket on: itemDefinitionId ])
		sorted: [ :a :b | a id < b id ]) asArray
]

{ #category : 'accessing' }
CIModCatalogue >> definitionAt: identifier [
	^ definitions at: identifier
]

{ #category : 'accessing' }
CIModCatalogue >> definitionAt: identifier ifAbsent: fallback [
	^ definitions at: identifier ifAbsent: fallback
]

{ #category : 'descriptions' }
CIModCatalogue >> descriptionContainerCompactIdentity: container [
	<magritteContainer>
	(container respondsTo: #compactIdentityReference:)
		ifTrue: [ container compactIdentityReference: self catalogNameDescription asContainer ].
	^ container
]

{ #category : 'initialization' }
CIModCatalogue >> initialize [
	super initialize.
	definitions := Dictionary new.
	socketsByItem := Dictionary new
]

{ #category : 'accessing' }
CIModCatalogue >> magritteCatalogName [
	^ 'Mod catalog'
]

{ #category : 'registration' }
CIModCatalogue >> register: modDefinition [
	(definitions includesKey: modDefinition id)
		ifTrue: [ self error: 'Duplicate mod definition' ].
	definitions at: modDefinition id put: modDefinition.
	^ modDefinition
]

{ #category : 'registration' }
CIModCatalogue >> registerSocket: aSocket forItem: itemDefinitionId [
	| sockets |
	sockets := socketsByItem at: itemDefinitionId ifAbsentPut: [ Dictionary new ].
	(sockets includesKey: aSocket id)
		ifTrue: [ self error: 'Duplicate item socket' ].
	sockets at: aSocket id put: aSocket
]

{ #category : 'accessing' }
CIModCatalogue >> socketAt: socketId forItem: itemDefinitionId [
	| sockets |
	sockets := socketsByItem at: itemDefinitionId ifAbsent: [ ^ nil ].
	^ sockets at: socketId ifAbsent: [ nil ]
]

{ #category : 'accessing' }
CIModCatalogue >> socketsFor: itemDefinitionId [
	| sockets |
	sockets := socketsByItem at: itemDefinitionId ifAbsent: [ ^ #() ].
	^ (sockets values sorted: [ :a :b | a id < b id ]) asArray
]
