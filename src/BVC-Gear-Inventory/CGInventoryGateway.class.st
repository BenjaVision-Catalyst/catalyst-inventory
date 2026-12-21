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
	^ CIInventorySavedSetGateway operations
		, #(109 110 111 112 113 114 115 116 117 118 119 120 121 122 123)
]

{ #category : 'operations' }
CGInventoryGateway >> buildingReplyTo: operation body: body forVerifiedUser: identity [
	| fields stack count placement quantity |
	operation = 116
		ifTrue: [ body isEmpty
				ifFalse: [ ^ {#[].
						400} ].
			^ {inventory starterBuildingStockForVerifiedUser: identity.
				0} ].
	(body size between: 1 and: 512)
		ifFalse: [ ^ {#[].
				400} ].
	fields := [ STONJSON fromString: body utf8Decoded ]
			on: Error
			do: [ :error |
				^ {#[].
					400} ].
	(fields isArray and: [ fields size = 3 ])
		ifFalse: [ ^ {#[].
				400} ].
	stack := fields first.
	count := fields second.
	placement := fields third.
	(stack isString and: [ stack size between: 1 and: 128 ])
		ifFalse: [ ^ {#[].
				400} ].
	(count isInteger and: [ count between: 1 and: 1000000000 ])
		ifFalse: [ ^ {#[].
				400} ].
	(placement isString and: [ placement size = 32 ])
		ifFalse: [ ^ {#[].
				400} ].
	(placement
		allSatisfy: [ :character | '0123456789abcdefABCDEF' includes: character ])
		ifFalse: [ ^ {#[].
				400} ].
	quantity := inventory
			spendBuildingStack: stack
			expectedCount: count
			forPlacement: placement asLowercase
			forVerifiedUser: identity.
	^ quantity
		ifNil: [ {#[].
				409} ]
		ifNotNil: [ {(STONJSON toString: {quantity}) utf8Encoded.
				0} ]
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
	operation = 123 ifTrue: [
		^ [ inventory chestReply: (STONJSON fromString: body utf8Decoded) forVerifiedUser: identity ]
			on: Error do: [ :ex | {#[]. 400} ] ].
	operation = 122 ifTrue: [ ^ self stackReply: body forVerifiedUser: identity ].
	(#(118 119 120 121) includes: operation)
		ifTrue: [ ^ self
				storageReply: operation
				body: body
				forVerifiedUser: identity ].
	(#(116 117) includes: operation)
		ifTrue: [ ^ self
				buildingReplyTo: operation
				body: body
				forVerifiedUser: identity ].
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

{ #category : 'operations' }
CGInventoryGateway >> stackReply: body forVerifiedUser: identity [
	| fields invalid reply |
	invalid := {#[].
			400}.
	fields := [ STONJSON fromString: body utf8Decoded ]
			on: Error
			do: [ :e | ^ invalid ].
	(fields isArray and: [ fields size = 4 ]) ifFalse: [ ^ invalid ].
	(fields first isString and: [ fields first isNotEmpty ]) ifFalse: [ ^ invalid ].
	(fields second isInteger
		and: [ fields third isInteger and: [ fields fourth isArray ] ])
		ifFalse: [ ^ invalid ].
	(fields fourth
		allSatisfy: [ :pair |
			pair isArray
				and: [ pair size = 2 and: [ pair first isString and: [ pair second isInteger ] ] ] ])
		ifFalse: [ ^ invalid ].
	reply := inventory
			editStack: fields first
			expected: fields second
			quantity: fields third
			destinations: fields fourth
			forVerifiedUser: identity.
	^ reply
		ifNil: [ {#[].
				409} ]
		ifNotNil: [ {reply.
				0} ]
]

{ #category : 'storage' }
CGInventoryGateway >> storageReply: operation body: body forVerifiedUser: owner [
	| fields |
	fields := [ STONJSON fromString: body utf8Decoded ]
			on: Error
			do: [ :e |
				^ {#[].
					400} ].
	(fields isArray
		and: [ fields size = (operation = 119 ifTrue: [ 5 ] ifFalse: [ 1 ])
				and: [ fields first isString and: [ fields first size between: 1 and: 256 ] ] ])
		ifFalse: [ ^ {#[].
				400} ].
	operation = 119
		ifTrue: [ ((fields second isString and: [ fields second size = 36 ])
				and: [ (fields third isInteger and: [ fields third >= 0 ])
						and: [ (fields fourth isString and: [ fields fourth size = 32 ])
								and: [ fields fifth isString and: [ fields fifth isNotEmpty ] ] ] ])
				ifFalse: [ ^ {#[].
						400} ] ].
	^ inventory
		storageReply: operation
		fields: fields
		forVerifiedUser: owner
]
