"
An authored Catalyst Gear item definition with a direct reference to its item type.

The generateAtMaximumLevel slot is retained for reading older inventory snapshots. Exotic generation levels now come from the tier.
"
Class {
	#name : 'CGItem',
	#superclass : 'CGLabelledCatalogDefinition',
	#instVars : [
		'type',
		'attributeLayout',
		'talentSlots',
		'sockets',
		'setMembership',
		'gameplayRules',
		'requiredSpecialization',
		'maximumExpertiseLevel',
		'expertiseDefinition',
		'allowedTiers',
		'generateAtMaximumLevel'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'accessing' }
CGItem class >> itemTypeClass [
	^ CGItemType
]

{ #category : 'testing' }
CGItem >> acceptsTalentRequest: aRequest [
	| slot |
	slot := aRequest slot.
	^ (self talentSlots anySatisfy: [ :each | each == slot ])
		and: [ slot acceptsTalent: aRequest talent ]
]

{ #category : 'tiers' }
CGItem >> allowedTiers [
	allowedTiers ifNotNil: [ ^ allowedTiers copy ].
	^ self setMembership
		ifNil: [ CGItemTier progressionTiers ]
		ifNotNil: [ :set | set itemTiers ]
]

{ #category : 'tiers' }
CGItem >> allowedTiers: someTiers [
	self requireCatalogDraft.
	someTiers
		ifNil: [ allowedTiers := nil.
			^ self ].
	self validateTiers: someTiers forSet: self setMembership.
	allowedTiers := someTiers asArray copy
]

{ #category : 'descriptions' }
CGItem >> allowedTiersDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #allowedTiers;
		label: 'Allowed tiers';
		classes: {CGItemTier};
		yourself
]

{ #category : 'tiers' }
CGItem >> allowsTier: aTier [
	^ self allowedTiers anySatisfy: [ :tier | tier == aTier ]
]

{ #category : 'accessing' }
CGItem >> attributeLayout [
	^ attributeLayout
		ifNil: [ self type ifNotNil: [ :presentValue | presentValue attributeLayout ] ]
]

{ #category : 'accessing' }
CGItem >> attributeLayout: aLayout [
	self requireCatalogDraft.
	(aLayout isNil or: [ aLayout isKindOf: CGAttributeLayout ])
		ifFalse: [ self error: 'Expected an attribute layout' ].
	attributeLayout := aLayout
]

{ #category : 'descriptions' }
CGItem >> attributeLayoutDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #attributeLayout;
		label: 'Attribute layout';
		classes: {CGAttributeLayout};
		priority: 40;
		yourself
]

{ #category : 'accessing' }
CGItem >> brandSet [
	^ (setMembership isKindOf: CGBrandSet) ifTrue: [ setMembership ]
]

{ #category : 'testing' }
CGItem >> canRollAttributesFor: someRequests [
	^ self attributeLayout
		ifNil: [ false ]
		ifNotNil: [ :layout | layout canSatisfyRequests: someRequests ]
]

{ #category : 'testing' }
CGItem >> canSatisfyGenerationRequests: someRequests [
	| requests |
	requests := self partitionGenerationRequests: someRequests.
	^ (self canRollAttributesFor: requests first)
		and: [ self canSelectTalentsFor: requests second ]
]

{ #category : 'testing' }
CGItem >> canSatisfyGenerationRequests: someRequests atNormalizedLevel: aLevel [
	| requests |
	requests := self partitionGenerationRequests: someRequests.
	^ (self attributeLayout
		canSatisfyRequests: requests first
		atNormalizedLevel: (self generationLevelFor: aLevel))
		and: [ self canSelectTalentsFor: requests second ]
]

{ #category : 'testing' }
CGItem >> canSelectTalentsFor: someRequests [
	^ (self talentSlots allSatisfy: #hasAvailableTalent)
		and: [ someRequests allSatisfy: [ :request | self acceptsTalentRequest: request ] ]
]

{ #category : 'testing' }
CGItem >> canShareTalents [
	^ false
]

{ #category : 'publishing' }
CGItem >> catalogDependencies [
	| expertiseSource |
	expertiseSource := expertiseDefinition
			ifNotNil: [ :original | original isCatalogSealed ifFalse: [ original ] ].
	^ {type.
		attributeLayout.
		setMembership.
		requiredSpecialization.
		expertiseSource} , self talentSlots , self sockets , self gameplayRules
		, self allowedTiers
]

{ #category : 'accessing' }
CGItem >> classifiedSet [
	^ (setMembership isKindOf: CGClassifiedSet) ifTrue: [ setMembership ]
]

{ #category : 'accessing' }
CGItem >> expertiseDefinition [
	^ expertiseDefinition ifNil: [ self ]
]

{ #category : 'descriptions' }
CGItem >> expertiseDefinitionDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #expertiseDefinition;
		label: 'Expertise definition';
		classes: {CGItem};
		beReadOnly;
		yourself
]

{ #category : 'progression' }
CGItem >> expertiseFractionAtLevel: aLevel [
	^ aLevel
		* (self type
				ifNil: [ 0 ]
				ifNotNil: [ :presentValue | presentValue expertiseFractionPerLevel ])
]

{ #category : 'accessing' }
CGItem >> gameplayRules [
	^ gameplayRules ifNil: [ #() ] ifNotNil: [ gameplayRules copy ]
]

{ #category : 'accessing' }
CGItem >> gameplayRules: someRules [
	self requireCatalogDraft.
	gameplayRules := CGGameplayRule validatedCopyOf: someRules
]

{ #category : 'descriptions' }
CGItem >> gameplayRulesDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #gameplayRules;
		label: 'Gameplay rules';
		classes: {CGGameplayRule};
		priority: 100;
		yourself
]

{ #category : 'generation' }
CGItem >> generationLevelFor: aRequestedLevel [
	(self allowsTier: CGItemTier exotic) ifTrue: [ ^ 1.0 ].
	^ aRequestedLevel
]

{ #category : 'generation' }
CGItem >> indexTalentRequests: someRequests [
	| selections |
	(self talentSlots allSatisfy: #hasAvailableTalent)
		ifFalse: [ self error: 'Each talent slot needs a fixed talent or a non-empty pool' ].
	selections := IdentityDictionary new.
	someRequests
		do: [ :request | self recordTalentRequest: request in: selections ].
	^ selections
]

{ #category : 'testing' }
CGItem >> isAvailableWithSpecialization: aSpecialization [
	^ aSpecialization
		ifNil: [ self requiredSpecialization isNil ]
		ifNotNil: [ aSpecialization permitsDefinition: self ]
]

{ #category : 'testing' }
CGItem >> isGadget [
	^ false
]

{ #category : 'testing' }
CGItem >> isGear [
	^ false
]

{ #category : 'testing' }
CGItem >> isGrenade [
	^ false
]

{ #category : 'testing' }
CGItem >> isWeapon [
	^ false
]

{ #category : 'accessing' }
CGItem >> maximumExpertiseLevel [
	maximumExpertiseLevel ifNotNil: [ ^ maximumExpertiseLevel ].
	expertiseDefinition ifNotNil: [ ^ expertiseDefinition maximumExpertiseLevel ].
	^ self type
		ifNil: [ 0 ]
		ifNotNil: [ :presentValue | presentValue maximumExpertiseLevel ]
]

{ #category : 'accessing' }
CGItem >> maximumExpertiseLevel: aLevel [
	self requireCatalogDraft.
	(aLevel isInteger and: [ aLevel >= 0 ])
		ifFalse: [ self error: 'The maximum expertise level must be a nonnegative integer' ].
	maximumExpertiseLevel := aLevel
]

{ #category : 'descriptions' }
CGItem >> maximumExpertiseLevelDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #maximumExpertiseLevel;
		label: 'Maximum expertise level';
		yourself
]

{ #category : 'testing' }
CGItem >> mustUnequipWithSpecialization: aSpecialization [
	^ false
]

{ #category : 'instance creation' }
CGItem >> newInstance [
	^ CGItemInstance for: self
]

{ #category : 'instance creation' }
CGItem >> newInstanceAtLevel: aLevel tier: aTier [
	^ self
		newInstanceAtLevel: aLevel
		tier: aTier
		using: Random new
		requests: #()
]

{ #category : 'instance creation' }
CGItem >> newInstanceAtLevel: aLevel tier: aTier using: aRandom requests: someRequests [
	^ CGItemInstance
		for: self
		atLevel: aLevel
		tier: aTier
		using: aRandom
		requests: someRequests
]

{ #category : 'instance creation' }
CGItem >> newInstanceUsing: aRandom requests: someRequests [
	^ CGItemInstance
		for: self
		using: aRandom
		requests: someRequests
]

{ #category : 'generation' }
CGItem >> partitionGenerationRequests: someRequests [
	| attributeRequests talentRequests |
	attributeRequests := someRequests
			select: [ :each | each isKindOf: CGAttributeRollRequest ].
	talentRequests := someRequests
			select: [ :each | each isKindOf: CGTalentSelectionRequest ].
	attributeRequests size + talentRequests size = someRequests size
		ifFalse: [ self error: 'Unknown item generation request' ].
	^ {attributeRequests.
		talentRequests}
]

{ #category : 'generation' }
CGItem >> recordTalentRequest: aRequest in: selections [
	| slot |
	(self acceptsTalentRequest: aRequest)
		ifFalse: [ self error: 'The requested talent is unavailable in this item slot' ].
	slot := aRequest slot.
	(selections includesKey: slot)
		ifTrue: [ self error: 'There can be only one request per talent slot' ].
	selections at: slot put: aRequest talent
]

{ #category : 'catalog authoring' }
CGItem >> registerInCatalog: aCatalog [
	(aCatalog itemTypes identityIncludes: self type)
		ifFalse: [ self error: 'Select a registered item type for ' , self label ].
	self setMembership
		ifNotNil: [ :itemSet | 
			(aCatalog itemSets identityIncludes: itemSet)
				ifFalse: [ self error: 'Select a registered item set for ' , self label ] ].
	^ aCatalog registerItem: self
]

{ #category : 'accessing' }
CGItem >> requiredSpecialization [
	^ requiredSpecialization
]

{ #category : 'accessing' }
CGItem >> requiredSpecialization: aSpecialization [
	self requireCatalogDraft.
	aSpecialization
		ifNotNil: [ CGSpecialization validateReference: aSpecialization ].
	requiredSpecialization := aSpecialization
]

{ #category : 'descriptions' }
CGItem >> requiredSpecializationDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #requiredSpecialization;
		label: 'Required specialization';
		classes: {CGSpecialization};
		yourself
]

{ #category : 'generation' }
CGItem >> selectTalentsUsing: aRandom indexedRequests: selections [
	^ self talentSlots
		collect: [ :slot | slot selectUsing: aRandom requested: (selections at: slot ifAbsent: [ nil ]) ]
]

{ #category : 'accessing' }
CGItem >> setMembership [
	^ setMembership
]

{ #category : 'accessing' }
CGItem >> setMembership: aSet [
	self requireCatalogDraft.
	(aSet isNil or: [ CGItemSet isMembership: aSet ])
		ifFalse: [ self error: 'Expected a brand set or a classified set' ].
	allowedTiers ifNotNil: [ self validateTiers: allowedTiers forSet: aSet ].
	setMembership := aSet
]

{ #category : 'descriptions' }
CGItem >> setMembershipDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #setMembership;
		label: 'Set membership';
		classes: {CGBrandSet.
				CGClassifiedSet};
		priority: 90;
		yourself
]

{ #category : 'progression' }
CGItem >> shareExpertiseWith: anItem [
	| definition |
	self requireCatalogDraft.
	definition := anItem expertiseDefinition.
	expertiseDefinition := definition == self
			ifTrue: [ nil ]
			ifFalse: [ definition ]
]

{ #category : 'accessing' }
CGItem >> sockets [
	^ sockets
		ifNil: [ (self type ifNotNil: [ :presentValue | presentValue sockets ]) ifNil: [ #() ] ]
		ifNotNil: [ sockets copy ]
]

{ #category : 'accessing' }
CGItem >> sockets: someSockets [
	self requireCatalogDraft.
	sockets := someSockets ifNotNil: [ CGItemSocket validatedCopyOf: someSockets ]
]

{ #category : 'descriptions' }
CGItem >> socketsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #sockets;
		label: 'Sockets';
		classes: {CGItemSocket};
		priority: 80;
		yourself
]

{ #category : 'accessing' }
CGItem >> talentSlots [
	^ talentSlots
		ifNil: [ (self type ifNotNil: [ :presentValue | presentValue talentSlots ])
				ifNil: [ #() ] ]
		ifNotNil: [ talentSlots copy ]
]

{ #category : 'accessing' }
CGItem >> talentSlots: someSlots [
	self requireCatalogDraft.
	talentSlots := someSlots ifNotNil: [ CGTalentSlot validatedCopyOf: someSlots ]
]

{ #category : 'descriptions' }
CGItem >> talentSlotsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #talentSlots;
		label: 'Talent slots';
		classes: {CGTalentSlot};
		priority: 50;
		yourself
]

{ #category : 'tiers' }
CGItem >> tierAtNormalizedLevel: aLevel [
	(self allowsTier: CGItemTier exotic)
		ifTrue: [ CGWearableProgression validateLevel: aLevel.
			^ CGItemTier exotic ].
	self isGear
		ifTrue: [ ^ self type wearableProgression
				ifNotNil: [ :progression | progression tierFor: self at: aLevel ] ].
	self isWeapon
		ifTrue: [ ^ CGItemTier
				forEquipment: self
				at: aLevel
				cutoffs: CGItemTier progressionCutoffs ].
	^ nil
]

{ #category : 'accessing' }
CGItem >> type [
	^ type
]

{ #category : 'accessing' }
CGItem >> type: anItemType [
	self requireCatalogDraft.
	(anItemType isNil or: [ anItemType isKindOf: self class itemTypeClass ])
		ifFalse: [ self error: 'Expected an item type of kind ' , self class itemTypeClass name ].
	type := anItemType
]

{ #category : 'descriptions' }
CGItem >> typeDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #type;
		label: 'Item type';
		classes: {self class itemTypeClass};
		priority: 30;
		beRequired;
		yourself
]

{ #category : 'private - tiers' }
CGItem >> validateTiers: someTiers forSet: aSet [
	| available |
	available := aSet
			ifNil: [ CGItemTier all reject: [ :tier | tier == CGItemTier gearSet ] ]
			ifNotNil: [ aSet itemTiers ].
	(someTiers
		allSatisfy: [ :tier | available anySatisfy: [ :each | each == tier ] ])
		ifFalse: [ self error: 'An item tier is incompatible with the item''s set membership' ]
]
