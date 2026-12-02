"
A named catalog definition that can be authored until it is part of a published release.
"
Class {
	#name : 'CGLabelledCatalogDefinition',
	#superclass : 'CFLabelledObject',
	#instVars : [
		'catalogSealed'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'publishing' }
CGLabelledCatalogDefinition >> catalogDependencies [
	^ #()
]

{ #category : 'catalog validation' }
CGLabelledCatalogDefinition >> catalogValidationErrors [
	^ #()
]

{ #category : 'accessing' }
CGLabelledCatalogDefinition >> icon: anIcon [
	self requireCatalogDraft.
	super icon: anIcon
]

{ #category : 'testing' }
CGLabelledCatalogDefinition >> isCatalogSealed [
	^ catalogSealed == true
]

{ #category : 'accessing' }
CGLabelledCatalogDefinition >> label: aLabel [
	self requireCatalogDraft.
	super label: aLabel
]

{ #category : 'copying' }
CGLabelledCatalogDefinition >> postCopy [
	super postCopy.
	catalogSealed := false
]

{ #category : 'catalog authoring' }
CGLabelledCatalogDefinition >> registerInCatalog: aCatalog [
	^ self subclassResponsibility
]

{ #category : 'publishing' }
CGLabelledCatalogDefinition >> requireCatalogDraft [
	self isCatalogSealed
		ifTrue: [ self
				error: 'Published catalog definitions are read-only. Author a new revision.' ]
]

{ #category : 'catalog authoring' }
CGLabelledCatalogDefinition >> requiresCatalogRegistration [
	^ true
]

{ #category : 'publishing' }
CGLabelledCatalogDefinition >> sealCatalogDefinition [
	catalogSealed := true
]
