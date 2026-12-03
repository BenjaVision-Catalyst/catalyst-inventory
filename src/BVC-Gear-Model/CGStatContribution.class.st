"
A scoped flat value, grouped bonus or independent factor for a stat.
"
Class {
	#name : 'CGStatContribution',
	#superclass : 'Object',
	#instVars : [
		'attribute',
		'operation',
		'group',
		'magnitude',
		'scope',
		'origin',
		'source'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGStatContribution class >> amplifier: aFactor to: anAttribute scope: aScope [
	^ self
		attribute: anAttribute
		operation: #amplifier
		group: nil
		magnitude: aFactor
		scope: aScope
]

{ #category : 'instance creation' }
CGStatContribution class >> attribute: anAttribute operation: anOperation group: aGroup magnitude: aMagnitude scope: aScope [
	^ self new
		initializeAttribute: anAttribute
		operation: anOperation
		group: aGroup
		magnitude: aMagnitude
		scope: aScope
]

{ #category : 'instance creation' }
CGStatContribution class >> flat: aMagnitude to: anAttribute scope: aScope [
	^ self
		attribute: anAttribute
		operation: #flat
		group: nil
		magnitude: aMagnitude
		scope: aScope
]

{ #category : 'instance creation' }
CGStatContribution class >> flatAfterAmplifiers: aMagnitude to: anAttribute scope: aScope [
	^ self
		attribute: anAttribute
		operation: #flatAfterAmplifiers
		group: nil
		magnitude: aMagnitude
		scope: aScope
]

{ #category : 'instance creation' }
CGStatContribution class >> groupBonus: aFraction to: anAttribute group: aGroup scope: aScope [
	^ self
		attribute: anAttribute
		operation: #groupBonus
		group: aGroup
		magnitude: aFraction
		scope: aScope
]

{ #category : 'validation' }
CGStatContribution class >> validateAttribute: anAttribute operation: anOperation group: aGroup scope: aScope [
	(anAttribute isKindOf: CGAttribute)
		ifFalse: [ self error: 'Expected a Gear attribute' ].
	(#(flat groupBonus amplifier flatAfterAmplifiers) includes: anOperation)
		ifFalse: [ self error: 'Unknown stat contribution operation' ].
	(anOperation == #groupBonus
		ifTrue: [ aGroup isKindOf: CGCalculationGroup ]
		ifFalse: [ aGroup isNil ])
		ifFalse: [ self error: 'Only a grouped bonus has a calculation group' ].
	(aScope isKindOf: CGStatScope) ifFalse: [ self error: 'Expected a stat scope' ]
]

{ #category : 'accessing' }
CGStatContribution >> attribute [
	^ attribute
]

{ #category : 'descriptions' }
CGStatContribution >> attributeDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #attribute;
		label: 'Attribute';
		classes: {CGAttribute};
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CGStatContribution >> bindOrigin: anOrigin source: aSource [
	origin := anOrigin.
	source := aSource.
	^ self
]

{ #category : 'publishing' }
CGStatContribution >> catalogDependencies [
	^ {attribute.
		group.
		scope}
]

{ #category : 'accessing' }
CGStatContribution >> group [
	^ group
]

{ #category : 'descriptions' }
CGStatContribution >> groupDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #group;
		label: 'Calculation group';
		classes: {CGCalculationGroup};
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CGStatContribution >> initializeAttribute: anAttribute operation: anOperation group: aGroup magnitude: aMagnitude scope: aScope [
	self class
		validateAttribute: anAttribute
		operation: anOperation
		group: aGroup
		scope: aScope.
	CGAttributeValue validateMagnitude: aMagnitude.
	attribute := anAttribute.
	operation := anOperation.
	group := aGroup.
	magnitude := aMagnitude.
	scope := aScope.
	^ self
]

{ #category : 'evaluation' }
CGStatContribution >> issuedFrom: anOrigin by: aSource [
	^ self copy bindOrigin: anOrigin source: aSource
]

{ #category : 'accessing' }
CGStatContribution >> magnitude [
	^ magnitude
]

{ #category : 'descriptions' }
CGStatContribution >> magnitudeDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #magnitude;
		label: 'Magnitude';
		priority: 40;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGStatContribution >> operation [
	^ operation
]

{ #category : 'descriptions' }
CGStatContribution >> operationDescription [
	<magritteDescription>
	^ MASymbolDescription new
		accessor: #operation;
		label: 'Operation';
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGStatContribution >> origin [
	^ origin
]

{ #category : 'descriptions' }
CGStatContribution >> originDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #origin;
		label: 'Equipped origin';
		classes: {Object};
		priority: 60;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGStatContribution >> scope [
	^ scope
]

{ #category : 'descriptions' }
CGStatContribution >> scopeDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #scope;
		label: 'Scope';
		classes: {CGStatScope};
		priority: 50;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGStatContribution >> source [
	^ source
]

{ #category : 'descriptions' }
CGStatContribution >> sourceDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #source;
		label: 'Source rule or set bonus';
		priority: 70;
		beReadOnly;
		yourself
]
