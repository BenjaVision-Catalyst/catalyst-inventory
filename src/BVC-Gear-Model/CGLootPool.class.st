Class {
	#name : 'CGLootPool',
	#superclass : 'CGItemPool',
	#instVars : [
		'sourceKind',
		'entriesByItem'
	],
	#category : 'BVC-Gear-Model-Catalog Loot',
	#package : 'BVC-Gear-Model',
	#tag : 'Catalog Loot'
}

{ #category : 'adding' }
CGLootPool >> add: anItem [
	^ self
		add: anItem
		requiringBlueprint: false
		chance: nil
]

{ #category : 'adding' }
CGLootPool >> add: anItem requiringBlueprint: aBoolean chance: aChance [
	| entry previous |
	self requireCatalogDraft.
	entry := CGLootEntry
			item: anItem
			requiringBlueprint: aBoolean
			chance: aChance.
	previous := self entryFor: anItem.
	previous
		ifNotNil: [ (previous requiresBlueprint == aBoolean and: [ previous dropChance = aChance ])
				ifFalse: [ self error: 'Conflicting acquisition rules for ' , anItem label asString ].
			^ anItem ].
	super add: anItem.
	entriesByItem at: anItem put: entry.
	^ anItem
]

{ #category : 'catalog' }
CGLootPool >> catalogValidationErrors [
	^ super catalogValidationErrors
		, (sourceKind
				ifNil: [ {'Specify a loot source kind for ' , self label asString} ]
				ifNotNil: [ #() ])
]

{ #category : 'drawing' }
CGLootPool >> draw: anItem atLevel: aLevel tier: aTier using: aRandom requests: someRequests blueprints: unlockedDefinitions [
	((self membersAvailableWithBlueprints: unlockedDefinitions)
		identityIncludes: anItem)
		ifFalse: [ self error: 'The requested item is ineligible for this loot source' ].
	^ anItem
		newInstanceAtLevel: aLevel
		tier: aTier
		using: aRandom
		requests: someRequests
]

{ #category : 'drawing' }
CGLootPool >> drawAtLevel: aLevel tier: aTier using: aRandom requests: someRequests blueprints: unlockedDefinitions [
	^ self
		drawFrom: (self membersAvailableWithBlueprints: unlockedDefinitions)
		atLevel: aLevel
		tier: aTier
		using: aRandom
		requests: someRequests
]

{ #category : 'accessing' }
CGLootPool >> entries [
	^ self members collect: [ :item | self entryFor: item ]
]

{ #category : 'accessing' }
CGLootPool >> entryFor: anItem [
	^ entriesByItem at: anItem ifAbsent: [ nil ]
]

{ #category : 'initialization' }
CGLootPool >> initialize [
	super initialize.
	entriesByItem := IdentityDictionary new
]

{ #category : 'testing' }
CGLootPool >> isLootPool [
	^ true
]

{ #category : 'drawing' }
CGLootPool >> membersAvailableWithBlueprints: unlockedDefinitions [
	| unlocked |
	unlocked := IdentitySet withAll: unlockedDefinitions.
	^ self members
		select: [ :item | (self entryFor: item) requiresBlueprint not or: [ unlocked includes: item ] ]
]

{ #category : 'drawing' }
CGLootPool >> membersForDraw [
	^ self membersAvailableWithBlueprints: #()
]

{ #category : 'copying' }
CGLootPool >> postCopy [
	super postCopy.
	entriesByItem := entriesByItem copy
]

{ #category : 'accessing' }
CGLootPool >> sourceKind [
	^ sourceKind
]

{ #category : 'accessing' }
CGLootPool >> sourceKind: aKind [
	self requireCatalogDraft.
	aKind isSymbol ifFalse: [ self error: 'Expected a loot source kind' ].
	sourceKind := aKind
]
