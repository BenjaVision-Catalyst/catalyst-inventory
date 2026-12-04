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
	^ CIInventorySavedSetGateway operations , #(109 110 111 112 113 114 115)
]

{ #category : 'private' }
CGInventoryGateway >> equipFieldsFrom: body count: count [
	| request fields |
	(body size between: 1 and: 32768) ifFalse: [ ^ nil ].
	request := [ body utf8Decoded ] on: Error do: [ :error | ^ nil ].
	request utf8Encoded = body ifFalse: [ ^ nil ].
	fields := [ STONJSON fromString: request ] on: Error do: [ :error | ^ nil ].
	^ (fields isArray
		and: [ fields size = count and: [ fields allSatisfy: #isString ] ])
		ifTrue: [ fields ]
]

{ #category : 'private' }
CGInventoryGateway >> equipmentReplyFor: reply [
	^ reply
		ifNil: [ {#[].
				422} ]
		ifNotNil: [ {reply.
				0} ]
]

{ #category : 'initialization' }
CGInventoryGateway >> initializeOn: service [
	inventory := service.
	^ self
]

{ #category : 'operations' }
CGInventoryGateway >> replyToOperation: operation body: body forVerifiedUser: identity [
	| fields item reply |
	(#(112 113 114) includes: operation)
		ifTrue: [ ^ (CIInventoryReadGateway on: inventory)
				replyToOperation: operation
				body: body
				forVerifiedUser: identity ].
	(CIInventorySavedSetGateway operations includes: operation)
		ifTrue: [ ^ (CIInventorySavedSetGateway on: inventory)
				replyToOperation: operation
				body: body
				forVerifiedUser: identity ].
	operation = 109
		ifTrue: [ body isEmpty
				ifFalse: [ ^ {#[].
						400} ].
			^ self
				equipmentReplyFor: (inventory wearableLoadoutForVerifiedUser: identity) ].
	(#(110 111 115) includes: operation)
		ifFalse: [ ^ {#[].
				404} ].
	fields := self
			equipFieldsFrom: body
			count: (operation = 110 ifTrue: [ 2 ] ifFalse: [ 3 ]).
	fields
		ifNil: [ ^ {#[].
				400} ].
	fields first = identity
		ifFalse: [ ^ {#[].
				403} ].
	item := fields last.
	((item utf8Encoded size between: 1 and: 256)
		and: [ (item includes: Character null) not ])
		ifFalse: [ ^ {#[].
				400} ].
	reply := operation = 110
			ifTrue: [ inventory equipWearableItem: item forVerifiedUser: identity ]
			ifFalse: [ inventory
					equipItem: item
					inSlot: fields second
					forVerifiedUser: identity
					openingOnly: operation = 115 ].
	^ self equipmentReplyFor: reply
]
