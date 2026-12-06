"
Declares a set, its pieces and the bonuses earned at each threshold.
"
Class {
	#name : 'CGItemSetSpec',
	#superclass : 'CGLabelledDefinitionSpec',
	#instVars : [
		'setClass',
		'thresholds',
		'pieces',
		'slotUpgrades',
		'lootSources'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGItemSetSpec class >> brand [
	^ self new
		setClass: CGBrandSet;
		yourself
]

{ #category : 'instance creation' }
CGItemSetSpec class >> classified [
	^ self new
		setClass: CGClassifiedSet;
		yourself
]

{ #category : 'pieces' }
CGItemSetSpec >> addPiece: anItemSpec [
	pieces add: anItemSpec
]

{ #category : 'bonuses' }
CGItemSetSpec >> bonusAt: aCount pve: pveStats pvp: pvpStats [
	thresholds
		add: (CGSetBonusSpec
				pieces: aCount
				pve: pveStats
				pvp: pvpStats)
]

{ #category : 'authoring' }
CGItemSetSpec >> bonusAt: aCount talents: someNames [
	thresholds
		add: ((CGSetBonusSpec
				pieces: aCount
				pve: #()
				pvp: nil)
				talentNames: someNames;
				yourself)
]

{ #category : 'bonuses' }
CGItemSetSpec >> bonusAt: aCount with: someStats [
	self
		bonusAt: aCount
		pve: someStats
		pvp: nil
]

{ #category : 'initialization' }
CGItemSetSpec >> initialize [
	super initialize.
	thresholds := OrderedCollection new.
	pieces := OrderedCollection new
]

{ #category : 'authoring' }
CGItemSetSpec >> lootFrom: someSourceNames [
	lootSources := someSourceNames asArray copy
]

{ #category : 'accessing' }
CGItemSetSpec >> lootSources [
	^ (lootSources ifNil: [ #() ])
		collect: [ :name |
			{name.
				false.
				1} ]
]

{ #category : 'accessing' }
CGItemSetSpec >> pieces [
	^ pieces copy
]

{ #category : 'accessing' }
CGItemSetSpec >> setClass [
	^ setClass
]

{ #category : 'private' }
CGItemSetSpec >> setClass: aClass [
	setClass := aClass
]

{ #category : 'accessing' }
CGItemSetSpec >> slotUpgrades [
	^ slotUpgrades ifNil: [ #() ] ifNotNil: [ slotUpgrades copy ]
]

{ #category : 'accessing' }
CGItemSetSpec >> thresholds [
	^ thresholds copy
]

{ #category : 'authoring' }
CGItemSetSpec >> upgrade: aTalentName forType: aTypeName atPieces: aCount [
	self
		upgrade: aTalentName
		forType: aTypeName
		atPieces: aCount
		itemFeature: false
]

{ #category : 'authoring' }
CGItemSetSpec >> upgrade: aTalentName forType: aTypeName atPieces: aCount itemFeature: aBoolean [
	slotUpgrades ifNil: [ slotUpgrades := OrderedCollection new ].
	slotUpgrades
		add: {aTypeName.
				aTalentName.
				aCount.
				aBoolean}
]
