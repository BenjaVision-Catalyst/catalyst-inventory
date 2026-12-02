"
A published catalog and direct links to its definitions and predecessor.
"
Class {
	#name : 'CGCatalogRelease',
	#superclass : 'CFObject',
	#instVars : [
		'catalog',
		'number',
		'previousRelease'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGCatalogRelease class >> catalog: aCatalog after: aRelease [
	^ self new initializeCatalog: aCatalog after: aRelease
]

{ #category : 'accessing' }
CGCatalogRelease >> catalog [
	^ catalog
]

{ #category : 'descriptions' }
CGCatalogRelease >> catalogDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #catalog;
		label: 'Published catalog';
		classes: {CGCatalog};
		beReadOnly;
		yourself
]

{ #category : 'generating' }
CGCatalogRelease >> drawFromPool: aPool atLevel: aLevel tier: aTier using: aRandom requests: someRequests [
	((catalog includesPool: aPool)
		and: [ aPool respondsTo: #drawAtLevel:tier:using:requests: ])
		ifFalse: [ self error: 'Expected an item pool in this release' ].
	^ aPool
		drawAtLevel: aLevel
		tier: aTier
		using: aRandom
		requests: someRequests
]

{ #category : 'generating' }
CGCatalogRelease >> generateItem: anItem atLevel: aLevel tier: aTier using: aRandom requests: someRequests [
	(catalog includesItem: anItem)
		ifFalse: [ self error: 'The item definition is outside this release' ].
	^ anItem
		newInstanceAtLevel: aLevel
		tier: aTier
		using: aRandom
		requests: someRequests
]

{ #category : 'initialization' }
CGCatalogRelease >> initializeCatalog: aCatalog after: aRelease [
	catalog ifNotNil: [ self error: 'A release already has its catalog' ].
	(aCatalog respondsTo: #sealForRelease)
		ifFalse: [ self error: 'Provide a Gear catalog to publish' ].
	number := aRelease ifNil: [ 1 ] ifNotNil: [ aRelease number + 1 ].
	catalog := aCatalog sealForRelease.
	previousRelease := aRelease.
	^ self
]

{ #category : 'accessing' }
CGCatalogRelease >> number [
	^ number
]

{ #category : 'descriptions' }
CGCatalogRelease >> numberDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #number;
		label: 'Release number';
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGCatalogRelease >> previousRelease [
	^ previousRelease
]
