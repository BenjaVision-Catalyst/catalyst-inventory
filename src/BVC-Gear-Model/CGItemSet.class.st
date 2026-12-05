"
An authored set with bonuses granted at equipped piece counts.
"
Class {
	#name : 'CGItemSet',
	#superclass : 'CGLabelledCatalogDefinition',
	#instVars : [
		'pieceBonuses',
		'baseArmorMultiplier'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'testing' }
CGItemSet class >> isMembership: anObject [
	^ (anObject isKindOf: CGBrandSet) or: [ anObject isKindOf: CGClassifiedSet ]
]

{ #category : 'accessing' }
CGItemSet >> baseArmorMultiplier [
	^ baseArmorMultiplier ifNil: [ 1 ]
]

{ #category : 'authoring' }
CGItemSet >> baseArmorMultiplier: aMultiplier [
	self requireCatalogDraft.
	CGWearableProgression validateBaseArmorMultiplier: aMultiplier.
	baseArmorMultiplier := aMultiplier
]

{ #category : 'bonuses' }
CGItemSet >> bonusesForCount: pieceCount [
	^ self pieceBonuses select: [ :bonus | bonus requiredPieces <= pieceCount ]
]

{ #category : 'publishing' }
CGItemSet >> catalogDependencies [
	^ self pieceBonuses
]

{ #category : 'testing' }
CGItemSet >> isClassifiedSet [
	^ false
]

{ #category : 'accessing' }
CGItemSet >> pieceBonuses [
	^ pieceBonuses ifNil: [ #() ] ifNotNil: [ pieceBonuses copy ]
]

{ #category : 'accessing' }
CGItemSet >> pieceBonuses: someBonuses [
	self requireCatalogDraft.
	(someBonuses
		allSatisfy: [ :bonus | (bonus isKindOf: CGSetBonus) and: [ bonus requiredPieces notNil ] ])
		ifFalse: [ self error: 'Expected configured piece-count bonuses' ].
	(IdentitySet withAll: someBonuses) size = someBonuses size
		ifFalse: [ self error: 'A set cannot list the same bonus twice' ].
	pieceBonuses := someBonuses asArray copy
]

{ #category : 'descriptions' }
CGItemSet >> pieceBonusesDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #pieceBonuses;
		label: 'Piece-count bonuses';
		classes: {CGSetBonus};
		priority: 30;
		yourself
]

{ #category : 'catalog authoring' }
CGItemSet >> registerInCatalog: aCatalog [
	^ aCatalog registerItemSet: self
]

{ #category : 'accessing' }
CGItemSet >> slotUpgrades [
	^ #()
]

{ #category : 'accessing' }
CGItemSet >> slotUpgrades: someUpgrades [
	someUpgrades
		ifNotEmpty: [ self error: 'Only classified sets have equipment upgrades' ]
]
