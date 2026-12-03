Class {
	#name : 'CGLootEntry',
	#superclass : 'CFObject',
	#instVars : [
		'item',
		'requiresBlueprint',
		'dropChance'
	],
	#category : 'BVC-Gear-Model-Catalog Loot',
	#package : 'BVC-Gear-Model',
	#tag : 'Catalog Loot'
}

{ #category : 'instance creation' }
CGLootEntry class >> item: anItem requiringBlueprint: aBoolean chance: aChance [
	^ self new
		initializeItem: anItem
		requiringBlueprint: aBoolean
		chance: aChance
]

{ #category : 'accessing' }
CGLootEntry >> dropChance [
	^ dropChance
]

{ #category : 'initialization' }
CGLootEntry >> initializeItem: anItem requiringBlueprint: aBoolean chance: aChance [
	item ifNotNil: [ self error: 'The loot entry is already configured' ].
	(anItem notNil and: [ #(true false) includes: aBoolean ])
		ifFalse: [ self error: 'Expected a loot definition and blueprint eligibility' ].
	aChance
		ifNotNil: [ CGAttributeValue validateMagnitude: aChance.
			(aChance between: 0 and: 1)
				ifFalse: [ self error: 'A drop chance must be between zero and one' ] ].
	item := anItem.
	requiresBlueprint := aBoolean.
	dropChance := aChance.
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
