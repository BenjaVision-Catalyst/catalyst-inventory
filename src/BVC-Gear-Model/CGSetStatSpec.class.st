"
Declares a stat contribution and an optional source item type.
"
Class {
	#name : 'CGSetStatSpec',
	#superclass : 'CFObject',
	#instVars : [
		'attribute',
		'operation',
		'group',
		'magnitude',
		'sourceType'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGSetStatSpec class >> flat: aMagnitude to: anAttributeName [
	^ self new
		initializeAttribute: anAttributeName
		operation: #flat
		group: nil
		magnitude: aMagnitude
]

{ #category : 'instance creation' }
CGSetStatSpec class >> groupBonus: aFraction to: anAttributeName group: aGroupName [
	^ self new
		initializeAttribute: anAttributeName
		operation: #groupBonus
		group: aGroupName
		magnitude: aFraction
]

{ #category : 'accessing' }
CGSetStatSpec >> attribute [
	^ attribute
]

{ #category : 'accessing' }
CGSetStatSpec >> group [
	^ group
]

{ #category : 'initialization' }
CGSetStatSpec >> initializeAttribute: anAttributeName operation: anOperation group: aGroupName magnitude: aMagnitude [
	attribute := anAttributeName.
	operation := anOperation.
	group := aGroupName.
	magnitude := aMagnitude.
	^ self
]

{ #category : 'accessing' }
CGSetStatSpec >> magnitude [
	^ magnitude
]

{ #category : 'accessing' }
CGSetStatSpec >> operation [
	^ operation
]

{ #category : 'accessing' }
CGSetStatSpec >> sourceType [
	^ sourceType
]

{ #category : 'accessing' }
CGSetStatSpec >> sourceType: aTypeName [
	sourceType := aTypeName
]
