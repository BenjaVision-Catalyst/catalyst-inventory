"
A named catalog definition that can be authored until it is part of a published release.
"
Class {
	#name : 'CGLabelledCatalogDefinition',
	#superclass : 'CFLabelledObject',
	#instVars : [
		'catalogSealed',
		'comment',
		'catalogKey'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'publishing' }
CGLabelledCatalogDefinition >> catalogDependencies [
	^ #()
]

{ #category : 'accessing' }
CGLabelledCatalogDefinition >> catalogKey [
	^ catalogKey
]

{ #category : 'accessing' }
CGLabelledCatalogDefinition >> catalogKey: aSymbol [
	self requireCatalogDraft.
	aSymbol isSymbol ifFalse: [ self error: 'A catalog key must be a symbol' ].
	catalogKey := aSymbol
]

{ #category : 'catalog validation' }
CGLabelledCatalogDefinition >> catalogValidationErrors [
	^ #()
]

{ #category : 'accessing' }
CGLabelledCatalogDefinition >> comment [
	^ comment ifNil: [ '' ] ifNotNil: [ comment copy ]
]

{ #category : 'accessing' }
CGLabelledCatalogDefinition >> comment: aText [
	self requireCatalogDraft.
	aText isString ifFalse: [ self error: 'A catalog comment must be text' ].
	comment := aText copy
]

{ #category : 'descriptions' }
CGLabelledCatalogDefinition >> commentDescription [
	<magritteDescription>
	^ MAMemoDescription new
		accessor: #comment;
		label: 'Comment';
		priority: 35;
		yourself
]

{ #category : 'testing' }
CGLabelledCatalogDefinition >> hasSameStatIdentityAs: aDefinition [
	| key |
	self == aDefinition ifTrue: [ ^ true ].
	self class == aDefinition class ifFalse: [ ^ false ].
	key := self statIdentityKey.
	^ key notNil and: [ key = aDefinition statIdentityKey ]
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

{ #category : 'private' }
CGLabelledCatalogDefinition >> legacyStatIdentityKey [
	^ nil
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

{ #category : 'accessing' }
CGLabelledCatalogDefinition >> statIdentityKey [
	^ catalogKey ifNil: [ self legacyStatIdentityKey ]
]
