"
Inventory authority for the carried object references supplied by the server. It holds the actual item instances in the repository.
"
Class {
	#name : 'CIInventoryCarriedStore',
	#superclass : 'Object',
	#instVars : [
		'objectsByOwner'
	],
	#category : 'BVC-Inventory-Carried',
	#package : 'BVC-Inventory-Carried'
}

{ #category : 'carried objects' }
CIInventoryCarriedStore >> carriedObjectsForOwner: identity [
	self validateOwner: identity.
	^ (objectsByOwner at: identity ifAbsent: [ #() ]) copy
]

{ #category : 'initialization' }
CIInventoryCarriedStore >> initialize [
	super initialize.
	objectsByOwner := Dictionary new
]

{ #category : 'carried objects' }
CIInventoryCarriedStore >> replaceCarriedObjects: someItems forOwner: identity [
	| items |
	self validateOwner: identity.
	items := someItems asArray copy.
	((items noneSatisfy: [ :item | item isNil ])
		and: [ (IdentitySet withAll: items) size = items size ])
		ifFalse: [ self error: 'Carried Inventory requires distinct object references' ].
	objectsByOwner at: identity copy put: items
]

{ #category : 'private - validation' }
CIInventoryCarriedStore >> validateOwner: identity [
	(identity isString and: [ identity notEmpty ])
		ifFalse: [ self error: 'Catalyst User identifier required' ]
]
