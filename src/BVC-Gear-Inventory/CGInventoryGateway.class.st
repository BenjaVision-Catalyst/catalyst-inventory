"
Gear loadout operations for a Gateway that already obtained the verified subject from Users.
"
Class {
	#name : 'CGInventoryGateway',
	#superclass : 'Object',
	#instVars : [
		'inventory'
	],
	#category : 'BVC-Gear-Inventory',
	#package : 'BVC-Gear-Inventory'
}

{ #category : 'instance creation' }
CGInventoryGateway class >> on: service [
	^ self new initializeOn: service
]

{ #category : 'operations' }
CGInventoryGateway class >> operations [
	^ CIInventorySavedSetGateway operations , #(109 110)
]

{ #category : 'initialization' }
CGInventoryGateway >> initializeOn: service [
	inventory := service.
	^ self
]

{ #category : 'operations' }
CGInventoryGateway >> replyToOperation: operation body: body forVerifiedUser: identity [
	| request fields item reply |
	(CIInventorySavedSetGateway operations includes: operation)
		ifTrue: [ ^ (CIInventorySavedSetGateway on: inventory)
				replyToOperation: operation
				body: body
				forVerifiedUser: identity ].
	operation = 109
		ifTrue: [ body isEmpty
				ifFalse: [ ^ {#[].
						400} ].
			reply := inventory wearableLoadoutForVerifiedUser: identity.
			^ reply
				ifNil: [ {#[].
						422} ]
				ifNotNil: [ {reply.
						0} ] ].
	operation = 110
		ifFalse: [ ^ {#[].
				404} ].
	(body size between: 1 and: 32768)
		ifFalse: [ ^ {#[].
				400} ].
	request := [ body utf8Decoded ]
			on: Error
			do: [ :error |
				^ {#[].
					400} ].
	request utf8Encoded = body
		ifFalse: [ ^ {#[].
				400} ].
	fields := [ STONJSON fromString: request ]
			on: Error
			do: [ :error |
				^ {#[].
					400} ].
	(fields isArray and: [ fields size = 2 and: [ fields allSatisfy: #isString ] ])
		ifFalse: [ ^ {#[].
				400} ].
	fields first = identity
		ifFalse: [ ^ {#[].
				403} ].
	item := fields second.
	((item utf8Encoded size between: 1 and: 256)
		and: [ (item includes: Character null) not ])
		ifFalse: [ ^ {#[].
				400} ].
	reply := inventory equipWearableItem: item forVerifiedUser: identity.
	^ reply
		ifNil: [ {#[].
				422} ]
		ifNotNil: [ {reply.
				0} ]
]
