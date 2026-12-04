"
Reads bounded Inventory collections for a subject verified by Users.
"
Class {
	#name : 'CIInventoryReadGateway',
	#superclass : 'Object',
	#instVars : [
		'inventory'
	],
	#category : 'BVC-Inventory-Runtime',
	#package : 'BVC-Inventory-Runtime'
}

{ #category : 'instance creation' }
CIInventoryReadGateway class >> on: service [
	^ self new initializeOn: service
]

{ #category : 'private' }
CIInventoryReadGateway >> fieldsFrom: body count: count [
	| decoded fields |
	(body size between: 1 and: 2048) ifFalse: [ ^ nil ].
	decoded := [ body utf8Decoded ] on: Error do: [ :error | ^ nil ].
	decoded utf8Encoded = body ifFalse: [ ^ nil ].
	fields := [ STONJSON fromString: decoded ] on: Error do: [ :error | ^ nil ].
	^ (fields isArray
		and: [ fields size = count
				and: [ fields allSatisfy: [ :field | field isString and: [ field size <= 512 ] ] ] ])
		ifTrue: [ fields ]
]

{ #category : 'initialization' }
CIInventoryReadGateway >> initializeOn: service [
	inventory := service.
	^ self
]

{ #category : 'private' }
CIInventoryReadGateway >> outcomeFor: reply [
	^ reply
		ifNil: [ {#[].
				404} ]
		ifNotNil: [ {reply.
				0} ]
]

{ #category : 'operations' }
CIInventoryReadGateway >> replyToOperation: operation body: body forVerifiedUser: identity [
	| fields reply |
	operation = 112
		ifTrue: [ body isEmpty
				ifFalse: [ ^ {#[].
						400} ].
			reply := inventory openingReplyForVerifiedUser: identity.
			^ self outcomeFor: reply ].
	fields := self
			fieldsFrom: body
			count: (operation = 113 ifTrue: [ 2 ] ifFalse: [ 1 ]).
	fields
		ifNil: [ ^ {#[].
				400} ].
	operation = 113
		ifTrue: [ reply := inventory
					pageFor: fields first
					after: fields second
					forVerifiedUser: identity.
			^ self outcomeFor: reply ].
	operation = 114
		ifTrue: [ reply := inventory itemDetailsFor: fields first forVerifiedUser: identity.
			^ self outcomeFor: reply ].
	^ {#[].
		404}
]
