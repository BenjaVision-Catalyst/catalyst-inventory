Class {
	#name : 'CGLootEntry',
	#superclass : 'CFObject',
	#instVars : [
		'item',
		'requiresBlueprint',
		'dropChance',
		'weight'
	],
	#category : 'BVC-Gear-Model-Catalog Loot',
	#package : 'BVC-Gear-Model',
	#tag : 'Catalog Loot'
}

{ #category : 'instance creation' }
CGLootEntry class >> item: anItem requiringBlueprint: aBoolean weight: aWeight [
	^ self new
		initializeItem: anItem
		requiringBlueprint: aBoolean
		weight: aWeight
]

{ #category : 'initialization' }
CGLootEntry >> initializeItem: anItem requiringBlueprint: aBoolean weight: aWeight [
	item ifNotNil: [ self error: 'The loot entry is already configured' ].
	(anItem isKindOf: CGItem)
		ifFalse: [ self error: 'Expected a loot item definition' ].
	(#(true false) includes: aBoolean)
		ifFalse: [ self error: 'Expected blueprint eligibility' ].
	CGItemPool validateWeight: aWeight.
	item := anItem.
	requiresBlueprint := aBoolean.
	weight := aWeight.
	^ self
]

{ #category : 'accessing' }
CGLootEntry >> item [
	^ item
]

{ #category : 'accessing' }
CGLootEntry >> requiresBlueprint [
	^ requiresBlueprint
]

{ #category : 'accessing' }
CGLootEntry >> weight [
	"Archived entries stored their authored value in dropChance."

	^ weight ifNil: [ dropChance ifNil: [ 1 ] ]
]
