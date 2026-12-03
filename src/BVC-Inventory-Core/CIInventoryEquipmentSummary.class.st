"
Authorized projection of one individual tool, weapon, gear item or gadget. Inventory type count is independent of stack quantity.
"
Class {
	#name : 'CIInventoryEquipmentSummary',
	#superclass : 'CIInventoryItemSummary',
	#instVars : [
		'presentationKind',
		'inventoryTypeCount',
		'modSlots',
		'offensiveAttributes',
		'defensiveAttributes',
		'utilityAttributes',
		'brandIdentifier',
		'talentIdentifier',
		'expertiseLevel',
		'equippedSlotIdentifier',
		'equippedSlotKnown'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIInventoryEquipmentSummary class >> item: itemId fromDefinition: definition metadata: metadata [
	^ (self item: itemId fromDefinition: definition) initializeMetadata: metadata
]

{ #category : 'descriptions' }
CIInventoryEquipmentSummary >> attributeField: selector label: aLabel [
	^ self
		readOnly: (MAToManyScalarRelationDescription new
				accessor: selector;
				label: aLabel;
				classes: {String};
				reference: (MAStringDescription new
						accessor: MANullAccessor new;
						yourself);
				beOrdered;
				yourself)
]

{ #category : 'initialization' }
CIInventoryEquipmentSummary >> attributesAt: key in: metadata [
	| values |
	values := (metadata at: key ifAbsent: [ #() ]) asArray.
	(values size <= 16
		and: [ values
				allSatisfy: [ :value | value isString and: [ value size between: 1 and: 128 ] ] ])
		ifFalse: [ self error: 'Invalid equipment attribute identifiers' ].
	^ values collect: #copy
]

{ #category : 'accessing' }
CIInventoryEquipmentSummary >> brandIdentifier [
	^ brandIdentifier copy
]

{ #category : 'descriptions' }
CIInventoryEquipmentSummary >> brandIdentifierDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: #brandIdentifier;
		label: 'Brand';
		beReadOnly;
		yourself)
		priority: 80;
		yourself
]

{ #category : 'accessing' }
CIInventoryEquipmentSummary >> defensiveAttributes [
	^ defensiveAttributes collect: #copy
]

{ #category : 'descriptions' }
CIInventoryEquipmentSummary >> defensiveAttributesDescription [
	<magritteDescription>
	^ (self attributeField: #defensiveAttributes label: 'Defensive attributes')
		priority: 76;
		yourself
]

{ #category : 'accessing' }
CIInventoryEquipmentSummary >> equippedSlotIdentifier [
	^ equippedSlotIdentifier copy
]

{ #category : 'accessing' }
CIInventoryEquipmentSummary >> equippedSlotIdentifier: slot [
	equippedSlotIdentifier := slot copy.
	equippedSlotKnown := true
]

{ #category : 'accessing' }
CIInventoryEquipmentSummary >> expertiseLevel [
	^ expertiseLevel
]

{ #category : 'descriptions' }
CIInventoryEquipmentSummary >> expertiseLevelDescription [
	<magritteDescription>
	^ (MANumberDescription new
		accessor: #expertiseLevel;
		label: 'Expertise';
		min: 0;
		beReadOnly;
		yourself)
		priority: 82;
		yourself
]

{ #category : 'initialization' }
CIInventoryEquipmentSummary >> initializeMetadata: metadata [
	presentationKind := metadata at: #presentationKind.
	(#('tool' 'weapon' 'gear' 'gadget') includes: presentationKind)
		ifFalse: [ self error: 'Unsupported equipment kind' ].
	presentationKind := presentationKind copy.
	inventoryTypeCount := metadata at: #inventoryTypeCount.
	(inventoryTypeCount isInteger and: [ inventoryTypeCount >= 0 ])
		ifFalse: [ self error: 'Invalid inventory type count' ].
	modSlots := (metadata at: #modSlots ifAbsent: [ #() ]) asArray copy.
	(modSlots size <= 16
		and: [ modSlots allSatisfy: [ :slot | slot isKindOf: CIInventoryModSlotSummary ] ])
		ifFalse: [ self error: 'Invalid mod slots' ].
	(modSlots collect: #slotIdentifier) asSet size = modSlots size
		ifFalse: [ self error: 'Duplicate mod slot' ].
	offensiveAttributes := self attributesAt: #offensiveAttributes in: metadata.
	defensiveAttributes := self attributesAt: #defensiveAttributes in: metadata.
	utilityAttributes := self attributesAt: #utilityAttributes in: metadata.
	brandIdentifier := self optionalIdentifierAt: #brandIdentifier in: metadata.
	talentIdentifier := self optionalIdentifierAt: #talentIdentifier in: metadata.
	expertiseLevel := metadata at: #expertiseLevel ifAbsent: [ nil ].
	(expertiseLevel isNil
		or: [ expertiseLevel isInteger and: [ expertiseLevel >= 0 ] ])
		ifFalse: [ self error: 'Invalid expertise level' ].
	equippedSlotIdentifier := self
			optionalIdentifierAt: #equippedSlotIdentifier
			in: metadata.
	^ self
]

{ #category : 'accessing' }
CIInventoryEquipmentSummary >> inventoryTypeCount [
	^ inventoryTypeCount
]

{ #category : 'accessing' }
CIInventoryEquipmentSummary >> inventoryTypeCount: aCount [
	inventoryTypeCount := aCount
]

{ #category : 'descriptions' }
CIInventoryEquipmentSummary >> inventoryTypeCountDescription [
	<magritteDescription>
	^ (MANumberDescription new
		accessor: #inventoryTypeCount;
		label: 'Items of this type';
		min: 0;
		beRequired;
		beReadOnly;
		yourself)
		priority: 60;
		yourself
]

{ #category : 'testing' }
CIInventoryEquipmentSummary >> isEquippedEquipment [
	^ equippedSlotIdentifier notNil
]

{ #category : 'accessing' }
CIInventoryEquipmentSummary >> modSlots [
	^ modSlots copy
]

{ #category : 'descriptions' }
CIInventoryEquipmentSummary >> modSlotsDescription [
	<magritteDescription>
	^ (MAToManyRelationDescription new
		accessor: #modSlots;
		label: 'Mod slots';
		classes: {CIInventoryModSlotSummary};
		beOrdered;
		reference: (MAStringDescription new
				accessor: #slotIdentifier;
				yourself) asContainer;
		beReadOnly;
		yourself)
		priority: 70;
		yourself
]

{ #category : 'accessing' }
CIInventoryEquipmentSummary >> offensiveAttributes [
	^ offensiveAttributes collect: #copy
]

{ #category : 'descriptions' }
CIInventoryEquipmentSummary >> offensiveAttributesDescription [
	<magritteDescription>
	^ (self attributeField: #offensiveAttributes label: 'Offensive attributes')
		priority: 75;
		yourself
]

{ #category : 'initialization' }
CIInventoryEquipmentSummary >> optionalIdentifierAt: key in: metadata [
	| value |
	value := metadata at: key ifAbsent: [ ^ nil ].
	value ifNil: [ ^ nil ].
	(value isString and: [ value size between: 1 and: 128 ])
		ifFalse: [ self error: 'Invalid equipment identifier' ].
	^ value copy
]

{ #category : 'accessing' }
CIInventoryEquipmentSummary >> presentationKind [
	^ presentationKind copy
]

{ #category : 'descriptions' }
CIInventoryEquipmentSummary >> presentationKindDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: #presentationKind;
		label: 'Presentation kind';
		beReadOnly;
		yourself)
		priority: 50;
		yourself
]

{ #category : 'descriptions' }
CIInventoryEquipmentSummary >> readOnly: description [
	(description respondsTo: #readOnly:)
		ifTrue: [ description readOnly: true ]
		ifFalse: [ description readonly: true ].
	^ description
]

{ #category : 'private' }
CIInventoryEquipmentSummary >> replaceModSocket: aSocket [
	(modSlots anySatisfy: [ :slot | slot slotIdentifier = aSocket slotIdentifier ])
		ifTrue: [ modSlots := modSlots
					collect: [ :slot | 
						slot slotIdentifier = aSocket slotIdentifier
							ifTrue: [ aSocket ]
							ifFalse: [ slot ] ] ]
		ifFalse: [ modSlots := modSlots copyWith: aSocket ]
]

{ #category : 'accessing' }
CIInventoryEquipmentSummary >> talentIdentifier [
	^ talentIdentifier copy
]

{ #category : 'descriptions' }
CIInventoryEquipmentSummary >> talentIdentifierDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: #talentIdentifier;
		label: 'Talent';
		beReadOnly;
		yourself)
		priority: 81;
		yourself
]

{ #category : 'accessing' }
CIInventoryEquipmentSummary >> tierId [
	presentationKind = 'gadget' ifTrue: [ ^ nil ].
	^ super tierId
]

{ #category : 'descriptions' }
CIInventoryEquipmentSummary >> tierIdDescription [
	<magritteDescription>
	^ presentationKind = 'gadget' ifFalse: [ super tierIdDescription ]
]

{ #category : 'accessing' }
CIInventoryEquipmentSummary >> utilityAttributes [
	^ utilityAttributes collect: #copy
]

{ #category : 'descriptions' }
CIInventoryEquipmentSummary >> utilityAttributesDescription [
	<magritteDescription>
	^ (self attributeField: #utilityAttributes label: 'Utility attributes')
		priority: 77;
		yourself
]

{ #category : 'modding' }
CIInventoryEquipmentSummary >> withMod: aModIdentifier inSocket: socketIdentifier [
	| slot updated |
	(modSlots
		anySatisfy: [ :each | each slotIdentifier = socketIdentifier and: [ each isLocked ] ])
		ifTrue: [ self error: 'Factory attachment is locked' ].
	slot := CIInventoryModSlotSummary
			slot: socketIdentifier
			equippedMod: aModIdentifier.
	updated := self copy.
	updated replaceModSocket: slot.
	^ updated
]
