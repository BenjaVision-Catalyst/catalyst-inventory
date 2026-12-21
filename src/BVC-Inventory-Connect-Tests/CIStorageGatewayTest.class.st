Class {
	#name : 'CIStorageGatewayTest',
	#superclass : 'TestCase',
	#instVars : [
		'file',
		'service',
		'gateway'
	],
	#category : 'BVC-Inventory-Connect-Tests',
	#package : 'BVC-Inventory-Connect-Tests'
}

{ #category : 'running' }
CIStorageGatewayTest >> restart [
	service ifNotNil: [ service stop ].
	service := CGInventoryService new
			installWithConfiguration: (CIInventoryConfiguration new
					inventorySnapshotPath: file fullName;
					yourself).
	service start.
	gateway := CGInventoryGateway on: service
]

{ #category : 'helpers' }
CIStorageGatewayTest >> send: op fields: fields as: owner [
	^ gateway
		replyToOperation: op
		body: (STONJSON toString: fields) utf8Encoded
		forVerifiedUser: owner
]

{ #category : 'running' }
CIStorageGatewayTest >> setUp [
	super setUp.
	file := FileLocator temp / (UUID new asString , '.ston').
	self restart
]

{ #category : 'running' }
CIStorageGatewayTest >> tearDown [
	[ service ifNotNil: [ service stop ].
	file ifNotNil: [ file ensureDelete ] ] ensure: [ super tearDown ]
]

{ #category : 'tests' }
CIStorageGatewayTest >> testCheckpointAfterRestartAndStaleWriter [
	| open save retry |
	service starterBuildingStockForVerifiedUser: 'ada'.
	open := STONJSON
			fromString: (self
					send: 118
					fields: #('world')
					as: 'ada') first utf8Decoded.
	self assert: open first equals: 0.
	save := {'world'.
			open third.
			0.
			'12345678123456781234567812345678'.
			'{"items":[]}'}.
	self
		assert: (self
				send: 119
				fields: save
				as: 'grace') second
		equals: 409.
	self
		assert: (self
				send: 119
				fields: save
				as: 'ada') first utf8Decoded
		equals: '1'.
	self
		assert: (self
				send: 119
				fields: save
				as: 'ada') first utf8Decoded
		equals: '1'.
	retry := save copy.
	retry at: 5 put: 'changed'.
	self
		assert: (self
				send: 119
				fields: retry
				as: 'ada') second
		equals: 409.
	self restart.
	self
		assert: (self
				send: 119
				fields: save
				as: 'ada') second
		equals: 409.
	open := STONJSON
			fromString: (self
					send: 118
					fields: #('world')
					as: 'ada') first utf8Decoded.
	self assert: open first equals: 1.
	self assert: open second equals: save fifth.
	self
		assert: ((CIInventorySnapshotStore at: file) allRowsForOwner: 'ada') size
		equals: 2.
	self
		assert: (STONJSON
				fromString: (self
						send: 118
						fields: #('world')
						as: 'grace') first utf8Decoded) first
		equals: 0.
	save
		at: 2 put: open third;
		at: 4 put: '22345678123456781234567812345678'.
	self
		assert: (self
				send: 119
				fields: save
				as: 'ada') second
		equals: 409
]

{ #category : 'tests' }
CIStorageGatewayTest >> testTicketIsSingleUseAndScopedToHost [
	| ticket |
	ticket := (self
			send: 120
			fields: #('ada')
			as: 'grace') first utf8Decoded.
	self
		assert: (self
				send: 121
				fields: {ticket}
				as: 'eve') second
		equals: 403.
	self
		assert: (self
				send: 121
				fields: {ticket}
				as: 'ada') first utf8Decoded
		equals: 'grace'.
	self
		assert: (self
				send: 121
				fields: {ticket}
				as: 'ada') second
		equals: 403.
	self
		assert: (self
				send: 119
				fields: #()
				as: 'ada') second
		equals: 400
]
