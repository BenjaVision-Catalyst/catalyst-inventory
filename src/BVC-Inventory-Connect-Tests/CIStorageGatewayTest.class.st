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

{ #category : 'support' }
CIStorageGatewayTest >> checkFinisherBatch: quantity usage: totals [
	| bin store act source count time |
	service starterBuildingStockForVerifiedUser: 'host'.
	bin := #('host' 'world' 'mill').
	store := service instVarNamed: 'readStore'.
	time := 1000.
	act := [:verb :id :expected :amount :deposit |
		store finisherAt: bin request: {verb. 'mill'. id. expected. amount. deposit} player: 'host' time: time ].
	source := 'architect-starter-granite'.
	count := 100.
	self assert: (act valueWithArguments: {'intent'. source. count. 5. true}) isNil.
	#('RefinedGraniteBlock' 'PolishedGraniteBlock') do: [:product |
		| loaded id running ready |
		loaded := act valueWithArguments: {'intent'. source. count. quantity. true}.
		self assert: loaded first count equals: quantity.
		id := loaded first itemIdentifier.
		self assert: (act valueWithArguments: {'activate'. id. quantity. 1. false}) isNil.
		running := act valueWithArguments: {'activate'. id. quantity. quantity. false}.
		self assert: running fourth equals: 12 * quantity.
		self restart.
		store := service instVarNamed: 'readStore'.
		time := time + running fourth.
		self assert: (store finisherAt: bin time: time - 1) second equals: 'running'.
		ready := store finisherAt: bin time: time.
		self assert: ready first definitionIdentifier equals: product.
		self assert: ready first count equals: quantity.
		source := ready first itemIdentifier.
		count := quantity.
		self restart.
		store := service instVarNamed: 'readStore'.
		self assert: (store finisherAt: bin time: time) first itemIdentifier equals: source.
		self assert: (act valueWithArguments: {'intent'. source. count. 1. false}) isNil.
		self assert: (act valueWithArguments: {'intent'. source. count. quantity. false}) isEmpty ].
	self assert: ((store instVarNamed: 'storageByOwner') at: (bin copyWith: #finisherUsage)) equals: totals
]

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
CIStorageGatewayTest >> testBulkBuildingSplitKeepsStarterGrant [
	| reply split stock |
	service starterBuildingStockForVerifiedUser: 'ada'.
	reply := self
			send: 122
			fields: #('architect-starter-sandstone' 1000 640 #())
			as: 'ada'.
	self assert: reply second equals: 0.
	split := (STONJSON fromString: reply first utf8Decoded) first first.
	self
		assert: (self
				send: 122
				fields: {'architect-starter-sandstone'.
						360.
						360.
						{{split.
								640}}}
				as: 'ada') second
		equals: 0.
	self restart.
	stock := STONJSON
			fromString: (service starterBuildingStockForVerifiedUser: 'ada') utf8Decoded.
	self
		assert: (stock detect: [ :row | row first = 'architect-starter-sandstone' ]) last
		equals: 0.
	self assert: (stock detect: [ :row | row first = split ]) last equals: 1000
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
CIStorageGatewayTest >> testEquippedProjectionNeedsFreshGuestTicket [
	| lease ticket request |
	lease := [:host | (STONJSON fromString: (self send: 118 fields: #('world') as: host) first utf8Decoded) third].
	ticket := (self send: 120 fields: #('ada') as: 'grace') first utf8Decoded.
	request := [:host :key | self send: 123 fields: {'handhelds'. 'world'. key. ticket} as: host].
	self assert: (request value: 'eve' value: (lease value: 'eve')) second equals: 403.
	self assert: (request value: 'ada' value: 'expired') second equals: 409.
	self assert: (request value: 'ada' value: (lease value: 'ada')) second equals: 0.
	self assert: (request value: 'ada' value: (lease value: 'ada')) second equals: 403
]

{ #category : 'tests' }
CIStorageGatewayTest >> testFinisherBulk [
	self checkFinisherBatch: 10 usage: #(2100 865 193)
]

{ #category : 'tests' }
CIStorageGatewayTest >> testFinisherMass [
	self checkFinisherBatch: 100 usage: #(20100 8320 1860)
]

{ #category : 'tests' }
CIStorageGatewayTest >> testFinisherQueueCapacity [
	| store bin start |
	service starterBuildingStockForVerifiedUser: 'host'.
	bin := #('host' 'world' 'mill').
	store := service instVarNamed: 'readStore'.
	start := [store finisherAt: bin request: #('activate' 'mill' 'RefineGranite.v2' 0 1 false) player: 'host' time: 1000].
	self assert: (store finisherQueueCapacityAt: bin) equals: 8.
	9 timesRepeat: [self assert: start value notNil].
	self assert: start value isNil.
	self assert: (STONJSON fromString: (service finisherReplyFor: (store finisherAt: bin time: 1001) at: bin) first utf8Decoded) first last second size equals: 8.
	self assert: (store raiseFinisherQueueBonusAt: bin to: 1).
	self deny: (store raiseFinisherQueueBonusAt: bin to: 1).
	self restart.
	store := service instVarNamed: 'readStore'.
	self assert: (store finisherDetailsAt: bin) third equals: 9.
	self assert: (store finisherQueueCapacityAt: #('host' 'world' 'other')) equals: 8.
	self assert: start value notNil.
	self assert: start value isNil.
	self assert: (store finisherDetailsAt: bin) second size equals: 9.
	self assert: ((store allRowsForOwner: 'host') detect: [:i| i itemIdentifier = 'architect-starter-granite']) count equals: 90
]

{ #category : 'tests' }
CIStorageGatewayTest >> testFinisherStockAndOrders [
	| bin store command first queue id |
	service starterBuildingStockForVerifiedUser: 'host'.
	bin := #('host' 'world' 'mill').
	store := service instVarNamed: 'readStore'.
	command := [:verb :item :expected :quantity :deposit |
		store finisherAt: bin request: {verb. 'mill'. item. expected. quantity. deposit} player: 'host' time: 1000 ].
	command valueWithArguments: {'intent'. 'architect-starter-granite'. 100. 1. true}.
	self assert: (command valueWithArguments: {'activate'. 'RefineGranite.v2'. 0. 10. false}) isNil.
	first := command valueWithArguments: {'activate'. 'RefineGranite.v2'. 1. 10. false}.
	self assert: first first count equals: 10.
	self assert: (command valueWithArguments: {'activate'. 'RefineGranite.v2'. 0. 100. false}) isNil.
	command valueWithArguments: {'activate'. 'RefineGranite.v2'. 0. 1. false}.
	command valueWithArguments: {'activate'. 'RefineGranite.v2'. 0. 10. false}.
	queue := (store finisherDetailsAt: bin) second.
	self assert: queue size equals: 2.
	command valueWithArguments: {'activate'. 'first:' , queue last first. 0. 1. false}.
	self restart.
	store := service instVarNamed: 'readStore'.
	self assert: ((store allRowsForOwner: 'host') detect: [:i| i itemIdentifier = 'architect-starter-granite']) count equals: 79.
	id := (store finisherAt: bin time: 1200) first itemIdentifier.
	first := store finisherAt: bin request: {'intent'. 'mill'. id. 10. 10. false} player: 'host' time: 1200.
	self assert: first second equals: 'running'.
	self assert: first first itemIdentifier equals: queue last first.
	self assert: (store finisherDetailsAt: bin) second size equals: 1
]

{ #category : 'tests' }
CIStorageGatewayTest >> testFinisherTwoPasses [
	| lease open root action page id bin first clock |
	open := [ (STONJSON fromString: (self send: 118 fields: #('world') as: 'host') first utf8Decoded) third ].
	lease := open value.
	root := '{"format":7,"devices":{"mill":{"definition":"Finisher","owner":"host","capacity":1,"globalAccess":1,"grants":{}}}}'.
	self assert: (self send: 119 fields: {'world'.lease.0.'12345678123456781234567812345678'.root} as: 'host') second equals: 0.
	service starterBuildingStockForVerifiedUser: 'host'.
	action := [:actor :verb :item :count :deposit |
		| ticket |
		ticket := self send: 123 fields: {verb.'mill'.item.count.1.deposit} as: actor.
		self assert: ticket second equals: 0.
		(self send: 123 fields: {(verb = 'activate' ifTrue: ['start'] ifFalse: ['move']).'world'.lease.'mill'.actor.ticket first utf8Decoded} as: 'host') second ].
	page := [STONJSON fromString: (self send: 123 fields: {'list'.'world'.lease.'mill'} as: 'host') first utf8Decoded].
	bin := #('host' 'world' 'mill').
	clock := [(service instVarNamed: 'readStore') finisherAt: bin time: DateAndTime now asSeconds + 60].
	self assert: (action valueWithArguments: {'host'. 'intent'. 'architect-starter-sandstone'. 1000. true}) equals: 409.
	self assert: (action valueWithArguments: {'host'. 'intent'. 'architect-starter-granite'. 100. true}) equals: 0.
	self assert: page value first sixth equals: 'loaded'.
	id := page value first first.
	self assert: (action valueWithArguments: {'guest'. 'activate'. id. 1. false}) equals: 403.
	self assert: (action valueWithArguments: {'host'. 'activate'. id. 1. false}) equals: 0.
	self assert: (action valueWithArguments: {'host'. 'activate'. id. 1. false}) equals: 409.
	self assert: (action valueWithArguments: {'host'. 'intent'. id. 1. false}) equals: 409.
	self restart.
	lease := open value.
	first := clock value first.
	self assert: first definitionIdentifier equals: 'RefinedGraniteBlock'.
	self assert: page value first first equals: first itemIdentifier.
	self assert: (action valueWithArguments: {'host'. 'activate'. first itemIdentifier. 1. false}) equals: 409.
	self assert: (action valueWithArguments: {'host'. 'intent'. first itemIdentifier. 1. false}) equals: 0.
	self assert: page value isEmpty.
	self assert: (action valueWithArguments: {'host'. 'intent'. first itemIdentifier. 1. true}) equals: 0.
	id := page value first first.
	self assert: (action valueWithArguments: {'host'. 'activate'. id. 1. false}) equals: 0.
	self assert: clock value first definitionIdentifier equals: 'PolishedGraniteBlock'.
	self restart.
	lease := open value.
	id := page value first first.
	self assert: (action valueWithArguments: {'host'. 'intent'. id. 1. false}) equals: 0.
	self assert: (action valueWithArguments: {'host'. 'intent'. id. 1. true}) equals: 409
]

{ #category : 'tests' }
CIStorageGatewayTest >> testManufacturingDefinitions [
	| machine recipe levels |
	machine := STONJSON fromString: (self send: 123 fields: #('machineDefinition' 'Finisher') as: 'guest') first utf8Decoded.
	self assert: (machine at: 'queueCapacity') equals: 8.
	self assert: (machine at: 'operations') equals: #('Refine' 'Polish').
	self assert: (machine at: 'recipes') size equals: 2.
	recipe := CIManufacturingCatalog offer: 'RefineGranite.v2' on: machine.
	levels := recipe at: 'levels'.
	self assert: (levels collect: [:each | each at: 'seconds']) equals: #(12 120 1200).
	self assert: (CIManufacturingCatalog offer: 'RefineGranite.v1' on: machine) isNil.
	self assert: (self send: 123 fields: #('machineDefinition' 'Unknown') as: 'host') second equals: 400.
	self should: [CIManufacturingCatalog machine: 'Test' label: 'Test' operations: #('Polish') queue: 1 recipes: {recipe}] raise: AssertionFailure.
	levels second at: 'output' put: 3.
	self should: [CIManufacturingCatalog validateRecipe: recipe] raise: AssertionFailure
]

{ #category : 'tests' }
CIStorageGatewayTest >> testManufacturingInputRatios [
	"An isolated fixture, not a playable recipe."
	| recipe level inventory storage |
	recipe := CIManufacturingCatalog refineGranite.
	level := CIManufacturingCatalog level: 'Bulk' output: 10 seconds: 60 energy: 70 wear: 5 abrasive: 0
		inputs: #(('Mix' 'Graded mix' 90) ('Binder' 'Binder' 2)).
	(recipe at: 'levels') at: 2 put: level.
	CIManufacturingCatalog validateRecipe: recipe.
	storage := Dictionary newFromPairs: #('Mix' 40 'Binder' 1).
	inventory := Dictionary newFromPairs: #('Mix' 52).
	self assert: (CIManufacturingCatalog allocationFor: level storage: storage inventory: inventory) isNil.
	inventory at: 'Binder' put: 1.
	self assert: (CIManufacturingCatalog allocationFor: level storage: storage inventory: inventory)
		equals: #(('Mix' 40 50) ('Binder' 1 1)).
	(level at: 'inputs') second at: 'id' put: 'Mix'.
	self should: [CIManufacturingCatalog validateRecipe: recipe] raise: AssertionFailure
]

{ #category : 'tests' }
CIStorageGatewayTest >> testRecipeProficiency [
	| progress store bin start result |
	progress := [:user | STONJSON fromString: (self send: 123 fields: #('recipeProgress') as: user) first utf8Decoded].
	service starterBuildingStockForVerifiedUser: 'guest'.
	store := service instVarNamed: 'readStore'.
	bin := #('host' 'world' 'mill').
	start := [:n | store finisherAt: bin request: {'activate'. 'mill'. 'RefineGranite.v2'. 0. n. false} player: 'guest' time: 1000].
	start value: 1.
	start value: 10.
	self assert: (progress value: 'guest') first equals: #('RefineGranite' 0 10 false).
	result := store finisherAt: bin time: 1012.
	self assert: (progress value: 'guest') first equals: #('RefineGranite' 1 10 false).
	store finisherAt: bin request: {'intent'. 'mill'. result first itemIdentifier. 1. 1. false} player: 'host' time: 1012.
	self restart.
	store := service instVarNamed: 'readStore'.
	2 timesRepeat: [store finisherAt: bin time: 1132].
	self restart.
	self assert: (progress value: 'guest') first equals: #('RefineGranite' 11 10 true).
	self assert: (progress value: 'guest') second equals: #('PolishGranite' 0 10 false).
	self assert: (progress value: 'host') first equals: #('RefineGranite' 0 10 false)
]

{ #category : 'tests' }
CIStorageGatewayTest >> testResourceSplitJoinAfterRestart [
	| send reply split |
	service
		replaceReadRows: {CIInventoryResourceStackSummary
					stack: 'a'
					definition: 'Granite'
					name: 'Granite'
					count: 90.
				CIInventoryResourceStackSummary
					stack: 'b'
					definition: 'Granite'
					name: 'Granite'
					count: 97.
				CIInventoryResourceStackSummary
					stack: 'c'
					definition: 'Shale'
					name: 'Shale'
					count: 10}
		forOwner: 'ada'.
	send := [ :fields |
		self
			send: 122
			fields: fields
			as: 'ada' ].
	self assert: (send value: #('a' 90 7)) second equals: 400.
	self
		assert: (self
				send: 122
				fields: #('a' 90 7 #())
				as: 'guest') second
		equals: 409.
	self assert: (send value: #('a' 90 90 #())) second equals: 409.
	reply := send value: #('a' 90 7 #()).
	self assert: reply second equals: 0.
	split := (STONJSON fromString: reply first utf8Decoded) first first.
	self restart.
	self assert: (send value: #('a' 90 7 #())) second equals: 409.
	self
		assert: (send
				value: {split.
						7.
						7.
						#(#('b' 97) #('c' 10))}) second
		equals: 409.
	self
		assert: (send
				value: {split.
						7.
						7.
						#(#('b' 97) #('b' 97))}) second
		equals: 409.
	reply := send
			value: {split.
					7.
					7.
					#(#('b' 97) #('a' 83))}.
	self assert: reply second equals: 0.
	self
		assert: (STONJSON fromString: reply first utf8Decoded)
		equals: #(#('b' 97 3) #('a' 83 4)).
	self restart.
	self
		assert: (send
				value: {split.
						7.
						7.
						#(#('a' 87))}) second
		equals: 409.
	self assert: (send value: #('a' 87 1 #())) second equals: 0
]

{ #category : 'tests' }
CIStorageGatewayTest >> testStackLimitsAndPartialJoin [
	| send reply |
	service
		replaceReadRows: {CIInventoryResourceStackSummary
					stack: 'money'
					definition: 'Credits'
					name: 'Credits'
					count: 2000.
				CIInventoryResourceStackSummary
					stack: 'other'
					definition: 'Credits'
					name: 'Credits'
					count: 2147483640.
				CIInventoryResourceStackSummary
					stack: 'rock'
					definition: 'Granite'
					name: 'Granite'
					count: 100.
				CIInventoryResourceStackSummary
					stack: 'full'
					definition: 'Granite'
					name: 'Granite'
					count: 100}
		forOwner: 'ada'.
	send := [ :fields |
		self
			send: 122
			fields: fields
			as: 'ada' ].
	self assert: (send value: #('rock' 100 2 #(#('full' 100)))) second equals: 409.
	self assert: (send value: #('rock' 100 2 #(#('full' 99)))) second equals: 409.
	self assert: (send value: #('money' 2000 0 #())) second equals: 409.
	reply := send value: #('money' 2000 500 #(#('other' 2147483640))).
	self assert: reply second equals: 0.
	self
		assert: (STONJSON fromString: reply first utf8Decoded)
		equals: #(#('other' 2147483640 7)).
	self restart.
	self assert: (send value: #('money' 1993 500 #())) second equals: 0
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

{ #category : 'tests' }
CIStorageGatewayTest >> testTwoDevicesOnePlacer [
	| lease open root bin deposit ticket |
	open := [ (STONJSON fromString: (self send: 118 fields: #('world') as: 'host') first utf8Decoded) third ].
	lease := open value.
	root := '{"format":7,"devices":{"a":{"owner":"host","capacity":1,"globalAccess":1,"grants":{}},"b":{"owner":"host","capacity":2,"globalAccess":0,"grants":{}}}}'.
	self assert: (self send: 119 fields: {'world'.lease.0.'12345678123456781234567812345678'.root} as: 'host') second equals: 0.
	service replaceReadRows: {CIInventoryResourceStackSummary stack: 'rock' definition: 'Granite' name: 'Granite' count: 100.
		CIInventoryResourceStackSummary stack: 'soil' definition: 'Soil' name: 'Soil' count: 9} forOwner: 'guest'.
	bin := [:id | STONJSON fromString: (self send: 123 fields: {'list'.'world'.lease.id} as: 'host') first utf8Decoded].
	ticket := [:id :item :n | (self send: 123 fields: {'intent'.id.item.n.n.true} as: 'guest') first utf8Decoded].
	deposit := [:id :proof | (self send: 123 fields: {'move'.'world'.lease.id.'guest'.proof} as: 'host') second].
	self assert: (deposit value:'b' value:(ticket value:'a' value:'rock' value:100)) equals: 403.
	self assert: (deposit value:'b' value:(ticket value:'b' value:'rock' value:100)) equals: 403.
	self assert: (deposit value:'a' value:(ticket value:'a' value:'rock' value:100)) equals: 0.
	self assert: (deposit value:'a' value:(ticket value:'a' value:'soil' value:9)) equals: 409.
	self restart.
	lease := open value.
	self assert: (bin value:'a') first fourth equals: 100.
	self assert: (bin value:'b') isEmpty
]
