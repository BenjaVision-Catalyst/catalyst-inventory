"
The documented fixed secondary attribute for a weapon class. The class fixes the attribute kind. Roll bounds come from the attribute definition. Innate headshot damage is a separate class reference.
"
Class {
	#name : 'CIWeaponClassGenerationRule',
	#superclass : 'Object',
	#instVars : [
		'weaponClass',
		'attribute',
		'statIdentifier',
		'statLabel',
		'innateHeadshotDamage',
		'evidence'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIWeaponClassGenerationRule class >> weaponClass: classId attribute: definition stat: stat label: label innateHeadshotDamage: innate evidence: source [
	^ self new
		initializeWeaponClass: classId
		attribute: definition
		stat: stat
		label: label
		innateHeadshotDamage: innate
		evidence: source
]

{ #category : 'accessing' }
CIWeaponClassGenerationRule >> attribute [
	^ attribute
]

{ #category : 'descriptions' }
CIWeaponClassGenerationRule >> attributeDescription [
	<magritteDescription>
	^ (MAToOneRelationDescription new
		accessor: #attribute;
		label: 'Secondary core';
		classes: {CIAttributeDefinition};
		reference: (MAStringDescription new
				accessor: #label;
				yourself) asContainer;
		yourself)
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIWeaponClassGenerationRule >> evidence [
	^ evidence copy
]

{ #category : 'descriptions' }
CIWeaponClassGenerationRule >> evidenceDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: #evidence;
		label: 'Source';
		yourself)
		priority: 50;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CIWeaponClassGenerationRule >> initializeWeaponClass: classId attribute: definition stat: stat label: label innateHeadshotDamage: innate evidence: source [
	weaponClass := classId.
	attribute := definition.
	statIdentifier := stat ifNotNil: #copy.
	statLabel := label ifNotNil: #copy.
	innateHeadshotDamage := innate.
	evidence := source copy
]

{ #category : 'accessing' }
CIWeaponClassGenerationRule >> innateHeadshotDamage [
	^ innateHeadshotDamage
]

{ #category : 'descriptions' }
CIWeaponClassGenerationRule >> innateHeadshotDamageDescription [
	<magritteDescription>
	^ (MANumberDescription new
		accessor: #innateHeadshotDamage;
		label: 'Innate headshot damage fraction';
		yourself)
		priority: 40;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIWeaponClassGenerationRule >> maximumFor: capKind [
	| value |
	value := attribute valueFor: capKind.
	^ (value notNil and: [ value status = #documented ])
		ifTrue: [ value magnitude ]
]

{ #category : 'accessing' }
CIWeaponClassGenerationRule >> statIdentifier [
	^ statIdentifier ifNotNil: #copy
]

{ #category : 'accessing' }
CIWeaponClassGenerationRule >> statLabel [
	^ statLabel ifNotNil: #copy
]

{ #category : 'descriptions' }
CIWeaponClassGenerationRule >> statLabelDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: #statLabel;
		label: 'Stat';
		yourself)
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIWeaponClassGenerationRule >> weaponClass [
	^ weaponClass
]

{ #category : 'descriptions' }
CIWeaponClassGenerationRule >> weaponClassDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: (MAPluggableAccessor
				read: [ :object | object weaponClass ifNotNil: #asString ]
				write: nil);
		label: 'Weapon class';
		yourself)
		priority: 10;
		beReadOnly;
		yourself
]
