"
A reusable description of the values and relationships a Catalyst Gear item can author or generate.
"
Class {
	#name : 'CGItemType',
	#superclass : 'CGLabelledCatalogDefinition',
	#instVars : [
		'attributeLayout',
		'talentSlots',
		'sockets',
		'proficiencyTarget',
		'expertiseFractionPerLevel',
		'maximumExpertiseLevel'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'accessing' }
CGItemType >> attributeLayout [
	^ attributeLayout ifNil: [ attributeLayout := CGAttributeLayout new ]
]

{ #category : 'accessing' }
CGItemType >> attributeLayout: aLayout [
	self requireCatalogDraft.
	(aLayout isKindOf: CGAttributeLayout)
		ifFalse: [ self error: 'Expected an attribute layout' ].
	attributeLayout := aLayout
]

{ #category : 'descriptions' }
CGItemType >> attributeLayoutDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #attributeLayout;
		label: 'Attribute layout';
		classes: {CGAttributeLayout};
		priority: 40;
		yourself
]

{ #category : 'publishing' }
CGItemType >> catalogDependencies [
	^ {attributeLayout} , self talentSlots , self sockets
]

{ #category : 'progression' }
CGItemType >> expertiseFractionPerLevel [
	^ expertiseFractionPerLevel ifNil: [ 0 ]
]

{ #category : 'progression' }
CGItemType >> expertisePerLevel: aFraction cap: aLevel [
	self requireCatalogDraft.
	CGAttributeValue validateMagnitude: aFraction.
	(aFraction >= 0 and: [ aLevel isInteger and: [ aLevel >= 0 ] ])
		ifFalse: [ self error: 'Expected a nonnegative expertise contribution and level cap' ].
	expertiseFractionPerLevel := aFraction.
	maximumExpertiseLevel := aLevel
]

{ #category : 'testing' }
CGItemType >> isSignatureWeaponType [
	^ false
]

{ #category : 'progression' }
CGItemType >> maximumExpertiseLevel [
	^ maximumExpertiseLevel ifNil: [ 0 ]
]

{ #category : 'accessing' }
CGItemType >> proficiencyTarget [
	^ proficiencyTarget
]

{ #category : 'accessing' }
CGItemType >> proficiencyTarget: anAmount [
	self requireCatalogDraft.
	CGAttributeValue validateMagnitude: anAmount.
	anAmount > 0
		ifFalse: [ self error: 'Proficiency requires a positive amount of confirmed use' ].
	proficiencyTarget := anAmount
]

{ #category : 'descriptions' }
CGItemType >> proficiencyTargetDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #proficiencyTarget;
		label: 'Proficiency target';
		yourself
]

{ #category : 'catalog authoring' }
CGItemType >> registerInCatalog: aCatalog [
	^ aCatalog registerItemType: self
]

{ #category : 'accessing' }
CGItemType >> sockets [
	^ sockets ifNil: [ #() ] ifNotNil: [ sockets copy ]
]

{ #category : 'accessing' }
CGItemType >> sockets: someSockets [
	self requireCatalogDraft.
	sockets := CGItemSocket validatedCopyOf: someSockets
]

{ #category : 'descriptions' }
CGItemType >> socketsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #sockets;
		label: 'Sockets';
		classes: {CGItemSocket};
		priority: 80;
		yourself
]

{ #category : 'accessing' }
CGItemType >> talentSlots [
	^ talentSlots ifNil: [ #() ] ifNotNil: [ talentSlots copy ]
]

{ #category : 'accessing' }
CGItemType >> talentSlots: someSlots [
	self requireCatalogDraft.
	talentSlots := CGTalentSlot validatedCopyOf: someSlots
]

{ #category : 'descriptions' }
CGItemType >> talentSlotsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #talentSlots;
		label: 'Talent slots';
		classes: {CGTalentSlot};
		priority: 50;
		yourself
]
