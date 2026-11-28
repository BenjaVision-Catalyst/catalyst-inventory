Class {
	#name : 'CIWorkbookNamedGearType',
	#superclass : 'CIGearType',
	#instVars : [
		'layout',
		'sourceInformation'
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
CIWorkbookNamedGearType >> gearFamilyIdentifier [
	^ CIWorkbookFamilyData brandIdentifierFor: (sourceInformation at: #brand)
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
	self
		inspectorIdentity: (Dictionary new
				at: 'inspectorManufacturer' put: (sourceInformation at: #brand);
				yourself).
	^ self
]

{ #category : 'spawning' }
CIWorkbookNamedGearType >> inventoryFamilyMetadata [
	^ Dictionary new
		at: #brandName put: (sourceInformation at: #brand);
		yourself
]

{ #category : 'spawning' }
CIWorkbookNamedGearType >> inventoryItem: itemIdentifier values: values talentIdentifier: aTalentIdentifier [
	| typedSockets socketIds item |
	typedSockets := layout modSockets.
	socketIds := typedSockets
			ifEmpty: [ socketIdentifiers ]
			ifNotEmpty: [ typedSockets collect: #id ].
	item := self
			inventoryItem: itemIdentifier
			attributes: (layout attributesFor: values)
			sockets: (socketIds
					collect: [ :id | CIInventoryModSlotSummary slot: id equippedMod: nil ])
			talentIdentifier: aTalentIdentifier.
	typedSockets ifNotEmpty: [ item pinGenerationLayout: layout ].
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
