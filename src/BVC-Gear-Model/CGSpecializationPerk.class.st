Class {
	#name : 'CGSpecializationPerk',
	#superclass : 'CGLabelledCatalogDefinition',
	#instVars : [
		'category',
		'prerequisites',
		'exclusiveWith',
		'reward',
		'gameplayRules'
	],
	#category : 'BVC-Gear-Model-Progression',
	#package : 'BVC-Gear-Model',
	#tag : 'Progression'
}

{ #category : 'catalog' }
CGSpecializationPerk >> catalogDependencies [
	^ super catalogDependencies , self prerequisites , self exclusiveWith
		, self gameplayRules , (reward ifNil: [ #() ] ifNotNil: [ {reward} ])
]

{ #category : 'accessing' }
CGSpecializationPerk >> category [
	^ category
]

{ #category : 'accessing' }
CGSpecializationPerk >> category: aCategory [
	self requireCatalogDraft.
	category := aCategory
]

{ #category : 'accessing' }
CGSpecializationPerk >> exclusiveWith [
	^ exclusiveWith ifNil: [ #() ] ifNotNil: [ :presentValue | presentValue copy ]
]

{ #category : 'accessing' }
CGSpecializationPerk >> gameplayRules [
	^ gameplayRules ifNil: [ #() ] ifNotNil: [ :presentValue | presentValue copy ]
]

{ #category : 'catalog' }
CGSpecializationPerk >> linkPrerequisites: requiredPerks excluding: conflictingPerks reward: anItem rules: someRules [
	self requireCatalogDraft.
	prerequisites := requiredPerks asArray copy.
	exclusiveWith := conflictingPerks asArray copy.
	reward := anItem.
	gameplayRules := someRules asArray copy
]

{ #category : 'accessing' }
CGSpecializationPerk >> prerequisites [
	^ prerequisites ifNil: [ #() ] ifNotNil: [ :presentValue | presentValue copy ]
]

{ #category : 'catalog' }
CGSpecializationPerk >> requiresCatalogRegistration [
	^ false
]

{ #category : 'catalog' }
CGSpecializationPerk >> requiresPerk: aPerk visited: visited [
	(visited includes: self) ifTrue: [ ^ false ].
	visited add: self.
	^ self prerequisites
		anySatisfy: [ :each | each == aPerk or: [ each requiresPerk: aPerk visited: visited ] ]
]

{ #category : 'accessing' }
CGSpecializationPerk >> reward [
	^ reward
]
