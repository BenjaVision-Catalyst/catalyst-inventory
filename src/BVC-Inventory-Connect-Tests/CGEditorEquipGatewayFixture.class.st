"
Test-only Users proof verifier and Gear Gateway composition for the UE editor equip qualification.
"
Class {
	#name : 'CGEditorEquipGatewayFixture',
	#superclass : 'CUAuthenticatedQuicApplication',
	#classVars : [
		'GearGateway',
		'InventoryService',
		'Proofs'
	],
	#category : 'BVC-Inventory-Connect-Tests',
	#package : 'BVC-Inventory-Connect-Tests'
}

{ #category : 'qualification' }
CGEditorEquipGatewayFixture class >> starterItem [
	| catalog piece row |
	catalog := ThatGameCatalog buildCatalog.
	piece := catalog named: 'Pointman' among: catalog items.
	row := CIInventoryGearSummary
			item: 'pointman-owned-1'
			fromDefinition: (CIInventoryItemDefinition
					id: 'gear.chest.named.Pointman'
					name: 'Pointman'
					icon: nil)
			metadata: (Dictionary new
					at: #presentationKind put: 'gear';
					at: #inventoryTypeCount put: 1;
					at: #gearSlotIdentifier put: 'Chest';
					yourself).
	row equippedSlotIdentifier: nil.
	^ row withCarriedObject: piece newInstance
]

{ #category : 'qualification' }
CGEditorEquipGatewayFixture class >> testEquipOwnedPointman [
	<gtExample>
	<return: #CIInventoryGearSummary>
	| service gateway item open before intent after row |
	service := CGInventoryService new.
	[ service start.
	item := self starterItem.
	service replaceReadRows: {item} forOwner: 'editor-ada'.
	gateway := CGInventoryGateway on: service.
	open := gateway
			replyToOperation: 109
			body: #[]
			forVerifiedUser: 'editor-ada'.
	self assert: open second = 0.
	before := STONJSON fromString: open first utf8Decoded.
	self assert: before second first fourth = false.
	intent := (STONJSON
			toString: {'editor-grace'.
					item itemIdentifier}) utf8Encoded.
	self
		assert: (gateway
				replyToOperation: 110
				body: intent
				forVerifiedUser: 'editor-grace') second = 422.
	intent := (STONJSON
			toString: {'editor-ada'.
					item itemIdentifier}) utf8Encoded.
	self
		assert: (gateway
				replyToOperation: 110
				body: intent
				forVerifiedUser: 'editor-grace') second = 403.
	after := gateway
			replyToOperation: 110
			body: intent
			forVerifiedUser: 'editor-ada'.
	self assert: after second = 0.
	self
		assert: (STONJSON fromString: after first utf8Decoded) second first fourth = true.
	row := (service
			rowsForVerifiedUser: 'editor-ada'
			offset: 0
			limit: 1) first.
	self assert: row equippedSlotIdentifier = 'Chest'.
	self assert: row carriedObject == item carriedObject.
	^ row ] ensure: [ service stop ]
]

{ #category : 'qualification' }
CGEditorEquipGatewayFixture class >> testPlayProfileOffersTheOwnedPointman [
	<gtExample>
	<return: #Dictionary>
	| service graph chest refs |
	service := CGInventoryService new.
	[ service start.
	service replaceReadRows: {self starterItem} forOwner: 'editor-ada'.
	graph := service profileGraphForVerifiedUser: 'editor-ada'.
	chest := (graph at: 'objects')
			detect: [ :object | (object at: 'id') = 'editor-ada:inventory:gear:equippedGear:Chest' ].
	refs := ((chest at: 'values') at: 'compatibleEquipment') at: 'value'.
	self assert: refs size = 1.
	self assert: ((refs first at: 'value') endsWith: ':owned:pointman-owned-1').
	service equipWearableItem: 'pointman-owned-1' forVerifiedUser: 'editor-ada'.
	graph := service profileGraphForVerifiedUser: 'editor-ada'.
	chest := (graph at: 'objects')
			detect: [ :object | (object at: 'id') = 'editor-ada:inventory:gear:equippedGear:pointman-owned-1' ].
	self
		assert: (((chest at: 'values') at: 'displayName') at: 'value') = 'Pointman'.
	^ graph ] ensure: [ service stop ]
]

{ #category : 'qualification' }
CGEditorEquipGatewayFixture class >> useInventory: inventory [
	InventoryService := inventory.
	GearGateway := inventory ifNotNil: [ CGInventoryGateway on: inventory ]
]

{ #category : 'qualification' }
CGEditorEquipGatewayFixture class >> useProofs: twoStrings [
	Proofs := twoStrings ifNotNil: [ twoStrings collect: #utf8Encoded ]
]

{ #category : 'authentication' }
CGEditorEquipGatewayFixture >> authenticationOperation [
	^ 101
]

{ #category : 'execution' }
CGEditorEquipGatewayFixture >> execute: request asVerifiedUser: identity using: producer [
	| reply bytes |
	GearGateway ifNil: [ ^ self replyWith: #[] status: 503 ].
	request operation = 103
		ifTrue: [ request body isEmpty ifFalse: [ ^ self replyWith: #[] status: 400 ].
			bytes := CIInventoryProfileGraph
					encodeReply: (InventoryService profileGraphForVerifiedUser: identity).
			^ bytes
				ifNil: [ self replyWith: #[] status: 422 ]
				ifNotNil: [ self replyWith: bytes status: 0 ] ].
	reply := GearGateway
			replyToOperation: request operation
			body: request body
			forVerifiedUser: identity.
	^ self replyWith: reply first status: reply second
]

{ #category : 'authentication' }
CGEditorEquipGatewayFixture >> verifiedUserForProof: proof connection: connection [
	| available |
	available := Proofs
			ifNil: [ #('fixture-ada' 'fixture-grace') collect: #utf8Encoded ].
	proof = available first
		ifTrue: [ ^ CUUser new
				userIdentifier: 'editor-ada';
				yourself ].
	proof = available second
		ifTrue: [ ^ CUUser new
				userIdentifier: 'editor-grace';
				yourself ].
	^ nil
]
