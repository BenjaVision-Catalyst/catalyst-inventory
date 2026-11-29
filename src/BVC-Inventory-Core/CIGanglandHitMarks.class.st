"
Shared Gangland Hit marks in a combat encounter, indexed by agent across Underboss instances.
"
Class {
	#name : 'CIGanglandHitMarks',
	#superclass : 'CFObject',
	#instVars : [
		'marksByAgent'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'initialization' }
CIGanglandHitMarks >> initialize [
	super initialize.
	marksByAgent := Dictionary new
]

{ #category : 'combat' }
CIGanglandHitMarks >> markTarget: targetId forAgent: agentId upTo: capacity [
	| previous |
	previous := marksByAgent at: agentId ifAbsent: [ nil ].
	(previous notNil and: [ previous targetIdentifier = targetId ])
		ifTrue: [ ^ previous ].
	(self marksOn: targetId) size >= capacity ifTrue: [ ^ nil ].
	^ marksByAgent
		at: agentId copy
		put: (CIGanglandHitMark agent: agentId target: targetId)
]

{ #category : 'accessing' }
CIGanglandHitMarks >> marks [
	^ marksByAgent values asArray
]

{ #category : 'descriptions' }
CIGanglandHitMarks >> marksDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #marks;
		label: 'Gangland Hit marks';
		classes: {CIGanglandHitMark};
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIGanglandHitMarks >> marksOn: targetId [
	^ self marks select: [ :mark | mark targetIdentifier = targetId ]
]
