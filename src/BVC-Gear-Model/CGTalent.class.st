"
An independently authored talent with an applicability description and related talent definitions.
"
Class {
	#name : 'CGTalent',
	#superclass : 'CGLabelledCatalogDefinition',
	#instVars : [
		'scope',
		'relatedTalents',
		'gameplayRules'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'relationships' }
CGTalent >> addRelatedTalent: aTalent [
	self requireCatalogDraft.
	(aTalent isKindOf: CGTalent)
		ifFalse: [ self error: 'Expected a related Gear talent' ].
	(relatedTalents anySatisfy: [ :each | each == aTalent ])
		ifFalse: [ relatedTalents add: aTalent ].
	^ aTalent
]

{ #category : 'catalog authoring' }
CGTalent >> buildTalentIn: aBuilder [
	^ aBuilder registerTalent: self
]

{ #category : 'publishing' }
CGTalent >> catalogDependencies [
	^ self relatedTalents , self gameplayRules
]

{ #category : 'accessing' }
CGTalent >> gameplayRules [
	^ gameplayRules ifNil: [ #() ] ifNotNil: [ gameplayRules copy ]
]

{ #category : 'accessing' }
CGTalent >> gameplayRules: someRules [
	self requireCatalogDraft.
	gameplayRules := CGGameplayRule validatedCopyOf: someRules
]

{ #category : 'descriptions' }
CGTalent >> gameplayRulesDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #gameplayRules;
		label: 'Gameplay rules';
		classes: {CGGameplayRule};
		priority: 50;
		yourself
]

{ #category : 'initialization' }
CGTalent >> initialize [
	self requireCatalogDraft.
	super initialize.
	relatedTalents := OrderedCollection new
]

{ #category : 'copying' }
CGTalent >> postCopy [
	super postCopy.
	relatedTalents := relatedTalents copy
]

{ #category : 'catalog authoring' }
CGTalent >> registerInCatalog: aCatalog [
	^ aCatalog registerTalent: self
]

{ #category : 'accessing' }
CGTalent >> relatedTalents [
	^ relatedTalents copy
]

{ #category : 'descriptions' }
CGTalent >> relatedTalentsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #relatedTalents;
		label: 'Related talents';
		classes: {CGTalent};
		priority: 40;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGTalent >> scope [
	^ scope
]

{ #category : 'accessing' }
CGTalent >> scope: aDescription [
	self requireCatalogDraft.
	(aDescription isNil or: [ aDescription isString ])
		ifFalse: [ self error: 'The talent scope must be a description' ].
	scope := aDescription
]

{ #category : 'descriptions' }
CGTalent >> scopeDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #scope;
		label: 'Scope';
		priority: 30;
		yourself
]
