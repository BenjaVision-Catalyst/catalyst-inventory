"
Represents the current application of a Bluescreen mark. Reapplying the mark replaces this object so an earlier expiry cannot remove the refresh.
"
Class {
	#name : 'CIBluescreenMark',
	#superclass : 'CFObject',
	#instVars : [
		'targetIdentifier'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIBluescreenMark class >> target: targetId [
	^ self new initializeTarget: targetId
]

{ #category : 'initialization' }
CIBluescreenMark >> initializeTarget: targetId [
	targetIdentifier := targetId copy.
	^ self
]

{ #category : 'accessing' }
CIBluescreenMark >> targetIdentifier [
	^ targetIdentifier copy
]

{ #category : 'descriptions' }
CIBluescreenMark >> targetIdentifierDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #targetIdentifier;
		label: 'Target identifier';
		beReadOnly;
		yourself
]
