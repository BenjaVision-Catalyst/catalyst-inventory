"
Holds the authoritative item definitions, item types, and reusable pools for a Gear catalog.
"
Class {
	#name : 'CGCatalog',
	#superclass : 'CGCatalogDefinition',
	#instVars : [
		'itemTypes',
		'items',
		'pools',
		'attributes',
		'talents',
		'itemSets',
		'specializations',
		'socketInterfaces',
		'calculationGroups',
		'statRules'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'accessing' }
CGCatalog >> attributes [
	^ attributes ifNil: [ #() ] ifNotNil: [ attributes copy ]
]

{ #category : 'descriptions' }
CGCatalog >> attributesDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #attributes;
		label: 'Attributes';
		classes: {CGAttribute};
		priority: 40;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGCatalog >> brandSets [
	^ self itemSets select: [ :itemSet | itemSet isKindOf: CGBrandSet ]
]

{ #category : 'descriptions' }
CGCatalog >> brandSetsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #brandSets;
		label: 'Brand sets';
		classes: {CGBrandSet};
		priority: 80;
		beReadOnly;
		yourself
]

{ #category : 'catalog access' }
CGCatalog >> calculationGroups [
	^ calculationGroups ifNil: [ #() ] ifNotNil: [ calculationGroups copy ]
]

{ #category : 'magritte descriptions' }
CGCatalog >> calculationGroupsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #calculationGroups;
		label: 'Calculation groups';
		classes: {CGCalculationGroup};
		priority: 50;
		beReadOnly;
		yourself
]

{ #category : 'publishing' }
CGCatalog >> catalogDependencies [
	^ self items , self itemTypes , self pools , self attributes , self talents
		, self itemSets , self specializations , self itemTiers
		, self socketInterfaces , self calculationGroups , self statRules
]

{ #category : 'accessing' }
CGCatalog >> classifiedSets [
	^ self itemSets select: [ :itemSet | itemSet isKindOf: CGClassifiedSet ]
]

{ #category : 'descriptions' }
CGCatalog >> classifiedSetsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #classifiedSets;
		label: 'Classified sets';
		classes: {CGClassifiedSet};
		priority: 90;
		beReadOnly;
		yourself
]

{ #category : 'private - publishing' }
CGCatalog >> collectCatalogDependenciesOf: aDefinition into: visited [
	aDefinition ifNil: [ ^ self ].
	(visited includes: aDefinition) ifTrue: [ ^ self ].
	visited add: aDefinition.
	(aDefinition respondsTo: #catalogDependencies)
		ifTrue: [ aDefinition catalogDependencies
				do: [ :dependency | self collectCatalogDependenciesOf: dependency into: visited ] ]
]

{ #category : 'catalog authoring' }
CGCatalog >> define: aDefinitionClass named: aLabel [
	^ self
		define: aDefinitionClass
		named: aLabel
		configure: [ :definition |  ]
]

{ #category : 'catalog authoring' }
CGCatalog >> define: aDefinitionClass named: aLabel configure: aBlock [
	| definition |
	self requireCatalogDraft.
	(self isValidDefinitionLabel: aLabel)
		ifFalse: [ self error: 'A catalog definition needs a nonempty name' ].
	definition := aDefinitionClass new
			label: aLabel;
			yourself.
	aBlock value: definition.
	^ definition registerInCatalog: self
]

{ #category : 'catalog authoring' }
CGCatalog >> defineStatRuleFor: anAttribute groups: someGroups caps: someCaps [
	| rule |
	self requireCatalogDraft.
	rule := CGStatRule
			attribute: anAttribute
			groups: someGroups
			caps: someCaps.
	(statRules ifNil: [ statRules := OrderedCollection new ]) add: rule.
	^ rule
]

{ #category : 'testing' }
CGCatalog >> includesItem: anItem [
	^ items anySatisfy: [ :each | each == anItem ]
]

{ #category : 'testing' }
CGCatalog >> includesPool: aPool [
	^ pools anySatisfy: [ :each | each == aPool ]
]

{ #category : 'initialization' }
CGCatalog >> initialize [
	self requireCatalogDraft.
	super initialize.
	itemTypes := OrderedCollection new.
	items := OrderedCollection new.
	pools := OrderedCollection new
]

{ #category : 'catalog validation' }
CGCatalog >> isValidDefinitionLabel: aLabel [
	^ aLabel isString and: [ aLabel trimBoth isNotEmpty ]
]

{ #category : 'accessing' }
CGCatalog >> itemSets [
	^ itemSets ifNil: [ #() ] ifNotNil: [ itemSets copy ]
]

{ #category : 'accessing' }
CGCatalog >> itemTiers [
	^ CGItemTier all
]

{ #category : 'descriptions' }
CGCatalog >> itemTiersDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #itemTiers;
		label: 'Item tiers';
		classes: {CGItemTier};
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGCatalog >> itemTypes [
	^ itemTypes copy
]

{ #category : 'descriptions' }
CGCatalog >> itemTypesDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #itemTypes;
		label: 'Item types';
		classes: {CGItemType};
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGCatalog >> items [
	^ items copy
]

{ #category : 'descriptions' }
CGCatalog >> itemsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #items;
		label: 'Items';
		classes: {CGItem};
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'catalog access' }
CGCatalog >> itemsOfType: anItemType [
	^ self items select: [ :definition | definition type == anItemType ]
]

{ #category : 'accessing' }
CGCatalog >> lootPools [
	^ self pools select: #isLootPool
]

{ #category : 'accessing' }
CGCatalog >> lootPoolsFor: anItem [
	^ self lootPools select: [ :pool | pool includes: anItem ]
]

{ #category : 'accessing' }
CGCatalog >> modificationTypes [
	^ self itemTypes select: [ :type | type isKindOf: CGModificationType ]
]

{ #category : 'descriptions' }
CGCatalog >> modificationTypesDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #modificationTypes;
		label: 'Modification types';
		classes: {CGModificationType};
		priority: 70;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGCatalog >> modifications [
	^ self items select: [ :item | item isKindOf: CGMod ]
]

{ #category : 'descriptions' }
CGCatalog >> modificationsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #modifications;
		label: 'Modifications';
		classes: {CGMod};
		priority: 60;
		beReadOnly;
		yourself
]

{ #category : 'catalog access' }
CGCatalog >> named: aLabel among: someDefinitions [
	| matches |
	matches := someDefinitions select: [ :definition | definition label = aLabel ].
	matches isEmpty
		ifTrue: [ self error: 'No catalog definition named ' , aLabel asString ].
	matches size > 1
		ifTrue: [ self error: 'More than one catalog definition named ' , aLabel asString ].
	^ matches first
]

{ #category : 'accessing' }
CGCatalog >> pools [
	^ pools copy
]

{ #category : 'descriptions' }
CGCatalog >> poolsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #pools;
		label: 'Pools';
		classes: {CGPool};
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'copying' }
CGCatalog >> postCopy [
	super postCopy.
	items := items copy.
	itemTypes := itemTypes copy.
	pools := pools copy.
	attributes := attributes ifNotNil: [ :presentValue | presentValue copy ].
	talents := talents ifNotNil: [ :presentValue | presentValue copy ].
	itemSets := itemSets ifNotNil: [ :presentValue | presentValue copy ].
	specializations := specializations
			ifNotNil: [ :presentValue | presentValue copy ].
	socketInterfaces := socketInterfaces
			ifNotNil: [ :presentValue | presentValue copy ].
	calculationGroups := calculationGroups
			ifNotNil: [ :presentValue | presentValue copy ].
	statRules := statRules ifNotNil: [ :presentValue | presentValue copy ]
]

{ #category : 'registration' }
CGCatalog >> registerAttribute: anAttribute [
	| definitions |
	self requireCatalogDraft.
	(anAttribute isKindOf: CGAttribute)
		ifFalse: [ self error: 'Expected a Gear attribute' ].
	definitions := attributes ifNil: [ attributes := OrderedCollection new ].
	(definitions anySatisfy: [ :each | each == anAttribute ])
		ifFalse: [ definitions add: anAttribute ].
	^ anAttribute
]

{ #category : 'catalog registration' }
CGCatalog >> registerCalculationGroup: aGroup [
	| definitions |
	self requireCatalogDraft.
	definitions := calculationGroups
			ifNil: [ calculationGroups := OrderedCollection new ].
	(definitions identityIncludes: aGroup) ifFalse: [ definitions add: aGroup ].
	^ aGroup
]

{ #category : 'registration' }
CGCatalog >> registerItem: anItem [
	self requireCatalogDraft.
	(anItem isKindOf: CGItem) ifFalse: [ self error: 'Expected a Gear item' ].
	self
		registerItemType: (anItem type
				ifNil: [ self error: 'Assign an item type before registering an item' ]).
	anItem setMembership ifNotNil: [ :itemSet | self registerItemSet: itemSet ].
	(items anySatisfy: [ :each | each == anItem ]) ifFalse: [ items add: anItem ].
	^ anItem
]

{ #category : 'registration' }
CGCatalog >> registerItemSet: anItemSet [
	| definitions |
	self requireCatalogDraft.
	(CGItemSet isMembership: anItemSet)
		ifFalse: [ self error: 'Expected a brand set or a classified set' ].
	definitions := itemSets ifNil: [ itemSets := OrderedCollection new ].
	(definitions anySatisfy: [ :each | each == anItemSet ])
		ifFalse: [ definitions add: anItemSet ].
	^ anItemSet
]

{ #category : 'registration' }
CGCatalog >> registerItemType: anItemType [
	self requireCatalogDraft.
	(anItemType isKindOf: CGItemType)
		ifFalse: [ self error: 'Expected a Gear item type' ].
	(itemTypes anySatisfy: [ :each | each == anItemType ])
		ifFalse: [ itemTypes add: anItemType ].
	^ anItemType
]

{ #category : 'registration' }
CGCatalog >> registerPool: aPool [
	self requireCatalogDraft.
	(aPool isKindOf: CGPool) ifFalse: [ self error: 'Expected a Gear pool' ].
	(pools anySatisfy: [ :each | each == aPool ]) ifFalse: [ pools add: aPool ].
	^ aPool
]

{ #category : 'catalog registration' }
CGCatalog >> registerSocketInterface: anInterface [
	| definitions |
	self requireCatalogDraft.
	definitions := socketInterfaces
			ifNil: [ socketInterfaces := OrderedCollection new ].
	(definitions identityIncludes: anInterface)
		ifFalse: [ definitions add: anInterface ].
	^ anInterface
]

{ #category : 'registration' }
CGCatalog >> registerSpecialization: aSpecialization [
	| definitions |
	self requireCatalogDraft.
	CGSpecialization validateReference: aSpecialization.
	definitions := specializations
			ifNil: [ specializations := OrderedCollection new ].
	(definitions anySatisfy: [ :each | each == aSpecialization ])
		ifFalse: [ definitions add: aSpecialization ].
	^ aSpecialization
]

{ #category : 'registration' }
CGCatalog >> registerTalent: aTalent [
	| definitions |
	self requireCatalogDraft.
	(aTalent isKindOf: CGTalent) ifFalse: [ self error: 'Expected a Gear talent' ].
	definitions := talents ifNil: [ talents := OrderedCollection new ].
	(definitions anySatisfy: [ :each | each == aTalent ])
		ifFalse: [ definitions add: aTalent ].
	^ aTalent
]

{ #category : 'publishing' }
CGCatalog >> sealForRelease [
	| visited |
	self isCatalogSealed ifTrue: [ ^ self ].
	visited := IdentitySet new.
	self collectCatalogDependenciesOf: self into: visited.
	visited
		do: [ :definition | 
			(definition respondsTo: #sealCatalogDefinition)
				ifTrue: [ definition sealCatalogDefinition ] ].
	^ self
]

{ #category : 'catalog access' }
CGCatalog >> socketInterfaces [
	^ socketInterfaces ifNil: [ #() ] ifNotNil: [ socketInterfaces copy ]
]

{ #category : 'magritte descriptions' }
CGCatalog >> socketInterfacesDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #socketInterfaces;
		label: 'Socket interfaces';
		classes: {CGSocketInterface};
		priority: 49;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGCatalog >> specializations [
	^ specializations ifNil: [ #() ] ifNotNil: [ specializations copy ]
]

{ #category : 'descriptions' }
CGCatalog >> specializationsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #specializations;
		label: 'Specializations';
		classes: {CGSpecialization};
		beReadOnly;
		yourself
]

{ #category : 'catalog access' }
CGCatalog >> statRuleFor: anAttribute [
	^ self statRules
		detect: [ :rule | anAttribute hasSameStatIdentityAs: rule attribute ]
		ifNone: [ self error: 'No stat rule for attribute ' , anAttribute label asString ]
]

{ #category : 'catalog access' }
CGCatalog >> statRules [
	^ statRules ifNil: [ #() ] ifNotNil: [ statRules copy ]
]

{ #category : 'magritte descriptions' }
CGCatalog >> statRulesDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #statRules;
		label: 'Stat rules';
		classes: {CGStatRule};
		priority: 51;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGCatalog >> talents [
	^ talents ifNil: [ #() ] ifNotNil: [ talents copy ]
]

{ #category : 'descriptions' }
CGCatalog >> talentsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #talents;
		label: 'Talents';
		classes: {CGTalent};
		priority: 50;
		beReadOnly;
		yourself
]

{ #category : 'catalog validation' }
CGCatalog >> validate [
	| errors |
	errors := self validationErrors.
	errors
		ifNotEmpty: [ self error: 'Invalid Gear catalog:' , String cr , (String cr join: errors) ].
	^ self
]

{ #category : 'catalog validation' }
CGCatalog >> validateNameOf: aDefinition as: aKind seen: someNames reportingTo: someErrors [
	| name |
	name := aDefinition label.
	(self isValidDefinitionLabel: name)
		ifFalse: [ someErrors add: 'Missing name for ' , aKind.
			^ self ].
	name := name trimBoth.
	(someNames includes: name)
		ifTrue: [ someErrors add: 'Duplicate ' , aKind , ' name: ' , name ].
	someNames add: name
]

{ #category : 'catalog validation' }
CGCatalog >> validateNamesIn: someDefinitions as: aKind reportingTo: someErrors [
	| seen |
	seen := Set new.
	someDefinitions
		do: [ :definition | 
			self
				validateNameOf: definition
				as: aKind
				seen: seen
				reportingTo: someErrors ]
]

{ #category : 'private' }
CGCatalog >> validateStatKeysIn: definitions reportingTo: errors [
	| seen |
	seen := Set new.
	definitions
		do: [ :definition | 
			definition catalogKey
				ifNotNil: [ :key | 
					(seen includes: key)
						ifTrue: [ errors add: 'Duplicate stat catalog key ' , key asString ]
						ifFalse: [ seen add: key ] ] ]
]

{ #category : 'catalog validation' }
CGCatalog >> validationErrors [
	| errors registered reachable itemNamesByType ruleAttributes |
	errors := OrderedCollection new.
	itemNamesByType := IdentityDictionary new.
	ruleAttributes := IdentitySet new.
	self items
		do: [ :item | 
			self
				validateNameOf: item
				as: 'item'
				seen: (itemNamesByType at: item type ifAbsentPut: [ Set new ])
				reportingTo: errors ].
	self
		validateNamesIn: self itemTypes
		as: 'item type'
		reportingTo: errors.
	self
		validateNamesIn: self attributes
		as: 'attribute'
		reportingTo: errors.
	self
		validateNamesIn: self pools
		as: 'pool'
		reportingTo: errors.
	self
		validateNamesIn: self talents
		as: 'talent'
		reportingTo: errors.
	self
		validateNamesIn: self itemSets
		as: 'item set'
		reportingTo: errors.
	self
		validateNamesIn: self specializations
		as: 'specialization'
		reportingTo: errors.
	self
		validateNamesIn: self socketInterfaces
		as: 'socket interface'
		reportingTo: errors.
	self
		validateNamesIn: self calculationGroups
		as: 'calculation group'
		reportingTo: errors.
	self validateStatKeysIn: self attributes reportingTo: errors.
	self validateStatKeysIn: self calculationGroups reportingTo: errors.
	self statRules
		do: [ :rule | 
			(ruleAttributes includes: rule attribute)
				ifTrue: [ errors
						add: 'Duplicate stat rule for attribute ' , rule attribute label asString ].
			ruleAttributes add: rule attribute ].
	registered := IdentitySet withAll: self catalogDependencies.
	reachable := IdentitySet new.
	self collectCatalogDependenciesOf: self into: reachable.
	reachable
		do: [ :definition | 
			((definition respondsTo: #requiresCatalogRegistration)
				and: [ definition requiresCatalogRegistration ])
				ifTrue: [ (registered includes: definition)
						ifTrue: [ errors addAll: definition catalogValidationErrors ]
						ifFalse: [ errors
								add: 'Unregistered ' , definition class name asString , ' reference: '
										, definition label asString ] ] ].
	^ errors asSortedCollection asArray
]
