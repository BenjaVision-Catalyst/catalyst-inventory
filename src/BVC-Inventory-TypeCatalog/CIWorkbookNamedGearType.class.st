Class {
	#name : 'CIWorkbookNamedGearType',
	#superclass : 'CIGearType',
	#instVars : [
		'layout',
		'sourceInformation',
		'fixedTalent',
		'gearFamily'
	],
	#category : 'BVC-Inventory-TypeCatalog',
	#package : 'BVC-Inventory-TypeCatalog'
}

{ #category : 'instance creation' }
CIWorkbookNamedGearType class >> id: anId name: aName layout: itemLayout sockets: sockets information: information [
	^ (self
		id: anId
		name: aName
		slot: 'Mask'
		attributes: #()
		sockets: sockets) initializeLayout: itemLayout information: information
]

{ #category : 'instance creation' }
CIWorkbookNamedGearType class >> id: anId name: aName slot: gearSlot layout: itemLayout sockets: sockets information: information [
	^ (self
		id: anId
		name: aName
		slot: gearSlot
		attributes: #()
		sockets: sockets) initializeLayout: itemLayout information: information
]

{ #category : 'accessing' }
CIWorkbookNamedGearType >> fixedTalent [
	^ fixedTalent
]

{ #category : 'initialization' }
CIWorkbookNamedGearType >> fixedTalent: aTalent [
	fixedTalent := aTalent
]

{ #category : 'descriptions' }
CIWorkbookNamedGearType >> fixedTalentDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #fixedTalent;
		label: 'Fixed talent';
		classes: {CIItemTalent};
		reference: (MAStringDescription new
				accessor: #displayName;
				yourself) asContainer;
		priority: 106;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIWorkbookNamedGearType >> gearFamily [
	^ gearFamily
]

{ #category : 'initialization' }
CIWorkbookNamedGearType >> gearFamily: family [
	gearFamily := family
]

{ #category : 'descriptions' }
CIWorkbookNamedGearType >> gearFamilyDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #gearFamily;
		label: 'Gear family';
		classes: {CIGearFamily};
		reference: (MAStringDescription new
				accessor: #manufacturer;
				yourself) asContainer;
		priority: 104;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIWorkbookNamedGearType >> gearFamilyIdentifier [
	gearFamily ifNotNil: [ ^ gearFamily id ].
	^ sourceInformation
		at: #brand
		ifPresent: [ :brand | CIWorkbookFamilyData brandIdentifierFor: brand ]
		ifAbsent: [ nil ]
]

{ #category : 'accessing' }
CIWorkbookNamedGearType >> generationLayout [
	^ layout
]

{ #category : 'descriptions' }
CIWorkbookNamedGearType >> generationLayoutDescription [
	<magritteDescription>
	^ (MAToOneRelationDescription new
		accessor: #generationLayout;
		label: 'Generation layout';
		classes: {CIGearGenerationLayout};
		reference: (MAStringDescription new
				accessor: #evidence;
				yourself) asContainer;
		yourself)
		priority: 105;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CIWorkbookNamedGearType >> initializeLayout: itemLayout information: information [
	layout := itemLayout.
	sourceInformation := information collect: #copy.
	sourceInformation
		at: #brand
		ifPresent: [ :brand | self inspectorIdentity: {'inspectorManufacturer' -> brand} asDictionary ].
	^ self
]

{ #category : 'spawning' }
CIWorkbookNamedGearType >> inventoryFamilyMetadata [
	gearFamily
		ifNotNil: [ ^ {#brandIdentifier -> gearFamily id.
				#brandName -> gearFamily manufacturer} asDictionary ].
	^ sourceInformation
		at: #brand
		ifPresent: [ :brand | {#brandName -> brand} asDictionary ]
		ifAbsent: [ Dictionary new ]
]

{ #category : 'spawning' }
CIWorkbookNamedGearType >> inventoryItem: itemIdentifier values: values talentIdentifier: aTalentIdentifier [
	| socketIds item |
	socketIds := layout hasModSocketLayout
			ifTrue: [ layout modSockets collect: #id ]
			ifFalse: [ socketIdentifiers ].
	item := self
			inventoryItem: itemIdentifier
			attributes: (layout attributesFor: values)
			sockets: (socketIds
					collect: [ :id | CIInventoryModSlotSummary slot: id equippedMod: nil ])
			talentIdentifier: aTalentIdentifier.
	layout hasModSocketLayout ifTrue: [ item pinGenerationLayout: layout ].
	^ item
]

{ #category : 'accessing' }
CIWorkbookNamedGearType >> sourceInformation [
	^ sourceInformation collect: #copy
]

{ #category : 'validation' }
CIWorkbookNamedGearType >> validateInventoryItemValues: values [
	layout completeValues: values
]
