"
The equipped pieces and active thresholds for one catalog set.
"
Class {
	#name : 'CGSetActivation',
	#superclass : 'CFObject',
	#instVars : [
		'itemSet',
		'equippedPieces',
		'substitutingPieces'
	],
	#category : 'BVC-Gear-Runtime',
	#package : 'BVC-Gear-Runtime'
}

{ #category : 'instance creation' }
CGSetActivation class >> itemSet: aSet equippedPieces: somePieces [
	^ self new initializeItemSet: aSet equippedPieces: somePieces
]

{ #category : 'instance creation' }
CGSetActivation class >> itemSet: aSet equippedPieces: pieces substitutingPieces: substitutes [
	^ (self itemSet: aSet equippedPieces: pieces)
		initializeSubstitutingPieces: substitutes
]

{ #category : 'bonuses' }
CGSetActivation >> activeBonuses [
	^ itemSet bonusesForCount: self pieceCount
]

{ #category : 'descriptions' }
CGSetActivation >> activeBonusesDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #activeBonuses;
		label: 'Active bonuses';
		classes: {CGSetBonus};
		priority: 40;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGSetActivation >> activeTalents [
	^ (self activeBonuses flatCollect: #talents)
		, (self activeUpgrades collect: #talent)
]

{ #category : 'accessing' }
CGSetActivation >> activeUpgrades [
	^ itemSet slotUpgrades select: [ :upgrade | upgrade appliesTo: self ]
]

{ #category : 'accessing' }
CGSetActivation >> equippedPieces [
	^ equippedPieces copy
]

{ #category : 'descriptions' }
CGSetActivation >> equippedPiecesDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #equippedPieces;
		label: 'Equipped pieces';
		classes: {CGItemInstance};
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CGSetActivation >> initializeItemSet: aSet equippedPieces: somePieces [
	itemSet := aSet.
	equippedPieces := somePieces asArray copy.
	^ self
]

{ #category : 'initialization' }
CGSetActivation >> initializeSubstitutingPieces: pieces [
	substitutingPieces := pieces asArray copy.
	^ self
]

{ #category : 'accessing' }
CGSetActivation >> itemSet [
	^ itemSet
]

{ #category : 'descriptions' }
CGSetActivation >> itemSetDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #itemSet;
		label: 'Item set';
		classes: {CGBrandSet.
				CGClassifiedSet};
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGSetActivation >> pieceCount [
	^ equippedPieces size + self substitutingPieces size
]

{ #category : 'descriptions' }
CGSetActivation >> pieceCountDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #pieceCount;
		label: 'Piece count';
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGSetActivation >> substitutingPieces [
	^ substitutingPieces ifNil: [ #() ] ifNotNil: [ substitutingPieces copy ]
]
