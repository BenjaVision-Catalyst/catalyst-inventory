"
Exercises the editor's pending equip behavior with a delayed reply.
"
Class {
	#name : 'CGEditorEquipLatencyFixture',
	#superclass : 'CGEditorEquipGatewayFixture',
	#category : 'BVC-Inventory-Connect-Tests',
	#package : 'BVC-Inventory-Connect-Tests'
}

{ #category : 'qualification' }
CGEditorEquipLatencyFixture >> execute: request asVerifiedUser: identity using: producer [
	(#(111 115) includes: request operation)
		ifTrue: [ CRPlatform current sleepMilliseconds: 350.
			(GearGateway equipFieldsFrom: request body count: 3)
				= {identity.
						'LeftHandWeapon'.
						'primary-owned-1'} ifTrue: [ ^ self replyWith: #[] status: 422 ] ].
	^ super
		execute: request
		asVerifiedUser: identity
		using: producer
]
