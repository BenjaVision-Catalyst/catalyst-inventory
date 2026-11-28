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

{ #category : 'gt' }
CIWeaponSocket >> hasMagritteDescription [
	^ true
]

{ #category : 'initialization' }
CIWeaponSocket >> initializeMountKind: kind [
	(#(optics magazine muzzle underbarrel) includes: kind)
		ifFalse: [ self error: 'Invalid weapon socket kind' ].
	mountKind := kind.
	^ self
]

{ #category : 'descriptions' }
CIWeaponSocket >> magritteDescription [
	^ MAContainer
		withAll: {MAStringDescription new
					accessor: #id;
					label: 'Socket ID';
					beReadOnly;
					yourself.
				MAStringDescription new
					accessor: #mountKindName;
					label: 'Mount kind';
					beReadOnly;
					yourself.
				MAStringDescription new
					accessor: #attachmentInterfaceLabel;
					label: 'Attachment interface';
					beReadOnly;
					yourself}
				, {MAStringDescription new
							accessor: #fixedModIdentifier;
							label: 'Fixed mod ID';
							beReadOnly;
							yourself}
]

{ #category : 'accessing' }
CIWeaponSocket >> mountKind [
	^ mountKind
]

{ #category : 'accessing' }
CIWeaponSocket >> mountKindName [
	^ self mountKind asString
]

{ #category : 'printing' }
CIWeaponSocket >> printOn: stream [
	stream nextPutAll: self mountKindName
]
