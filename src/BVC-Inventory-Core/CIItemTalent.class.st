Class {
	#name : 'CIItemTalent',
	#superclass : 'Object',
	#instVars : [
		'id',
		'displayName',
		'eligibility',
		'parameters',
		'comment',
		'modeProfiles'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIItemTalent class >> id: anId name: aName eligibility: aKind parameters: aDictionary [
	^ self new
		initializeId: anId
		name: aName
		eligibility: aKind
		parameters: aDictionary
]

{ #category : 'instance creation' }
CIItemTalent class >> id: anId name: aName eligibility: aKind parameters: aDictionary comment: aString [
	^ (self
		id: anId
		name: aName
		eligibility: aKind
		parameters: aDictionary)
		initializeComment: aString;
		yourself
]

{ #category : 'gt' }
CIItemTalent >> asGtMagritteViewModel [
	^ CIInventoryMagritte for: self otherwise: [ super asGtMagritteViewModel ]
]

{ #category : 'accessing' }
CIItemTalent >> comment [
	^ comment ifNil: [ '' ] ifNotNil: [ comment copy ]
]

{ #category : 'descriptions' }
CIItemTalent >> commentDescription [
	<magritteDescription>
	^ (MAMemoDescription new
		accessor: #comment;
		label: 'Effect';
		beReadOnly;
		yourself)
		priority: 40;
		yourself
]

{ #category : 'descriptions' }
CIItemTalent >> descriptionContainerCompactIdentity: container [
	<magritteContainer>
	(container respondsTo: #compactIdentityReference:)
		ifTrue: [ container compactIdentityReference: self displayNameDescription asContainer ].
	^ container
]

{ #category : 'descriptions' }
CIItemTalent >> descriptionContainerDetailPresentation: container [
	<magritteContainer>
	(container respondsTo: #blocPresentationStencil:)
		ifTrue: [ Smalltalk
				at: #CFMaDetailPresentation
				ifPresent: [ :presentation | container blocPresentationStencil: [ :memento | presentation new ] ] ].
	^ container
]

{ #category : 'descriptions' }
CIItemTalent >> descriptionContainerParameters: container [
	<magritteContainer>
	(CIInventoryMagritte parameterDescriptionsFor: self parameters)
		do: [ :description | container add: description ].
	^ container
]

{ #category : 'accessing' }
CIItemTalent >> displayName [
	^ displayName copy
]

{ #category : 'descriptions' }
CIItemTalent >> displayNameDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: #displayName;
		label: 'Name';
		beReadOnly;
		yourself)
		priority: 20;
		yourself
]

{ #category : 'accessing' }
CIItemTalent >> eligibility [
	^ eligibility
]

{ #category : 'accessing' }
CIItemTalent >> eligibilityText [
	^ self eligibility asString
]

{ #category : 'descriptions' }
CIItemTalent >> eligibilityTextDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: #eligibilityText;
		label: 'Eligibility';
		beReadOnly;
		yourself)
		priority: 30;
		yourself
]

{ #category : 'gt' }
CIItemTalent >> hasMagritteDescription [
	^ true
]

{ #category : 'accessing' }
CIItemTalent >> id [
	^ id copy
]

{ #category : 'descriptions' }
CIItemTalent >> idDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: #id;
		label: 'Talent ID';
		beReadOnly;
		yourself)
		priority: 10;
		yourself
]

{ #category : 'initialization' }
CIItemTalent >> initializeComment: aString [
	comment := aString copy
]

{ #category : 'initialization' }
CIItemTalent >> initializeId: anId name: aName eligibility: aKind parameters: aDictionary [
	(anId isString and: [ anId notEmpty ])
		ifFalse: [ self error: 'Talent ID required' ].
	(#(weapon Chest Backpack set) includes: aKind)
		ifFalse: [ self error: 'Invalid talent eligibility' ].
	id := anId copy.
	displayName := aName copy.
	eligibility := aKind.
	parameters := aDictionary copy.
	^ self
]

{ #category : 'initialization' }
CIItemTalent >> modeProfile: profile for: mode [
	modeProfiles ifNil: [ modeProfiles := Dictionary new ].
	modeProfiles at: mode put: profile
]

{ #category : 'accessing' }
CIItemTalent >> modeProfileFor: mode [
	modeProfiles ifNil: [ ^ nil ].
	^ modeProfiles at: mode ifAbsent: [ nil ]
]

{ #category : 'accessing' }
CIItemTalent >> parameters [
	^ parameters copy
]

{ #category : 'accessing' }
CIItemTalent >> parametersForMode: mode [
	| profile resolved |
	mode = #pve ifTrue: [ ^ self parameters ].
	profile := self modeProfileFor: mode.
	(profile notNil and: [ profile isResolved ]) ifFalse: [ ^ nil ].
	resolved := self parameters.
	profile parameters
		keysAndValuesDo: [ :key :value | resolved at: key put: value ].
	^ resolved
]

{ #category : 'copying' }
CIItemTalent >> postCopy [
	super postCopy.
	modeProfiles := modeProfiles ifNotNil: #copy
]

{ #category : 'printing' }
CIItemTalent >> printOn: stream [
	stream nextPutAll: self displayName
]

{ #category : 'descriptions' }
CIItemTalent >> pvpDescription [
	<magritteDescription>
	^ (MAToOneRelationDescription new
		accessor: #pvpInspectionProfile;
		label: 'PvP profile';
		classes: {CITalentModeProfile};
		beReadOnly;
		yourself)
		priority: 90;
		yourself
]

{ #category : 'accessing' }
CIItemTalent >> pvpInspectionProfile [
	^ self modeProfileFor: #pvp
]
