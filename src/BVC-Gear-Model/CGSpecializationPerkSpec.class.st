Class {
	#name : 'CGSpecializationPerkSpec',
	#superclass : 'CGLabelledDefinitionSpec',
	#instVars : [
		'specialization',
		'category',
		'prerequisites',
		'exclusiveWith',
		'reward',
		'gameplayRules'
	],
	#category : 'BVC-Gear-Model-Catalog',
	#package : 'BVC-Gear-Model',
	#tag : 'Catalog'
}

{ #category : 'authoring' }
CGSpecializationPerkSpec >> addGameplayRule: aName [
	gameplayRules ifNil: [ gameplayRules := OrderedCollection new ].
	gameplayRules add: aName
]

{ #category : 'accessing' }
CGSpecializationPerkSpec >> category [
	^ category
]

{ #category : 'authoring' }
CGSpecializationPerkSpec >> category: aName [
	category := aName
]

{ #category : 'authoring' }
CGSpecializationPerkSpec >> excludes: aName [
	exclusiveWith ifNil: [ exclusiveWith := OrderedCollection new ].
	exclusiveWith add: aName
]

{ #category : 'accessing' }
CGSpecializationPerkSpec >> exclusiveWith [
	^ exclusiveWith ifNil: [ #() ] ifNotNil: [ :names | names asArray ]
]

{ #category : 'accessing' }
CGSpecializationPerkSpec >> gameplayRules [
	^ gameplayRules ifNil: [ #() ] ifNotNil: [ :names | names asArray ]
]

{ #category : 'accessing' }
CGSpecializationPerkSpec >> prerequisites [
	^ prerequisites ifNil: [ #() ] ifNotNil: [ :names | names asArray ]
]

{ #category : 'authoring' }
CGSpecializationPerkSpec >> requires: aName [
	prerequisites ifNil: [ prerequisites := OrderedCollection new ].
	prerequisites add: aName
]

{ #category : 'accessing' }
CGSpecializationPerkSpec >> reward [
	^ reward
]

{ #category : 'authoring' }
CGSpecializationPerkSpec >> reward: aName [
	reward := aName
]

{ #category : 'accessing' }
CGSpecializationPerkSpec >> specialization [
	^ specialization
]

{ #category : 'authoring' }
CGSpecializationPerkSpec >> specialization: aName [
	specialization := aName
]
