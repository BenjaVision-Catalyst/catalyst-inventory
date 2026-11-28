Class {
	#name : 'CIWeaponGenerationField',
	#superclass : 'Object',
	#instVars : [
		'description'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIWeaponGenerationField class >> fromDescription: aDescription [
	^ self new initializeDescription: aDescription
]

{ #category : 'descriptions' }
CIWeaponGenerationField >> descriptionContainerCompactIdentity: container [
	<magritteContainer>
	(container respondsTo: #compactIdentityReference:)
		ifTrue: [ container compactIdentityReference: self displayNameDescription asContainer ].
	^ container
]

{ #category : 'accessing' }
CIWeaponGenerationField >> displayName [
	^ description label
]

{ #category : 'descriptions' }
CIWeaponGenerationField >> displayNameDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #displayName;
		label: 'Name';
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'gt' }
CIWeaponGenerationField >> hasMagritteDescription [
	^ true
]

{ #category : 'accessing' }
CIWeaponGenerationField >> identifier [
	^ description accessor key copy
]

{ #category : 'descriptions' }
CIWeaponGenerationField >> identifierDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #identifier;
		label: 'Field ID';
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CIWeaponGenerationField >> initializeDescription: aDescription [
	description := aDescription.
	^ self
]

{ #category : 'accessing' }
CIWeaponGenerationField >> isRequired [
	^ description isRequired
]

{ #category : 'descriptions' }
CIWeaponGenerationField >> isRequiredDescription [
	<magritteDescription>
	^ MABooleanDescription new
		accessor: #isRequired;
		label: 'Required';
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIWeaponGenerationField >> maximum [
	^ (description isKindOf: MANumberDescription) ifTrue: [ description max ]
]

{ #category : 'descriptions' }
CIWeaponGenerationField >> maximumDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #maximum;
		label: 'Maximum';
		priority: 50;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIWeaponGenerationField >> minimum [
	^ (description isKindOf: MANumberDescription) ifTrue: [ description min ]
]

{ #category : 'descriptions' }
CIWeaponGenerationField >> minimumDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #minimum;
		label: 'Minimum';
		priority: 40;
		beReadOnly;
		yourself
]
