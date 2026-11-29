Class {
	#name : 'CIItemTalent',
	#superclass : 'Object',
	#instVars : [
		'id',
		'displayName',
		'eligibility',
		'parameters',
		'comment',
		'modeProfiles',
		'gadgetTalentRule'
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

{ #category : 'accessing' }
CIItemTalent >> gadgetTalentRule [
	^ gadgetTalentRule
]

{ #category : 'initialization' }
CIItemTalent >> gadgetTalentRule: aRule [
	gadgetTalentRule := aRule
]

{ #category : 'descriptions' }
CIItemTalent >> gadgetTalentRuleDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #gadgetTalentRule;
		label: 'Gadget talent rule';
		classes: {CIAcostaGoBagRule.
				CICombatMedicRule.
				CITransferenceOverclockRule.
				CIHardWiredFeedbackLoopRule.
				CIHuddleRule.
				CIRiggerGadgetRule};
		reference: (MAStringDescription new
				accessor: #evidence;
				yourself) asContainer;
		priority: 86;
		beReadOnly;
		yourself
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
	(#(weapon Chest Backpack Knees Mask Gloves set) includes: aKind)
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

{ #category : 'descriptions' }
CIItemTalent >> parametersDescription [
	<magritteDescription>
	^ MAMemoDescription new
		accessor: (MAPluggableAccessor
				read: [ :model | 
					| values |
					values := model parameters.
					String cr
						join: (values keys sorted
								collect: [ :key | key asString , ' = ' , (values at: key) printString ]) ]
				write: nil);
		label: 'Parameters';
		beReadOnly;
		priority: 85;
		yourself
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
		reference: (MAStringDescription new
				accessor: #statusLabel;
				yourself) asContainer;
		beReadOnly;
		yourself)
		priority: 90;
		yourself
]

{ #category : 'accessing' }
CIItemTalent >> pvpInspectionProfile [
	^ self modeProfileFor: #pvp
]
