Class {
	#name : 'CIInventoryCatalogGear',
	#superclass : 'CIInventoryGearSummary',
	#instVars : [
		'rolledAttributes',
		'pinnedGenerationLayout'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'accessing' }
CIInventoryCatalogGear >> coreAttributes [
	| coreIds |
	pinnedGenerationLayout ifNil: [ ^ {self primaryAttribute} ].
	coreIds := (pinnedGenerationLayout slots select: [ :slot | slot role = #core ])
			collect: #id.
	^ {self primaryAttribute}
		, (rolledAttributes
				select: [ :attribute | coreIds includes: attribute generationSlotIdentifier ])
]

{ #category : 'descriptions' }
CIInventoryCatalogGear >> coreAttributesDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #coreAttributes;
		label: 'Core attributes';
		classes: {CIInventoryGearAttributeSummary};
		beOrdered;
		reference: (MAStringDescription new
				accessor: #displayName;
				yourself) asContainer;
		priority: 109;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CIInventoryCatalogGear >> initializeMetadata: metadata [
	super initializeMetadata: metadata.
	rolledAttributes := (metadata at: #rolledAttributes) asArray copy.
	^ self
]

{ #category : 'accessing' }
CIInventoryCatalogGear >> minorAttributes [
	| coreIds |
	pinnedGenerationLayout ifNil: [ ^ self rolledAttributes ].
	coreIds := (pinnedGenerationLayout slots select: [ :slot | slot role = #core ])
			collect: #id.
	^ rolledAttributes
		reject: [ :attribute | coreIds includes: attribute generationSlotIdentifier ]
]

{ #category : 'initialization' }
CIInventoryCatalogGear >> pinGenerationLayout: layout [
	pinnedGenerationLayout
		ifNotNil: [ self error: 'The gear layout is already pinned' ].
	pinnedGenerationLayout := layout
]

{ #category : 'accessing' }
CIInventoryCatalogGear >> pinnedGenerationLayout [
	^ pinnedGenerationLayout
]

{ #category : 'descriptions' }
CIInventoryCatalogGear >> pinnedGenerationLayoutDescription [
	<magritteDescription>
	pinnedGenerationLayout ifNil: [ ^ nil ].
	^ MAToOneRelationDescription new
		accessor: #pinnedGenerationLayout;
		label: 'Generation layout';
		classes: {CIGearGenerationLayout};
		reference: (MAStringDescription new
				accessor: #evidence;
				yourself) asContainer;
		priority: 110;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIInventoryCatalogGear >> rolledAttributes [
	^ rolledAttributes copy
]

{ #category : 'descriptions' }
CIInventoryCatalogGear >> rolledAttributesDescription [
	<magritteDescription>
	^ (MAToManyRelationDescription new
		accessor: #minorAttributes;
		label: 'Rolled minor attributes';
		classes: {CIInventoryGearAttributeSummary};
		beOrdered;
		reference: (MAStringDescription new
				accessor: #displayName;
				yourself) asContainer;
		yourself)
		priority: 111;
		beReadOnly;
		yourself
]
