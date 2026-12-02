Class {
	#name : #CGGemStoneCatalogServer,
	#superclass : #CGCatalogServer,
	#category : #BVC-Gear-Inventory-GemStone
}

{ #category : #initialization }
CGGemStoneCatalogServer >> newPublicationLock [
  ^ nil
]

{ #category : #'private - publishing' }
CGGemStoneCatalogServer >> withPublicationLockDo: aBlock [
  System inTransaction ifFalse: [ self error: 'Publish a GemStone catalog inside the caller transaction' ].
  ^ aBlock value
]
