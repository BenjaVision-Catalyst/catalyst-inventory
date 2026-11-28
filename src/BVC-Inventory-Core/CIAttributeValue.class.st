Class {
	#name : 'CIAttributeValue',
	#superclass : 'Object',
	#instVars : [
		'status',
		'rawText',
		'magnitude',
		'unit',
		'evidence'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIAttributeValue class >> status: aStatus raw: raw magnitude: value unit: measurement evidence: reference [
	^ self new
		initializeStatus: aStatus
		raw: raw
		magnitude: value
		unit: measurement
		evidence: reference
]

{ #category : 'accessing' }
CIAttributeValue >> evidence [
	^ evidence copy
]

{ #category : 'descriptions' }
CIAttributeValue >> evidenceDescription [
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
CIAttributeValue >> initializeStatus: aStatus raw: raw magnitude: value unit: measurement evidence: reference [
	status := aStatus.
	rawText := raw ifNotNil: #copy.
	magnitude := value.
	unit := measurement.
	evidence := reference copy.
	^ self
]

{ #category : 'accessing' }
CIAttributeValue >> magnitude [
	^ magnitude
]

{ #category : 'descriptions' }
CIAttributeValue >> magnitudeDescription [
	<magritteDescription>
	^ (MANumberDescription new
		accessor: #magnitude;
		label: 'Magnitude';
		yourself)
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIAttributeValue >> rawText [
	^ rawText ifNotNil: #copy
]

{ #category : 'descriptions' }
CIAttributeValue >> rawTextDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: #rawText;
		label: 'Source value';
		yourself)
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIAttributeValue >> status [
	^ status
]

{ #category : 'descriptions' }
CIAttributeValue >> statusDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: (MAPluggableAccessor
				read: [ :object | object status ifNotNil: #asString ]
				write: nil);
		label: 'Source status';
		yourself)
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIAttributeValue >> unit [
	^ unit
]

{ #category : 'descriptions' }
CIAttributeValue >> unitDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: (MAPluggableAccessor
				read: [ :object | object unit ifNotNil: #asString ]
				write: nil);
		label: 'Unit';
		yourself)
		priority: 40;
		beReadOnly;
		yourself
]
