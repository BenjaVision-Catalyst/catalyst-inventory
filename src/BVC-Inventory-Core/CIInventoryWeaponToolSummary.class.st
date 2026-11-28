Class {
	#name : 'CIInventoryWeaponToolSummary',
	#superclass : 'CIInventoryEquipmentSummary',
	#instVars : [
		'consumableTypeIdentifier',
		'requiredPlayerLevel',
		'isProficient',
		'comparisonStats',
		'maximumAttributes',
		'talentIdentifiers',
		'weaponDefinitionRevision',
		'weaponGeneration',
		'exoticGenerationPolicy',
		'namedWeaponGenerationPolicy'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'accessing' }
CIInventoryWeaponToolSummary >> availableWeaponSlotNames [
	^ availableEquipmentSlotIdentifiers
		ifNotNil: [ :slots | ', ' join: slots sorted ]
]

{ #category : 'descriptions' }
CIInventoryWeaponToolSummary >> availableWeaponSlotNamesDescription [
	<magritteDescription>
	^ (MAMemoDescription new
		accessor: #availableWeaponSlotNames;
		label: 'Available equipment slots';
		beReadOnly;
		yourself)
		priority: 96;
		yourself
]

{ #category : 'accessing' }
CIInventoryWeaponToolSummary >> comparisonStats [
	^ comparisonStats copy
]

{ #category : 'descriptions' }
CIInventoryWeaponToolSummary >> comparisonStatsDescription [
	<magritteDescription>
	^ (MAToManyRelationDescription new
		accessor: #comparisonStats;
		label: 'Generated rolls';
		classes: {CIInventoryComparisonStat};
		beOrdered;
		reference: (MAStringDescription new
				accessor: #displayName;
				yourself) asContainer;
		beReadOnly;
		yourself)
		priority: 100;
		yourself
]

{ #category : 'accessing' }
CIInventoryWeaponToolSummary >> consumableTypeIdentifier [
	^ consumableTypeIdentifier copy
]

{ #category : 'descriptions' }
CIInventoryWeaponToolSummary >> consumableTypeIdentifierDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: #consumableTypeIdentifier;
		label: 'Consumable type';
		beReadOnly;
		yourself)
		priority: 90;
		yourself
]

{ #category : 'descriptions' }
CIInventoryWeaponToolSummary >> equippedSlotIdentifierDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: #equippedSlotIdentifier;
		label: 'Equipped slot';
		beReadOnly;
		yourself)
		priority: 93;
		yourself
]

{ #category : 'accessing' }
CIInventoryWeaponToolSummary >> equippedSlotKnown [
	^ equippedSlotKnown = true
]

{ #category : 'descriptions' }
CIInventoryWeaponToolSummary >> equippedSlotKnownDescription [
	<magritteDescription>
	^ (MABooleanDescription new
		accessor: #equippedSlotKnown;
		label: 'Equipped slot recorded';
		beReadOnly;
		yourself)
		priority: 94;
		yourself
]

{ #category : 'accessing' }
CIInventoryWeaponToolSummary >> exoticGenerationPolicy [
	^ exoticGenerationPolicy
]

{ #category : 'descriptions' }
CIInventoryWeaponToolSummary >> exoticGenerationPolicyDescription [
	<magritteDescription>
	self exoticGenerationPolicy ifNil: [ ^ nil ].
	^ MAToOneRelationDescription new
		accessor: #exoticGenerationPolicy;
		label: 'Exotic generation policy';
		classes: {CIExoticWeaponGenerationPolicy};
		priority: 106;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CIInventoryWeaponToolSummary >> initializeMetadata: metadata [
	super initializeMetadata: metadata.
	(#('tool' 'weapon') includes: self presentationKind)
		ifFalse: [ self error: 'Expected a tool or weapon' ].
	consumableTypeIdentifier := self
			optionalIdentifierAt: #consumableTypeIdentifier
			in: metadata.
	requiredPlayerLevel := metadata at: #requiredPlayerLevel ifAbsent: [ nil ].
	(requiredPlayerLevel isNil
		or: [ requiredPlayerLevel isInteger and: [ requiredPlayerLevel >= 0 ] ])
		ifFalse: [ self error: 'Invalid required player level' ].
	isProficient := metadata at: #isProficient ifAbsent: [ false ].
	(isProficient == true or: [ isProficient == false ])
		ifFalse: [ self error: 'Invalid proficiency status' ].
	comparisonStats := (metadata at: #comparisonStats ifAbsent: [ #() ]) asArray
			copy.
	(comparisonStats size <= 8
		and: [ comparisonStats
				allSatisfy: [ :each | each isKindOf: CIInventoryComparisonStat ] ])
		ifFalse: [ self error: 'Invalid comparison stats' ].
	(comparisonStats collect: #statIdentifier) asSet size = comparisonStats size
		ifFalse: [ self error: 'Duplicate comparison stat' ].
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
CIInventoryWeaponToolSummary >> isProficient [
	^ isProficient
]

{ #category : 'descriptions' }
CIInventoryWeaponToolSummary >> isProficientDescription [
	<magritteDescription>
	^ (MABooleanDescription new
		accessor: #isProficient;
		label: 'Proficient';
		beReadOnly;
		yourself)
		priority: 92;
		yourself
]

{ #category : 'descriptions' }
CIInventoryWeaponToolSummary >> lootPoolIdentifierDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: #lootPoolIdentifier;
		label: 'Loot pool ID';
		beReadOnly;
		yourself)
		priority: 95;
		yourself
]

{ #category : 'accessing' }
CIInventoryWeaponToolSummary >> maximumAttributes [
	^ maximumAttributes collect: #copy
]

{ #category : 'descriptions' }
CIInventoryWeaponToolSummary >> maximumAttributesDescription [
	<magritteDescription>
	^ (self attributeField: #maximumAttributes label: 'Maximum attributes')
		priority: 101;
		yourself
]

{ #category : 'accessing' }
CIInventoryWeaponToolSummary >> namedWeaponGenerationPolicy [
	^ namedWeaponGenerationPolicy
]

{ #category : 'descriptions' }
CIInventoryWeaponToolSummary >> namedWeaponGenerationPolicyDescription [
	<magritteDescription>
	namedWeaponGenerationPolicy ifNil: [ ^ nil ].
	^ MAToOneRelationDescription new
		accessor: #namedWeaponGenerationPolicy;
		label: 'Generation policy';
		classes: {CIWeaponGenerationPolicy};
		priority: 107;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CIInventoryWeaponToolSummary >> pinExoticGenerationPolicy: policy [
	exoticGenerationPolicy := policy
]

{ #category : 'initialization' }
CIInventoryWeaponToolSummary >> pinNamedWeaponGeneration: generation policy: policy [
	(weaponGeneration isNil
		and: [ namedWeaponGenerationPolicy isNil
				and: [ generation isKindOf: CIWeaponGeneration ] ])
		ifFalse: [ self error: 'Cannot pin the named weapon generation result' ].
	namedWeaponGenerationPolicy := policy.
	weaponGeneration := generation
]

{ #category : 'initialization' }
CIInventoryWeaponToolSummary >> pinWeaponDefinitionRevision: definition [
	(weaponDefinitionRevision isNil
		and: [ definition isDraft not
				and: [ definition definitionIdentifier = self definitionIdentifier ] ])
		ifFalse: [ self error: 'Cannot change the pinned weapon revision' ].
	weaponDefinitionRevision := definition
]

{ #category : 'initialization' }
CIInventoryWeaponToolSummary >> pinWeaponGeneration: generation [
	(weaponGeneration isNil
		and: [ weaponDefinitionRevision notNil
				and: [ generation isKindOf: CIWeaponGeneration ] ])
		ifFalse: [ self error: 'Cannot pin the weapon generation result' ].
	weaponGeneration := generation
]

{ #category : 'accessing' }
CIInventoryWeaponToolSummary >> requiredPlayerLevel [
	^ requiredPlayerLevel
]

{ #category : 'descriptions' }
CIInventoryWeaponToolSummary >> requiredPlayerLevelDescription [
	<magritteDescription>
	^ (MANumberDescription new
		accessor: #requiredPlayerLevel;
		label: 'Required player level';
		min: 0;
		beReadOnly;
		yourself)
		priority: 91;
		yourself
]

{ #category : 'accessing' }
CIInventoryWeaponToolSummary >> rolledWeaponTalent [
	weaponGeneration ifNotNil: [ ^ weaponGeneration talent ].
	exoticGenerationPolicy ifNotNil: [ ^ exoticGenerationPolicy fixedTalent ].
	^ weaponDefinitionRevision
		ifNotNil: [ :definition | definition talentAt: self talentIdentifier ]
]

{ #category : 'descriptions' }
CIInventoryWeaponToolSummary >> rolledWeaponTalentDescription [
	<magritteDescription>
	^ (MAToOneRelationDescription new
		accessor: #rolledWeaponTalent;
		label: 'Rolled weapon talent';
		classes: {CIItemTalent};
		reference: (MAStringDescription new
				accessor: #displayName;
				yourself) asContainer;
		beReadOnly;
		yourself)
		priority: 104;
		yourself
]

{ #category : 'accessing' }
CIInventoryWeaponToolSummary >> talentIdentifiers [
	^ talentIdentifiers collect: #copy
]

{ #category : 'descriptions' }
CIInventoryWeaponToolSummary >> talentIdentifiersDescription [
	<magritteDescription>
	^ (self attributeField: #talentIdentifiers label: 'Talents')
		priority: 102;
		yourself
]

{ #category : 'accessing' }
CIInventoryWeaponToolSummary >> weaponDefinitionRevision [
	^ weaponDefinitionRevision
]

{ #category : 'descriptions' }
CIInventoryWeaponToolSummary >> weaponDefinitionRevisionDescription [
	<magritteDescription>
	^ (MAToOneRelationDescription new
		accessor: #weaponDefinitionRevision;
		label: 'Pinned weapon revision';
		classes: {CIWeaponDefinitionRevision};
		reference: (MAStringDescription new
				accessor: #displayName;
				yourself) asContainer;
		beReadOnly;
		yourself)
		priority: 103;
		yourself
]

{ #category : 'accessing' }
CIInventoryWeaponToolSummary >> weaponGeneration [
	^ weaponGeneration
]

{ #category : 'descriptions' }
CIInventoryWeaponToolSummary >> weaponGenerationDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #weaponGeneration;
		label: 'Generation result';
		classes: {CIWeaponGeneration};
		priority: 105;
		beReadOnly;
		yourself
]
