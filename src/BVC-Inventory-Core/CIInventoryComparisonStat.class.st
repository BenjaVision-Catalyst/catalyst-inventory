Class {
	#name : 'CIInventoryComparisonStat',
	#superclass : 'Object',
	#instVars : [
		'statIdentifier',
		'displayName',
		'value'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIInventoryComparisonStat class >> identifier: identifier label: label value: aNumber [
	^ self new
		initializeIdentifier: identifier
		label: label
		value: aNumber
]

{ #category : 'descriptions' }
CIInventoryComparisonStat >> descriptionContainerCompactIdentity: container [
	<magritteContainer>
	(container respondsTo: #compactIdentityReference:)
		ifTrue: [ container compactIdentityReference: self displayNameDescription asContainer ].
	^ container
]

{ #category : 'accessing' }
CIInventoryComparisonStat >> displayName [
	^ displayName copy
]

{ #category : 'descriptions' }
CIInventoryComparisonStat >> displayNameDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #displayName;
		label: 'Display name';
		priority: 20;
		beRequired;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CIInventoryComparisonStat >> initializeIdentifier: identifier label: label value: aNumber [
	({identifier.
		label}
		allSatisfy: [ :text | text isString and: [ text size between: 1 and: 128 ] ])
		ifFalse: [ self error: 'Invalid comparison stat text' ].
	(aNumber isNumber and: [ aNumber asFloat isFinite ])
		ifFalse: [ self error: 'Invalid comparison stat value' ].
	statIdentifier := identifier copy.
	displayName := label copy.
	value := aNumber.
	^ self
]

{ #category : 'accessing' }
CIInventoryComparisonStat >> statIdentifier [
	^ statIdentifier copy
]

{ #category : 'descriptions' }
CIInventoryComparisonStat >> statIdentifierDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #statIdentifier;
		label: 'Stat identifier';
		priority: 10;
		beRequired;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIInventoryComparisonStat >> value [
	^ value
]

{ #category : 'descriptions' }
CIInventoryComparisonStat >> valueDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #value;
		label: 'Value';
		priority: 30;
		beRequired;
		beReadOnly;
		yourself
]
