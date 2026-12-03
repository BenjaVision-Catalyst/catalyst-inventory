"
The source declaration shared by item types and items. Attribute names are resolved by the catalog builder.
"
Class {
	#name : 'CGEquipmentSpec',
	#superclass : 'CGLabelledDefinitionSpec',
	#instVars : [
		'fixedAttributes',
		'majorSlots',
		'minorSlots',
		'configuration',
		'talentSlots'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'attributes' }
CGEquipmentSpec >> addFixed: anAttributeName magnitude: aMagnitude [
	fixedAttributes add: anAttributeName -> aMagnitude
]

{ #category : 'attributes' }
CGEquipmentSpec >> addMajor: anAttributeName maximum: aMaximum [
	majorSlots
		add: (CGAttributeSlotSpec attribute: anAttributeName maximum: aMaximum)
]

{ #category : 'attributes' }
CGEquipmentSpec >> addMajor: anAttributeName minimum: aMinimum maximum: aMaximum [
	majorSlots
		add: (CGAttributeSlotSpec
				attribute: anAttributeName
				minimum: aMinimum
				maximum: aMaximum)
]

{ #category : 'catalog building' }
CGEquipmentSpec >> addMajorPool: aPoolName bounds: attributeBounds [
	majorSlots add: (CGAttributeSlotSpec pool: aPoolName bounds: attributeBounds)
]

{ #category : 'attributes' }
CGEquipmentSpec >> addMinor: anAttributeName maximum: aMaximum [
	minorSlots
		add: (CGAttributeSlotSpec attribute: anAttributeName maximum: aMaximum)
]

{ #category : 'attributes' }
CGEquipmentSpec >> addMinor: anAttributeName minimum: aMinimum maximum: aMaximum [
	minorSlots
		add: (CGAttributeSlotSpec
				attribute: anAttributeName
				minimum: aMinimum
				maximum: aMaximum)
]

{ #category : 'attributes' }
CGEquipmentSpec >> addMinorPool: aPoolName maximums: attributeMaximums excludingMajor: aBoolean [
	self
		addMinorPool: aPoolName
		minimum: nil
		maximums: attributeMaximums
		excludingMajor: aBoolean
]

{ #category : 'attributes' }
CGEquipmentSpec >> addMinorPool: aPoolName minimum: aMinimum maximums: attributeMaximums excludingMajor: aBoolean [
	minorSlots
		add: (CGAttributeSlotSpec
				pool: aPoolName
				minimum: aMinimum
				maximums: attributeMaximums
				excludingMajor: aBoolean)
]

{ #category : 'attributes' }
CGEquipmentSpec >> addPresetMajor: anAttributeName magnitude: aMagnitude [
	majorSlots
		add: (CGAttributeSlotSpec preset: anAttributeName magnitude: aMagnitude)
]

{ #category : 'attributes' }
CGEquipmentSpec >> addPresetMinor: anAttributeName magnitude: aMagnitude [
	minorSlots
		add: (CGAttributeSlotSpec preset: anAttributeName magnitude: aMagnitude)
]

{ #category : 'talents' }
CGEquipmentSpec >> addTalent: aTalentName [
	talentSlots add: #fixed -> aTalentName
]

{ #category : 'talents' }
CGEquipmentSpec >> addTalentPool: aPoolName [
	talentSlots add: #pool -> aPoolName
]

{ #category : 'configuring' }
CGEquipmentSpec >> configure: aBlock [
	configuration := aBlock
]

{ #category : 'building' }
CGEquipmentSpec >> configureDefinition: aDefinition [
	configuration ifNotNil: [ :block | block value: aDefinition ]
]

{ #category : 'accessing' }
CGEquipmentSpec >> fixedAttributes [
	^ fixedAttributes copy
]

{ #category : 'initialization' }
CGEquipmentSpec >> initialize [
	super initialize.
	fixedAttributes := OrderedCollection new.
	majorSlots := OrderedCollection new.
	minorSlots := OrderedCollection new.
	talentSlots := OrderedCollection new
]

{ #category : 'accessing' }
CGEquipmentSpec >> majorSlots [
	^ majorSlots copy
]

{ #category : 'accessing' }
CGEquipmentSpec >> minorSlots [
	^ minorSlots copy
]

{ #category : 'accessing' }
CGEquipmentSpec >> talentSlots [
	^ talentSlots copy
]
