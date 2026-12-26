Class {
	#name : 'CIInventoryGearSummary',
	#superclass : 'CIInventoryEquipmentSummary',
	#instVars : [
		'brandName',
		'gearSlotIdentifier',
		'requiredPlayerLevel',
		'isJunk',
		'isFavorite',
		'isProficient',
		'primaryAttribute',
		'maximumAttributes',
		'talentIdentifiers'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'equipment' }
CIInventoryGearSummary class >> wearableSlotFor: row [
	| slot |
	(row isKindOf: CIInventoryGearSummary) ifFalse: [ ^ nil ].
	slot := row gearSlotIdentifier.
	((#('Mask' 'Backpack' 'Chest' 'Gloves' 'KneePads') includes: slot)
		and: [ row permitsCapturedEquipmentSlot: slot ]) ifFalse: [ ^ nil ].
	^ slot
]

{ #category : 'accessing' }
CIInventoryGearSummary >> brandName [
	^ brandName copy
]

{ #category : 'descriptions' }
CIInventoryGearSummary >> brandNameDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: #brandName;
		label: 'Brand name';
		yourself)
		priority: 90;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIInventoryGearSummary >> equippedSlotIdentifier [
	^ equippedSlotKnown == true
		ifTrue: [ super equippedSlotIdentifier ]
		ifFalse: [ super equippedSlotIdentifier ifNil: [ self gearSlotIdentifier ] ]
]

{ #category : 'initialization' }
CIInventoryGearSummary >> flagAt: key in: metadata [
	| flag |
	flag := metadata at: key ifAbsent: [ false ].
	(flag == true or: [ flag == false ])
		ifFalse: [ self error: 'Invalid gear flag' ].
	^ flag
]

{ #category : 'accessing' }
CIInventoryGearSummary >> gearSlotIdentifier [
	^ gearSlotIdentifier copy
]

{ #category : 'descriptions' }
CIInventoryGearSummary >> gearSlotIdentifierDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: #gearSlotIdentifier;
		label: 'Gear slot';
		yourself)
		priority: 91;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CIInventoryGearSummary >> initializeMetadata: metadata [
	super initializeMetadata: metadata.
	self presentationKind = 'gear' ifFalse: [ self error: 'Expected gear' ].
	brandName := self optionalIdentifierAt: #brandName in: metadata.
	gearSlotIdentifier := self
			optionalIdentifierAt: #gearSlotIdentifier
			in: metadata.
	requiredPlayerLevel := metadata at: #requiredPlayerLevel ifAbsent: [ nil ].
	(requiredPlayerLevel isNil
		or: [ requiredPlayerLevel isInteger and: [ requiredPlayerLevel >= 0 ] ])
		ifFalse: [ self error: 'Invalid required player level' ].
	isJunk := self flagAt: #isJunk in: metadata.
	isFavorite := self flagAt: #isFavorite in: metadata.
	isProficient := self flagAt: #isProficient in: metadata.
	primaryAttribute := metadata at: #primaryAttribute ifAbsent: [ nil ].
	(primaryAttribute isNil
		or: [ primaryAttribute isKindOf: CIInventoryGearAttributeSummary ])
		ifFalse: [ self error: 'Invalid primary attribute' ].
	maximumAttributes := self attributesAt: #maximumAttributes in: metadata.
	(maximumAttributes
		allSatisfy: [ :id |
			self offensiveAttributes , self defensiveAttributes , self utilityAttributes
				includes: id ])
		ifFalse: [ self error: 'Maximum attribute must exist on this item' ].
	talentIdentifiers := self attributesAt: #talentIdentifiers in: metadata.
	^ self
]

{ #category : 'accessing' }
CIInventoryGearSummary >> isFavorite [
	^ isFavorite
]

{ #category : 'descriptions' }
CIInventoryGearSummary >> isFavoriteDescription [
	<magritteDescription>
	^ (MABooleanDescription new
		accessor: #isFavorite;
		label: 'Favorite';
		yourself)
		priority: 94;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIInventoryGearSummary >> isJunk [
	^ isJunk
]

{ #category : 'descriptions' }
CIInventoryGearSummary >> isJunkDescription [
	<magritteDescription>
	^ (MABooleanDescription new
		accessor: #isJunk;
		label: 'Marked as junk';
		yourself)
		priority: 93;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIInventoryGearSummary >> isProficient [
	^ isProficient
]

{ #category : 'descriptions' }
CIInventoryGearSummary >> isProficientDescription [
	<magritteDescription>
	^ (MABooleanDescription new
		accessor: #isProficient;
		label: 'Proficient';
		yourself)
		priority: 95;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIInventoryGearSummary >> maximumAttributes [
	^ maximumAttributes collect: #copy
]

{ #category : 'descriptions' }
CIInventoryGearSummary >> maximumAttributesDescription [
	<magritteDescription>
	^ (self attributeField: #maximumAttributes label: 'Maximum attributes')
		priority: 97;
		yourself
]

{ #category : 'accessing' }
CIInventoryGearSummary >> primaryAttribute [
	^ primaryAttribute
]

{ #category : 'descriptions' }
CIInventoryGearSummary >> primaryAttributeDescription [
	<magritteDescription>
	^ (MAToOneRelationDescription new
		accessor: #primaryAttribute;
		label: 'Primary attribute';
		classes: {CIInventoryGearAttributeSummary};
		reference: (MAStringDescription new
				accessor: #displayName;
				yourself) asContainer;
		yourself)
		priority: 96;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIInventoryGearSummary >> requiredPlayerLevel [
	^ requiredPlayerLevel
]

{ #category : 'descriptions' }
CIInventoryGearSummary >> requiredPlayerLevelDescription [
	<magritteDescription>
	^ (MANumberDescription new
		accessor: #requiredPlayerLevel;
		label: 'Required player level';
		min: 0;
		yourself)
		priority: 92;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIInventoryGearSummary >> talentIdentifiers [
	^ talentIdentifiers collect: #copy
]

{ #category : 'descriptions' }
CIInventoryGearSummary >> talentIdentifiersDescription [
	<magritteDescription>
	^ (self attributeField: #talentIdentifiers label: 'Talents')
		priority: 98;
		yourself
]
