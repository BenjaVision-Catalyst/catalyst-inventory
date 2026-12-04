"
Inventory saved-set messages for an already verified Users subject.
"
Class {
	#name : 'CIInventorySavedSetGateway',
	#superclass : 'Object',
	#instVars : [
		'inventory'
	],
	#category : 'BVC-Inventory-Runtime',
	#package : 'BVC-Inventory-Runtime'
}

{ #category : 'instance creation' }
CIInventorySavedSetGateway class >> on: service [
	^ self new initializeOn: service
]

{ #category : 'operations' }
CIInventorySavedSetGateway class >> operations [
	^ #(104 105 106 107 108)
]

{ #category : 'initialization' }
CIInventorySavedSetGateway >> initializeOn: service [
	inventory := service.
	^ self
]

{ #category : 'operations' }
CIInventorySavedSetGateway >> renameReplyFor: body owner: identity [
	| identifier nameBytes name |
	(body size between: 37 and: 228)
		ifFalse: [ ^ {#[].
				400} ].
	identifier := body copyFrom: 1 to: 36.
	(self validIdentifierBytes: identifier)
		ifFalse: [ ^ {#[].
				400} ].
	nameBytes := body copyFrom: 37 to: body size.
	name := [ nameBytes utf8Decoded ]
			on: Error
			do: [ :error |
				^ {#[].
					400} ].
	name utf8Encoded = nameBytes
		ifFalse: [ ^ {#[].
				400} ].
	^ self
		replyFor: (inventory
				renameSavedSet: identifier utf8Decoded
				to: name
				forVerifiedUser: identity)
]

{ #category : 'private' }
CIInventorySavedSetGateway >> replyFor: bytes [
	^ bytes
		ifNil: [ {#[].
				422} ]
		ifNotNil: [ {bytes.
				0} ]
]

{ #category : 'operations' }
CIInventorySavedSetGateway >> replyToOperation: operation body: body forVerifiedUser: identity [
	| identifier reply |
	operation = 104
		ifTrue: [ (body size = 1 and: [ #(0 1) includes: body first ])
				ifFalse: [ ^ {#[].
						400} ].
			^ self
				replyFor: (inventory createSavedSetFor: identity outfit: body first = 1) ].
	operation = 108 ifTrue: [ ^ self renameReplyFor: body owner: identity ].
	(#(105 106 107) includes: operation)
		ifFalse: [ ^ {#[].
				404} ].
	(self validIdentifierBytes: body)
		ifFalse: [ ^ {#[].
				400} ].
	identifier := body utf8Decoded.
	reply := operation = 105
			ifTrue: [ inventory equipSavedSet: identifier forVerifiedUser: identity ]
			ifFalse: [ operation = 106
					ifTrue: [ inventory overwriteSavedSet: identifier forVerifiedUser: identity ]
					ifFalse: [ inventory deleteSavedSet: identifier forVerifiedUser: identity ] ].
	^ self replyFor: reply
]

{ #category : 'validation' }
CIInventorySavedSetGateway >> validIdentifierBytes: bytes [
	^ bytes size = 36
		and: [ bytes
				allSatisfy: [ :byte | byte = 45 or: [ (byte between: 48 and: 57) or: [ byte between: 97 and: 102 ] ] ] ]
]
