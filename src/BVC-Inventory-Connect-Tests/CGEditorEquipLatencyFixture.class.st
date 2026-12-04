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
	request operation = 111 ifTrue: [ CRPlatform current sleepMilliseconds: 350 ].
	^ super
		execute: request
		asVerifiedUser: identity
		using: producer
]
