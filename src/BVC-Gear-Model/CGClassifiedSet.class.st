"
An authored classified set and its piece-count bonuses.
"
Class {
	#name : 'CGClassifiedSet',
	#superclass : 'CGItemSet',
	#instVars : [
		'slotUpgrades',
		'memberTypes'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'catalog support' }
CGClassifiedSet >> catalogDependencies [
	^ super catalogDependencies , self slotUpgrades
]

{ #category : 'testing' }
CGClassifiedSet >> isClassifiedSet [
	^ true
]

{ #category : 'tiers' }
CGClassifiedSet >> itemTiers [
	^ {CGItemTier gearSet}
]

{ #category : 'accessing' }
CGClassifiedSet >> memberTypes [
	^ memberTypes ifNil: [ #() ] ifNotNil: [ memberTypes copy ]
]

{ #category : 'authoring' }
CGClassifiedSet >> memberTypes: someTypes [
	self requireCatalogDraft.
	memberTypes := someTypes asArray
]

{ #category : 'accessing' }
CGClassifiedSet >> slotUpgrades [
	^ slotUpgrades ifNil: [ #() ] ifNotNil: [ slotUpgrades copy ]
]

{ #category : 'accessing' }
CGClassifiedSet >> slotUpgrades: someUpgrades [
	| types |
	types := someUpgrades collect: #itemType.
	types asIdentitySet size = types size
		ifFalse: [ self error: 'A classified set can have one upgrade per item type' ].
	slotUpgrades := someUpgrades asArray copy
]
