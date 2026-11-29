"
An Underboss mark linking an agent to one enemy during a shared combat encounter.
"
Class {
	#name : 'CIGanglandHitMark',
	#superclass : 'CFObject',
	#instVars : [
		'agentIdentifier',
		'targetIdentifier'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIGanglandHitMark class >> agent: agentId target: targetId [
	^ self new initializeAgent: agentId target: targetId
]

{ #category : 'accessing' }
CIGanglandHitMark >> agentIdentifier [
	^ agentIdentifier copy
]

{ #category : 'descriptions' }
CIGanglandHitMark >> agentIdentifierDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #agentIdentifier;
		label: 'Agent identifier';
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CIGanglandHitMark >> initializeAgent: agentId target: targetId [
	agentIdentifier := agentId copy.
	targetIdentifier := targetId copy.
	^ self
]

{ #category : 'accessing' }
CIGanglandHitMark >> targetIdentifier [
	^ targetIdentifier copy
]

{ #category : 'descriptions' }
CIGanglandHitMark >> targetIdentifierDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #targetIdentifier;
		label: 'Target identifier';
		priority: 20;
		beReadOnly;
		yourself
]
