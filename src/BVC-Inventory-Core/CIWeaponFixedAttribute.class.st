"
A workbook-specified named weapon attribute. The value is catalog data. The activation condition determines when it contributes to an effective loadout.
"
Class {
	#name : 'CIWeaponFixedAttribute',
	#superclass : 'Object',
	#instVars : [
		'statIdentifier',
		'label',
		'magnitude',
		'unit',
		'role',
		'condition',
		'evidence'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIWeaponFixedAttribute class >> fromWorkbookRow: row evidence: source [
	^ self new initializeFromWorkbookRow: row evidence: source
]

{ #category : 'instance creation' }
CIWeaponFixedAttribute class >> stat: identifier label: aLabel magnitude: amount unit: measurement role: aRole condition: activation evidence: source [
	^ self new
		initializeStat: identifier
		label: aLabel
		magnitude: amount
		unit: measurement
		role: aRole
		condition: activation
		evidence: source
]

{ #category : 'testing' }
CIWeaponFixedAttribute >> appliesWhileWeaponInUse: active [
	^ condition = #always or: [ condition = #whileActiveWeapon and: [ active ] ]
]

{ #category : 'accessing' }
CIWeaponFixedAttribute >> condition [
	^ condition
]

{ #category : 'descriptions' }
CIWeaponFixedAttribute >> conditionDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: (MAPluggableAccessor
				read: [ :attribute | attribute condition asString ]
				write: nil);
		label: 'Activation';
		priority: 60;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIWeaponFixedAttribute >> evidence [
	^ evidence copy
]

{ #category : 'descriptions' }
CIWeaponFixedAttribute >> evidenceDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #evidence;
		label: 'Source';
		priority: 70;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CIWeaponFixedAttribute >> initializeFromWorkbookRow: row evidence: source [
	statIdentifier := row first copy.
	label := row second copy.
	magnitude := row third.
	unit := row fourth.
	role := row fifth.
	condition := row sixth.
	evidence := source copy
]

{ #category : 'initialization' }
CIWeaponFixedAttribute >> initializeStat: identifier label: aLabel magnitude: amount unit: measurement role: aRole condition: activation evidence: source [
	statIdentifier := identifier copy.
	label := aLabel copy.
	magnitude := amount.
	unit := measurement.
	role := aRole.
	condition := activation.
	evidence := source copy.
	^ self
]

{ #category : 'accessing' }
CIWeaponFixedAttribute >> label [
	^ label copy
]

{ #category : 'descriptions' }
CIWeaponFixedAttribute >> labelDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #label;
		label: 'Name';
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIWeaponFixedAttribute >> magnitude [
	^ magnitude
]

{ #category : 'descriptions' }
CIWeaponFixedAttribute >> magnitudeDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #magnitude;
		label: 'Magnitude';
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIWeaponFixedAttribute >> role [
	^ role
]

{ #category : 'descriptions' }
CIWeaponFixedAttribute >> roleDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: (MAPluggableAccessor read: [ :attribute | attribute role asString ] write: nil);
		label: 'Role';
		priority: 50;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIWeaponFixedAttribute >> statIdentifier [
	^ statIdentifier copy
]

{ #category : 'descriptions' }
CIWeaponFixedAttribute >> statIdentifierDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #statIdentifier;
		label: 'Stat identifier';
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIWeaponFixedAttribute >> unit [
	^ unit
]

{ #category : 'descriptions' }
CIWeaponFixedAttribute >> unitDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: (MAPluggableAccessor read: [ :attribute | attribute unit asString ] write: nil);
		label: 'Unit';
		priority: 40;
		beReadOnly;
		yourself
]
