"
A fitting point with a compatibility interface, optional mod choices and value limits, and an optional factory part.
"
Class {
	#name : 'CGItemSocket',
	#superclass : 'CGLabelledCatalogDefinition',
	#instVars : [
		'interface',
		'allowedMods',
		'valueLimits',
		'fixedMod'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGItemSocket class >> interface: anInterface [
	^ self
		interface: anInterface
		allowedMods: nil
		valueLimits: #()
]

{ #category : 'instance creation' }
CGItemSocket class >> interface: anInterface allowedMods: someMods valueLimits: someLimits [
	^ self
		interface: anInterface
		allowedMods: someMods
		valueLimits: someLimits
		fixedMod: nil
]

{ #category : 'instance creation' }
CGItemSocket class >> interface: anInterface allowedMods: someMods valueLimits: someLimits fixedMod: aMod [
	^ self new
		initializeInterface: anInterface
		allowedMods: someMods
		valueLimits: someLimits
		fixedMod: aMod
]

{ #category : 'instance creation' }
CGItemSocket class >> interface: anInterface fixedMod: aMod [
	^ self
		interface: anInterface
		allowedMods: nil
		valueLimits: #()
		fixedMod: aMod
]

{ #category : 'validation' }
CGItemSocket class >> validatedCopyOf: someSockets [
	(someSockets
		allSatisfy: [ :socket | (socket isKindOf: self) and: [ socket interface notNil ] ])
		ifFalse: [ self error: 'Expected configured item sockets' ].
	(IdentitySet withAll: someSockets) size = someSockets size
		ifFalse: [ self error: 'Each socket may appear only once in an item layout' ].
	^ someSockets asArray copy
]

{ #category : 'testing' }
CGItemSocket >> acceptsMod: aMod [
	^ (aMod isKindOf: CGMod)
		and: [ aMod type notNil
				and: [ (aMod type supportsSocketInterface: interface)
						and: [ allowedMods isNil or: [ allowedMods anySatisfy: [ :each | each == aMod ] ] ] ] ]
]

{ #category : 'accessing' }
CGItemSocket >> allowedMods [
	^ allowedMods ifNotNil: [ :presentValue | presentValue copy ]
]

{ #category : 'descriptions' }
CGItemSocket >> allowedModsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #allowedMods;
		label: 'Allowed modifications';
		classes: {CGMod};
		priority: 40;
		beReadOnly;
		yourself
]

{ #category : 'publishing' }
CGItemSocket >> catalogDependencies [
	^ {interface.
		fixedMod} , (self allowedMods ifNil: [ #() ]) , self valueLimits
]

{ #category : 'accessing' }
CGItemSocket >> fixedMod [
	^ fixedMod
]

{ #category : 'descriptions' }
CGItemSocket >> fixedModDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #fixedMod;
		label: 'Factory mod';
		classes: {CGMod};
		priority: 60;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CGItemSocket >> initializeInterface: anInterface allowedMods: someMods valueLimits: someLimits fixedMod: aMod [
	self requireCatalogDraft.
	(anInterface isKindOf: CGSocketInterface)
		ifFalse: [ self error: 'Expected a socket interface' ].
	(someMods isNil or: [ someMods allSatisfy: [ :each | each isKindOf: CGMod ] ])
		ifFalse: [ self error: 'Expected allowed modification definitions' ].
	(someLimits allSatisfy: [ :each | each isKindOf: CGSocketValueLimit ])
		ifFalse: [ self error: 'Expected socket value limits' ].
	interface := anInterface.
	allowedMods := someMods ifNotNil: [ someMods asArray copy ].
	valueLimits := someLimits asArray copy.
	aMod ifNotNil: [ self validateFixedMod: aMod ].
	fixedMod := aMod.
	^ self
]

{ #category : 'accessing' }
CGItemSocket >> interface [
	^ interface
]

{ #category : 'descriptions' }
CGItemSocket >> interfaceDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #interface;
		label: 'Socket interface';
		classes: {CGSocketInterface};
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'testing' }
CGItemSocket >> isLocked [
	^ fixedMod notNil
]

{ #category : 'catalog authoring' }
CGItemSocket >> requiresCatalogRegistration [
	^ false
]

{ #category : 'validation' }
CGItemSocket >> validateFixedMod: aMod [
	self validateMod: aMod.
	self validateValues: aMod fixedFittingValues
]

{ #category : 'validation' }
CGItemSocket >> validateMod: aMod [
	(self acceptsMod: aMod)
		ifFalse: [ self error: 'This modification is not allowed in the socket' ]
]

{ #category : 'validation' }
CGItemSocket >> validateValue: anAttributeValue [
	(valueLimits allSatisfy: [ :limit | limit acceptsValue: anAttributeValue ])
		ifFalse: [ self error: 'The modification value is outside the socket limits' ]
]

{ #category : 'validation' }
CGItemSocket >> validateValues: someValues [
	someValues do: [ :value | self validateValue: value ]
]

{ #category : 'accessing' }
CGItemSocket >> valueLimits [
	^ valueLimits ifNil: [ #() ] ifNotNil: [ valueLimits copy ]
]

{ #category : 'descriptions' }
CGItemSocket >> valueLimitsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #valueLimits;
		label: 'Value limits';
		classes: {CGSocketValueLimit};
		priority: 50;
		beReadOnly;
		yourself
]
