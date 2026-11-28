Class {
	#name : 'CIItemSocket',
	#superclass : 'Object',
	#instVars : [
		'id',
		'interface',
		'fixedModIdentifier'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIItemSocket class >> id: identifier interface: mount [
	^ self new initializeId: identifier interface: mount
]

{ #category : 'instance creation' }
CIItemSocket class >> id: identifier interface: mount fixedMod: modId [
	^ (self id: identifier interface: mount) initializeFixedMod: modId
]

{ #category : 'descriptions' }
CIItemSocket >> attachmentInterfaceLabelDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: (MAPluggableAccessor
				read: [ :aSocket | aSocket interface ifNotNil: #asString ]
				write: nil);
		label: 'Attachment interface';
		yourself)
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIItemSocket >> fixedModIdentifier [
	^ fixedModIdentifier ifNotNil: #copy
]

{ #category : 'descriptions' }
CIItemSocket >> fixedModIdentifierDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: #fixedModIdentifier;
		label: 'Fixed mod ID';
		yourself)
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIItemSocket >> id [
	^ id copy
]

{ #category : 'descriptions' }
CIItemSocket >> idDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: #id;
		label: 'Socket ID';
		yourself)
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CIItemSocket >> initializeFixedMod: modId [
	fixedModIdentifier := modId copy.
	^ self
]

{ #category : 'initialization' }
CIItemSocket >> initializeId: identifier interface: mount [
	id := identifier copy.
	interface := mount.
	^ self
]

{ #category : 'accessing' }
CIItemSocket >> interface [
	^ interface
]
