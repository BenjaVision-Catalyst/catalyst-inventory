Class {
	#name : 'CGSetUpgrade',
	#superclass : 'CFObject',
	#instVars : [
		'itemType',
		'talent',
		'requiredPieces'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGSetUpgrade class >> type: aType talent: aTalent atPieces: aCount [
	(aType notNil
		and: [ aTalent notNil and: [ aCount isInteger and: [ aCount > 0 ] ] ])
		ifFalse: [ self error: 'Expected an item type, talent, and positive piece count' ].
	^ self new
		initializeType: aType
		talent: aTalent
		atPieces: aCount
]

{ #category : 'testing' }
CGSetUpgrade >> appliesTo: anActivation [
	^ anActivation pieceCount >= requiredPieces
		and: [ anActivation equippedPieces anySatisfy: [ :item | item type == itemType ] ]
]

{ #category : 'catalog support' }
CGSetUpgrade >> catalogDependencies [
	^ {itemType.
		talent}
]

{ #category : 'initialization' }
CGSetUpgrade >> initializeType: aType talent: aTalent atPieces: aCount [
	itemType := aType.
	talent := aTalent.
	requiredPieces := aCount
]

{ #category : 'accessing' }
CGSetUpgrade >> itemType [
	^ itemType
]

{ #category : 'accessing' }
CGSetUpgrade >> requiredPieces [
	^ requiredPieces
]

{ #category : 'accessing' }
CGSetUpgrade >> talent [
	^ talent
]
