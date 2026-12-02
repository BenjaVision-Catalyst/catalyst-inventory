"
The attributes and talents granted at an equipped piece threshold.
"
Class {
	#name : 'CGSetBonus',
	#superclass : 'CGCatalogDefinition',
	#instVars : [
		'requiredPieces',
		'attributes',
		'talents',
		'statContributions'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGSetBonus class >> pieces: aCount attributes: someAttributes talents: someTalents [
	^ self new
		initializePieces: aCount
		attributes: someAttributes
		talents: someTalents
]

{ #category : 'accessing' }
CGSetBonus >> attributes [
	^ attributes copy
]

{ #category : 'descriptions' }
CGSetBonus >> attributesDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #attributes;
		label: 'Attributes';
		classes: {CGAttributeValue};
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'publishing' }
CGSetBonus >> catalogDependencies [
	^ self attributes , self talents , self statContributions
]

{ #category : 'initialization' }
CGSetBonus >> initializePieces: aCount attributes: someAttributes talents: someTalents [
	self requireCatalogDraft.
	(aCount isInteger and: [ aCount > 0 ])
		ifFalse: [ self error: 'A set bonus needs a positive piece count' ].
	(someAttributes
		allSatisfy: [ :attribute | attribute isKindOf: CGAttributeValue ])
		ifFalse: [ self error: 'Expected attribute values for the set bonus' ].
	(someTalents allSatisfy: [ :talent | talent isKindOf: CGTalent ])
		ifFalse: [ self error: 'Expected talents for the set bonus' ].
	requiredPieces := aCount.
	attributes := someAttributes asArray copy.
	talents := someTalents asArray copy.
	^ self
]

{ #category : 'accessing' }
CGSetBonus >> requiredPieces [
	^ requiredPieces
]

{ #category : 'descriptions' }
CGSetBonus >> requiredPiecesDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #requiredPieces;
		label: 'Required pieces';
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGSetBonus >> statContributions [
	^ statContributions ifNil: [ #() ] ifNotNil: [ statContributions copy ]
]

{ #category : 'accessing' }
CGSetBonus >> statContributions: someContributions [
	self requireCatalogDraft.
	(someContributions allSatisfy: [ :each | each isKindOf: CGStatContribution ])
		ifFalse: [ self error: 'Expected stat contributions for the set bonus' ].
	statContributions := someContributions asArray copy
]

{ #category : 'descriptions' }
CGSetBonus >> statContributionsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #statContributions;
		label: 'Stat contributions';
		classes: {CGStatContribution};
		priority: 40;
		yourself
]

{ #category : 'accessing' }
CGSetBonus >> talents [
	^ talents copy
]

{ #category : 'descriptions' }
CGSetBonus >> talentsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #talents;
		label: 'Talents';
		classes: {CGTalent};
		priority: 30;
		beReadOnly;
		yourself
]
