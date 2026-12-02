"
Publishes catalog releases and pins the current one when each Gear encounter starts.
"
Class {
	#name : 'CGCatalogServer',
	#superclass : 'CFObject',
	#instVars : [
		'activeRelease',
		'publicationLock'
	],
	#category : 'BVC-Gear-Runtime',
	#package : 'BVC-Gear-Runtime'
}

{ #category : 'accessing' }
CGCatalogServer >> activeRelease [
	^ activeRelease
]

{ #category : 'encounters' }
CGCatalogServer >> beginEncounterWithItems: someItems [
	^ CGGearSet equippedItems: someItems catalogRelease: self requireActiveRelease
]

{ #category : 'encounters' }
CGCatalogServer >> beginEncounterWithSlots: someSlots [
	^ CGGearSet equipmentSlots: someSlots catalogRelease: self requireActiveRelease
]

{ #category : 'initialization' }
CGCatalogServer >> initialize [
	super initialize.
	publicationLock := self newPublicationLock
]

{ #category : 'initialization' }
CGCatalogServer >> newPublicationLock [
	^ Semaphore forMutualExclusion
]

{ #category : 'publishing' }
CGCatalogServer >> publish: aCatalog [
	^ self
		withPublicationLockDo: [ activeRelease := CGCatalogRelease catalog: aCatalog after: activeRelease ]
]

{ #category : 'private - encounters' }
CGCatalogServer >> requireActiveRelease [
	^ self activeRelease
		ifNil: [ self error: 'Publish a catalog release before starting an encounter' ]
]

{ #category : 'private - publishing' }
CGCatalogServer >> withPublicationLockDo: aBlock [
	^ publicationLock critical: aBlock
]
