Class {
	#name : 'CIInventoryGearAttributeSummary',
	#superclass : 'Object',
	#instVars : [
		'attributeIdentifier',
		'displayName',
		'attributeType',
		'value',
		'valueFormat',
		'isMaximum',
		'generationSlotIdentifier'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIInventoryGearAttributeSummary class >> identifier: identifier label: label type: category value: amount format: aFormat hasMaximum: maximum [
	^ self new
		initializeIdentifier: identifier
		label: label
		type: category
		value: amount
		format: aFormat
		hasMaximum: maximum
]

{ #category : 'accessing' }
CIInventoryGearAttributeSummary >> attributeIdentifier [
	^ attributeIdentifier copy
]

{ #category : 'descriptions' }
CIInventoryGearAttributeSummary >> attributeIdentifierDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: #attributeIdentifier;
		label: 'Attribute identifier';
		beRequired;
		yourself)
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIInventoryGearAttributeSummary >> attributeType [
	^ attributeType copy
]

{ #category : 'descriptions' }
CIInventoryGearAttributeSummary >> attributeTypeDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: #attributeType;
		label: 'Attribute type';
		beRequired;
		yourself)
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIInventoryGearAttributeSummary >> displayName [
	^ displayName copy
]

{ #category : 'descriptions' }
CIInventoryGearAttributeSummary >> displayNameDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: #displayName;
		label: 'Display name';
		beRequired;
		yourself)
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIInventoryGearAttributeSummary >> generationSlotIdentifier [
	^ generationSlotIdentifier ifNotNil: [ :presentValue | presentValue copy ]
]

{ #category : 'initialization' }
CIInventoryGearAttributeSummary >> generationSlotIdentifier: identifier [
	generationSlotIdentifier := identifier copy
]

{ #category : 'descriptions' }
CIInventoryGearAttributeSummary >> generationSlotIdentifierDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: #generationSlotIdentifier;
		label: 'Generation slot';
		yourself)
		priority: 70;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CIInventoryGearAttributeSummary >> initializeIdentifier: identifier label: label type: category value: amount format: format hasMaximum: maximum [
	({identifier.
		label}
		allSatisfy: [ :text | text isString and: [ text size between: 1 and: 128 ] ])
		ifFalse: [ self error: 'Invalid gear attribute text' ].
	(#('offensive' 'defensive' 'utility') includes: category)
		ifFalse: [ self error: 'Invalid gear attribute type' ].
	(amount isNumber
		and: [ | floatValue |
			floatValue := amount asFloat.
			floatValue isNaN not and: [ floatValue isInfinite not ] ])
		ifFalse: [ self error: 'Invalid gear attribute value' ].
	(#('number' 'signedNumber' 'signedPercent') includes: format)
		ifFalse: [ self error: 'Invalid gear attribute format' ].
	(maximum == true or: [ maximum == false ])
		ifFalse: [ self error: 'Invalid maximum attribute state' ].
	attributeIdentifier := identifier copy.
	displayName := label copy.
	attributeType := category copy.
	value := amount.
	valueFormat := format copy.
	isMaximum := maximum.
	^ self
]

{ #category : 'accessing' }
CIInventoryGearAttributeSummary >> isMaximum [
	^ isMaximum
]

{ #category : 'descriptions' }
CIInventoryGearAttributeSummary >> isMaximumDescription [
	<magritteDescription>
	^ (MABooleanDescription new
		accessor: #isMaximum;
		label: 'At maximum';
		yourself)
		priority: 60;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIInventoryGearAttributeSummary >> value [
	^ value
]

{ #category : 'descriptions' }
CIInventoryGearAttributeSummary >> valueDescription [
	<magritteDescription>
	^ (MANumberDescription new
		accessor: #value;
		label: 'Value';
		beRequired;
		yourself)
		priority: 40;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIInventoryGearAttributeSummary >> valueFormat [
	^ valueFormat copy
]

{ #category : 'descriptions' }
CIInventoryGearAttributeSummary >> valueFormatDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: #valueFormat;
		label: 'Value format';
		beRequired;
		yourself)
		priority: 50;
		beReadOnly;
		yourself
]
