"
Declares a reusable pool of named catalog definitions.
"
Class {
	#name : 'CGPoolSpec',
	#superclass : 'CGLabelledDefinitionSpec',
	#instVars : [
		'poolClass',
		'members'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'accessing' }
CGPoolSpec >> members [
	^ members
]

{ #category : 'accessing' }
CGPoolSpec >> members: aValue [
	members := aValue asArray copy
]

{ #category : 'accessing' }
CGPoolSpec >> poolClass [
	^ poolClass
]

{ #category : 'accessing' }
CGPoolSpec >> poolClass: aValue [
	poolClass := aValue
]
