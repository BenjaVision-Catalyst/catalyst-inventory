"
A catalog definition that can be authored until it is part of a published release.
"
Class {
	#name : 'CGCatalogDefinition',
	#superclass : 'CFObject',
	#instVars : [
		'catalogSealed'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'publishing' }
CGCatalogDefinition >> catalogDependencies [
	^ #()
]

{ #category : 'accessing' }
CGCatalogDefinition >> icon: anIcon [
	self requireCatalogDraft.
	super icon: anIcon
]

{ #category : 'testing' }
CGCatalogDefinition >> isCatalogSealed [
	^ catalogSealed == true
]

{ #category : 'copying' }
CGCatalogDefinition >> postCopy [
	super postCopy.
	catalogSealed := false
]

{ #category : 'publishing' }
CGCatalogDefinition >> requireCatalogDraft [
	self isCatalogSealed
		ifTrue: [ self
				error: 'Published catalog definitions are read-only. Author a new revision.' ]
]

{ #category : 'publishing' }
CGCatalogDefinition >> sealCatalogDefinition [
	catalogSealed := true
]
