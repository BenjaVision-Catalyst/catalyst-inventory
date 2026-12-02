"
Declares a modifier that contributes an attribute value to a stat.
"
Class {
	#name : 'CGAttributeModifierSpec',
	#superclass : 'CFObject',
	#instVars : [
		'sourceAttribute',
		'attribute',
		'operation',
		'group',
		'scope'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGAttributeModifierSpec class >> from: aSourceName to: anAttributeName operation: anOperation group: aGroupName scope: aScope [
	^ self new
		initializeFrom: aSourceName
		to: anAttributeName
		operation: anOperation
		group: aGroupName
		scope: aScope
]

{ #category : 'accessing' }
CGAttributeModifierSpec >> attribute [
	^ attribute
]

{ #category : 'accessing' }
CGAttributeModifierSpec >> group [
	^ group
]

{ #category : 'initialization' }
CGAttributeModifierSpec >> initializeFrom: aSourceName to: anAttributeName operation: anOperation group: aGroupName scope: aScope [
	sourceAttribute := aSourceName.
	attribute := anAttributeName.
	operation := anOperation.
	group := aGroupName.
	scope := aScope.
	^ self
]

{ #category : 'accessing' }
CGAttributeModifierSpec >> operation [
	^ operation
]

{ #category : 'accessing' }
CGAttributeModifierSpec >> scope [
	^ scope
]

{ #category : 'accessing' }
CGAttributeModifierSpec >> sourceAttribute [
	^ sourceAttribute
]
