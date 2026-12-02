"
Checks direct catalog references, item realization, and pool draws.
"
Class {
	#name : 'CGCatalogPoolTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'tests' }
CGCatalogPoolTest >> testCatalogKeepsDirectReferencesToItemsTypesAndPools [
	| catalog item itemType pool itemsDescription |
	catalog := CGCatalog new.
	itemType := CGWeaponType new.
	item := CGWeapon new
			type: itemType;
			yourself.
	pool := CGItemPool new
			add: item;
			yourself.
	catalog
		registerItem: item;
		registerItem: item;
		registerPool: pool.
	itemsDescription := catalog magritteDescription children
			detect: [ :description | description label = 'Items' ].
	self assert: catalog items size equals: 1.
	self assert: (itemsDescription read: catalog) first identicalTo: item.
	self assert: catalog itemTypes first identicalTo: itemType.
	self assert: catalog pools first identicalTo: pool.
	self assert: pool members first identicalTo: item
]

{ #category : 'tests' }
CGCatalogPoolTest >> testItemPoolDrawsFreshInstancesOfRequestedAndSampledItems [
	| itemType firstItem secondItem pool requested sampled |
	itemType := CGGearType new.
	firstItem := CGGear new
			label: 'Practice vest';
			type: itemType;
			yourself.
	secondItem := CGGear new
			label: 'Practice vest';
			type: itemType;
			yourself.
	pool := CGItemPool new
			add: firstItem;
			add: secondItem;
			add: firstItem;
			yourself.
	requested := pool draw: firstItem.
	sampled := pool drawUsing: [ :size | size ].
	self assert: pool members size equals: 2.
	self assert: requested item identicalTo: firstItem.
	self assert: sampled item identicalTo: secondItem.
	self assert: sampled type identicalTo: itemType.
	self deny: (pool draw: firstItem) == requested
]

{ #category : 'tests' }
CGCatalogPoolTest >> testPoolAndRealizationRejectInvalidRequests [
	| pool item itemType |
	pool := CGItemPool new.
	itemType := CGGadgetType new.
	item := CGGadget new
			type: itemType;
			yourself.
	self should: [ pool drawUsing: [ :size | 1 ] ] raise: Error.
	self should: [ pool add: itemType ] raise: Error.
	pool add: item.
	self
		should: [ pool
				draw: (CGGadget new
						type: itemType;
						yourself) ]
		raise: Error.
	self should: [ CGGadget new newInstance ] raise: Error
]

{ #category : 'tests' }
CGCatalogPoolTest >> testTypePoolReturnsTheExactSelectedType [
	| toolType weaponType pool |
	toolType := CGToolType new.
	weaponType := CGWeaponType new.
	pool := CGItemTypePool new
			add: toolType;
			add: weaponType;
			yourself.
	self assert: (pool draw: weaponType) identicalTo: weaponType.
	self assert: (pool drawUsing: [ :size | 1 ]) identicalTo: toolType.
	self should: [ pool add: CGTool new ] raise: Error
]
