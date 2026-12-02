"
Checks exclusive set membership and cumulative bonuses across mixed equipped builds.
"
Class {
	#name : 'CGSetBonusTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'fixtures' }
CGSetBonusTest >> bonusAt: aCount attribute: anAttribute magnitude: aValue [
	^ CGSetBonus
		pieces: aCount
		attributes: {CGAttributeValue attribute: anAttribute magnitude: aValue}
		talents: #()
]

{ #category : 'fixtures' }
CGSetBonusTest >> pieceOf: aSet [
	^ CGGear new
		type: CGGearType new;
		setMembership: aSet;
		newInstance
]

{ #category : 'tests' }
CGSetBonusTest >> testChangingEquipmentActivatesAndRemovesAFourPieceTalent [
	| talent threshold classified first second third fourth build withTalent |
	talent := CGTalent new
			label: 'Relay';
			yourself.
	threshold := CGSetBonus
			pieces: 4
			attributes: #()
			talents: {talent}.
	classified := CGClassifiedSet new
			pieceBonuses: {threshold};
			yourself.
	first := self pieceOf: classified.
	second := self pieceOf: classified.
	third := self pieceOf: classified.
	fourth := self pieceOf: classified.
	build := CGGearSet
			equippedItems: {first.
					second.
					third}.
	self assert: build activeSetBonuses isEmpty.
	build
		equippedItems: {first.
				second.
				third.
				fourth}.
	withTalent := build activationFor: classified.
	self assert: withTalent equippedPieces fourth identicalTo: fourth.
	self assert: withTalent activeBonuses first talents first identicalTo: talent.
	build
		equippedItems: {first.
				third.
				fourth}.
	self assert: build activeSetBonuses isEmpty.
	self assert: (build activationFor: classified) pieceCount equals: 3
]

{ #category : 'tests' }
CGSetBonusTest >> testDuplicateEquipmentCannotCountTheSameInstanceTwice [
	| brand first second build |
	brand := CGBrandSet new.
	first := self pieceOf: brand.
	second := first item newInstance.
	build := CGGearSet
			equippedItems: {first.
					second}.
	self assert: (build activationFor: brand) pieceCount equals: 2.
	self
		should: [ build
				equippedItems: {first.
						first} ]
		raise: Error.
	self
		assert: build equippedItems
		equals: {first.
				second}.
	build equippedItems: #().
	self assert: build setActivations isEmpty.
	self assert: (build activationFor: brand) pieceCount equals: 0
]

{ #category : 'tests' }
CGSetBonusTest >> testItemCanReferenceOnlyOneKindOfSet [
	| brand classified item copy catalog description |
	brand := CGBrandSet new
			label: 'Watchtower';
			yourself.
	classified := CGClassifiedSet new
			label: 'Relay';
			yourself.
	item := CGGear new
			type: CGGearType new;
			setMembership: brand;
			yourself.
	catalog := CGCatalog new
			registerItem: item;
			yourself.
	copy := item newInstance.
	self assert: item brandSet identicalTo: brand.
	self assert: item classifiedSet isNil.
	self assert: copy setMembership identicalTo: brand.
	self assert: catalog brandSets first identicalTo: brand.
	item setMembership: classified.
	catalog registerItem: item.
	self assert: item brandSet isNil.
	self assert: item classifiedSet identicalTo: classified.
	self assert: catalog classifiedSets first identicalTo: classified.
	self assert: catalog items size equals: 1.
	description := copy magritteDescription children
			detect: [ :field | field label = 'Set membership' ].
	self assert: (description read: copy) identicalTo: classified.
	self should: [ item setMembership: CGItemSet new ] raise: Error.
	self assert: item setMembership identicalTo: classified.
	item setMembership: nil.
	self assert: item setMembership isNil
]

{ #category : 'tests' }
CGSetBonusTest >> testMixedBuildActivatesEachSetsCumulativeThresholds [
	| damage talent brand classified brandOne brandTwo classifiedTwo classifiedThree classifiedFour build brandActivation classifiedActivation |
	damage := CGAttribute new
			label: 'Weapon Damage';
			yourself.
	talent := CGTalent new
			label: 'Relay';
			yourself.
	brandOne := self
			bonusAt: 1
			attribute: damage
			magnitude: 0.02.
	brandTwo := self
			bonusAt: 2
			attribute: damage
			magnitude: 0.04.
	classifiedTwo := self
			bonusAt: 2
			attribute: damage
			magnitude: 0.05.
	classifiedThree := self
			bonusAt: 3
			attribute: damage
			magnitude: 0.08.
	classifiedFour := CGSetBonus
			pieces: 4
			attributes: #()
			talents: {talent}.
	brand := CGBrandSet new
			pieceBonuses: {brandOne.
					brandTwo};
			yourself.
	classified := CGClassifiedSet new
			pieceBonuses: {classifiedTwo.
					classifiedThree.
					classifiedFour};
			yourself.
	build := CGGearSet
			equippedItems: {self pieceOf: brand.
					self pieceOf: classified.
					self pieceOf: classified.
					self pieceOf: brand.
					self pieceOf: classified.
					self pieceOf: nil}.
	brandActivation := build activationFor: brand.
	classifiedActivation := build activationFor: classified.
	self assert: brandActivation pieceCount equals: 2.
	self assert: classifiedActivation pieceCount equals: 3.
	self
		assert: brandActivation activeBonuses
		equals: {brandOne.
				brandTwo}.
	self
		assert: classifiedActivation activeBonuses
		equals: {classifiedTwo.
				classifiedThree}.
	self
		assert: build activeSetBonuses asArray
		equals: {brandOne.
				brandTwo.
				classifiedTwo.
				classifiedThree}.
	self assert: build setActivations size equals: 2
]

{ #category : 'tests' }
CGSetBonusTest >> testSetBonusRequiresPositivePieceThreshold [
	| set bonus |
	set := CGBrandSet new.
	bonus := CGSetBonus
			pieces: 1
			attributes: #()
			talents: #().
	self
		should: [ CGSetBonus
				pieces: 0
				attributes: #()
				talents: #() ]
		raise: Error.
	self should: [ set pieceBonuses: {CGSetBonus new} ] raise: Error.
	self
		should: [ set
				pieceBonuses: {bonus.
						bonus} ]
		raise: Error
]

{ #category : 'tests' }
CGSetBonusTest >> testSetsWithTheSameLabelCountByObjectIdentity [
	| first second firstPiece secondPiece build |
	first := CGBrandSet new
			label: 'Watchtower';
			yourself.
	second := CGBrandSet new
			label: 'Watchtower';
			yourself.
	firstPiece := self pieceOf: first.
	secondPiece := self pieceOf: second.
	build := CGGearSet
			equippedItems: {firstPiece.
					secondPiece}.
	self assert: (build activationFor: first) equippedPieces equals: {firstPiece}.
	self assert: (build activationFor: second) equippedPieces equals: {secondPiece}.
	self assert: build setActivations first itemSet identicalTo: first.
	self assert: build setActivations second itemSet identicalTo: second
]
