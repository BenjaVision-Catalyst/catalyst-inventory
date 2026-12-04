"
Test-only Users proof verifier and Gear Gateway composition for the UE editor equip qualification.
"
Class {
	#name : 'CGEditorEquipGatewayFixture',
	#superclass : 'CUAuthenticatedQuicApplication',
	#classVars : [
		'GearGateway'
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
CGEditorEquipGatewayFixture class >> useInventory: inventory [
	GearGateway := inventory ifNotNil: [ CGInventoryGateway on: inventory ]
]

{ #category : 'authentication' }
CGEditorEquipGatewayFixture >> authenticationOperation [
	^ 101
]

{ #category : 'execution' }
CGEditorEquipGatewayFixture >> execute: request asVerifiedUser: identity using: producer [
	| reply |
	GearGateway ifNil: [ ^ self replyWith: #[] status: 503 ].
	reply := GearGateway
			replyToOperation: request operation
			body: request body
			forVerifiedUser: identity.
	^ self replyWith: reply first status: reply second
]

{ #category : 'authentication' }
CGEditorEquipGatewayFixture >> verifiedUserForProof: proof connection: connection [
	proof = 'fixture-ada' utf8Encoded
		ifTrue: [ ^ CUUser new
				userIdentifier: 'editor-ada';
				yourself ].
	proof = 'fixture-grace' utf8Encoded
		ifTrue: [ ^ CUUser new
				userIdentifier: 'editor-grace';
				yourself ].
	^ nil
]
