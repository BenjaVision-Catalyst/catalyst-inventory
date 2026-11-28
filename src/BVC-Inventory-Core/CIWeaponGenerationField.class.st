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

{ #category : 'accessing' }
CIWeaponGenerationField >> displayName [
	^ description label
]

{ #category : 'gt' }
CIWeaponGenerationField >> hasMagritteDescription [
	^ true
]

{ #category : 'accessing' }
CIWeaponGenerationField >> identifier [
	^ description accessor key copy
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
CIWeaponGenerationField >> magritteDescription [
	^ MAContainer
		withAll: {MAStringDescription new
					accessor: #identifier;
					label: 'Field ID';
					beReadOnly;
					yourself.
				MAStringDescription new
					accessor: #displayName;
					label: 'Name';
					beReadOnly;
					yourself.
				MABooleanDescription new
					accessor: #isRequired;
					label: 'Required';
					beReadOnly;
					yourself.
				MANumberDescription new
					accessor: #minimum;
					label: 'Minimum';
					beReadOnly;
					yourself.
				MANumberDescription new
					accessor: #maximum;
					label: 'Maximum';
					beReadOnly;
					yourself}
]

{ #category : 'accessing' }
CIWeaponGenerationField >> maximum [
	^ (description isKindOf: MANumberDescription) ifTrue: [ description max ]
]

{ #category : 'accessing' }
CIWeaponGenerationField >> minimum [
	^ (description isKindOf: MANumberDescription) ifTrue: [ description min ]
]
