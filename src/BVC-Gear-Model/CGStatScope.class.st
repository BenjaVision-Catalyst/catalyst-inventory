"
Restricts a contribution to the originating item, a source type, or a recipient.
"
Class {
	#name : 'CGStatScope',
	#superclass : 'CFObject',
	#instVars : [
		'sourceType',
		'recipient',
		'localToOrigin',
		'combatMode'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGStatScope class >> equippedItem [
	^ self
		sourceType: nil
		recipient: nil
		localToOrigin: true
]

{ #category : 'instance creation' }
CGStatScope class >> recipient: aRecipient [
	^ self
		sourceType: nil
		recipient: aRecipient
		localToOrigin: false
]

{ #category : 'instance creation' }
CGStatScope class >> sourceType: anItemType [
	^ self
		sourceType: anItemType
		recipient: nil
		localToOrigin: false
]

{ #category : 'instance creation' }
CGStatScope class >> sourceType: anItemType combatMode: aMode [
	^ (self sourceType: anItemType)
		combatMode: aMode;
		yourself
]

{ #category : 'instance creation' }
CGStatScope class >> sourceType: anItemType recipient: aRecipient localToOrigin: aBoolean [
	^ self new
		initializeSourceType: anItemType
		recipient: aRecipient
		localToOrigin: aBoolean
]

{ #category : 'instance creation' }
CGStatScope class >> unrestricted [
	^ self
		sourceType: nil
		recipient: nil
		localToOrigin: false
]

{ #category : 'publishing' }
CGStatScope >> catalogDependencies [
	^ {sourceType}
]

{ #category : 'accessing' }
CGStatScope >> combatMode [
	^ combatMode
]

{ #category : 'private' }
CGStatScope >> combatMode: aMode [
	(aMode isNil or: [ #(pve pvp) includes: aMode ])
		ifFalse: [ self error: 'Expected PvE or PvP for a gear stat scope' ].
	combatMode := aMode
]

{ #category : 'testing' }
CGStatScope >> includes: aContext sourceItem: anItem [
	(self localToOrigin and: [ anItem isNil or: [ aContext sourceItem ~~ anItem ] ])
		ifTrue: [ ^ false ].
	(sourceType notNil and: [ aContext sourceType ~~ sourceType ])
		ifTrue: [ ^ false ].
	(combatMode notNil and: [ (aContext combatMode ifNil: [ #pve ]) ~~ combatMode ])
		ifTrue: [ ^ false ].
	^ recipient isNil or: [ aContext recipient == recipient ]
]

{ #category : 'initialization' }
CGStatScope >> initializeSourceType: anItemType recipient: aRecipient localToOrigin: aBoolean [
	(anItemType isNil or: [ anItemType isKindOf: CGItemType ])
		ifFalse: [ self error: 'Expected a Gear item type for the stat scope' ].
	(aBoolean == true or: [ aBoolean == false ])
		ifFalse: [ self error: 'The source-only setting must be a Boolean' ].
	sourceType := anItemType.
	recipient := aRecipient.
	localToOrigin := aBoolean.
	^ self
]

{ #category : 'accessing' }
CGStatScope >> localToOrigin [
	^ localToOrigin == true
]

{ #category : 'descriptions' }
CGStatScope >> localToOriginDescription [
	<magritteDescription>
	^ MABooleanDescription new
		accessor: #localToOrigin;
		label: 'Originating item only';
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGStatScope >> recipient [
	^ recipient
]

{ #category : 'descriptions' }
CGStatScope >> recipientDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #recipient;
		label: 'Recipient';
		classes: {Object};
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGStatScope >> sourceType [
	^ sourceType
]

{ #category : 'descriptions' }
CGStatScope >> sourceTypeDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #sourceType;
		label: 'Source type';
		classes: {CGItemType};
		priority: 10;
		beReadOnly;
		yourself
]
