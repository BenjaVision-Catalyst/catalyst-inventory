Class {
	#name : 'CIWeaponSocket',
	#superclass : 'CIItemSocket',
	#instVars : [
		'mountKind'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIWeaponSocket class >> id: identifier mountKind: kind [
	^ self
		id: identifier
		mountKind: kind
		interface: nil
]

{ #category : 'instance creation' }
CIWeaponSocket class >> id: identifier mountKind: kind interface: attachmentInterface [
	^ (self id: identifier interface: attachmentInterface)
		initializeMountKind: kind
]

{ #category : 'accessing' }
CIWeaponSocket >> attachmentInterfaceLabel [
	^ self interface ifNil: [ 'Unspecified' ] ifNotNil: #asString
]

{ #category : 'descriptions' }
CIWeaponSocket >> attachmentInterfaceLabelDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #attachmentInterfaceLabel;
		label: 'Attachment interface';
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'descriptions' }
CIWeaponSocket >> descriptionContainerCompactIdentity: container [
	<magritteContainer>
	(container respondsTo: #compactIdentityReference:)
		ifTrue: [ container compactIdentityReference: self mountKindNameDescription asContainer ].
	^ container
]

{ #category : 'descriptions' }
CIWeaponSocket >> fixedModIdentifierDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #fixedModIdentifier;
		label: 'Fixed mod ID';
		priority: 40;
		beReadOnly;
		yourself
]

{ #category : 'gt' }
CIWeaponSocket >> hasMagritteDescription [
	^ true
]

{ #category : 'descriptions' }
CIWeaponSocket >> idDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #id;
		label: 'Socket ID';
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CIWeaponSocket >> initializeMountKind: kind [
	(#(optics magazine muzzle underbarrel) includes: kind)
		ifFalse: [ self error: 'Invalid weapon socket kind' ].
	mountKind := kind.
	^ self
]

{ #category : 'accessing' }
CIWeaponSocket >> mountKind [
	^ mountKind
]

{ #category : 'accessing' }
CIWeaponSocket >> mountKindName [
	^ self mountKind asString
]

{ #category : 'descriptions' }
CIWeaponSocket >> mountKindNameDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #mountKindName;
		label: 'Mount kind';
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'printing' }
CIWeaponSocket >> printOn: stream [
	stream nextPutAll: self mountKindName
]
