"
Test-only Users proof verifier and Gear Gateway composition for the UE editor equip qualification.
"
Class {
	#name : 'CGEditorEquipGatewayFixture',
	#superclass : 'CUAuthenticatedQuicApplication',
	#classVars : [
		'GearGateway',
		'InventoryService',
		'Proofs'
	],
	#category : 'BVC-Inventory-Connect-Tests',
	#package : 'BVC-Inventory-Connect-Tests'
}

{ #category : 'qualification' }
CGEditorEquipGatewayFixture class >> alternateChestItem [
	| catalog piece row |
	catalog := ThatGameCatalog buildCatalog.
	piece := catalog named: 'Lengmo Vest' among: catalog items.
	row := CIInventoryGearSummary
			item: 'lengmo-owned-2'
			fromDefinition: (CIInventoryItemDefinition
					id: piece identifier asString
					name: piece label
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
CGEditorEquipGatewayFixture class >> modRow [
	| catalog definition |
	catalog := ThatGameCatalog buildCatalog.
	definition := catalog named: 'Armour on Kill' among: catalog items.
	^ (CIInventoryModItemSummary
		item: 'mod-owned-1'
		fromDefinition: (CIInventoryItemDefinition
				id: definition identifier asString
				name: definition label
				icon: nil))
		withCarriedObject: (definition newInstanceAtLevel: 1 tier: CGItemTier standard)
]

{ #category : 'qualification' }
CGEditorEquipGatewayFixture class >> pagedRows [
	| prototypes weapons resources |
	prototypes := self weaponRows.
	weapons := (1 to: 100)
			collect: [ :index |
				| template weapon id |
				template := prototypes
						at: (index <= 90 ifTrue: [ (index - 1) \\ 40 + 1 ] ifFalse: [ index - 50 ]).
				weapon := template carriedObject item.
				id := 'paged-weapon-' , (index + 1000) asString allButFirst.
				(CIInventoryEquipmentSummary
					item: id
					fromDefinition: (CIInventoryItemDefinition
							id: weapon identifier asString
							name: weapon label
							icon: nil)
					metadata: (Dictionary new
							at: #presentationKind put: 'weapon';
							at: #inventoryTypeCount put: 1;
							yourself))
					withCarriedObject: (weapon newInstanceAtLevel: 1 tier: CGItemTier standard) ].
	resources := (1 to: 150)
			collect: [ :index |
				CIInventoryResourceStackSummary
					stack: 'paged-stack-' , (index + 1000) asString allButFirst
					definition: 'Granite'
					name: 'Granite'
					count: index ].
	^ {self starterItem.
		self alternateChestItem.
		self modRow} , weapons , resources
]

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
CGEditorEquipGatewayFixture class >> testArchitectStarterStockAndDebitsSurviveRestart [
	<gtExample>
	<return: #Array>
	| path settings service gateway read spend stock token result |
	path := FileLocator temp
			/ ('inventory-architect-' , UUID new asString , '.ston').
	settings := CIInventoryConfiguration new
			inventorySnapshotPath: path fullName;
			yourself.
	read := [ :owner |
		| reply |
		reply := gateway
				replyToOperation: 116
				body: #[]
				forVerifiedUser: owner.
		self assert: reply second equals: 0.
		STONJSON fromString: reply first utf8Decoded ].
	spend := [ :owner :count :request |
		gateway
			replyToOperation: 117
			body: (STONJSON
					toString: {'architect-starter-sandstone'.
							count.
							request}) utf8Encoded
			forVerifiedUser: owner ].
	service := CGInventoryService new.
	[ service applyConfiguration: settings.
	gateway := CGInventoryGateway on: service.
	stock := read value: 'editor-ada'.
	self assert: (stock collect: #last) asArray equals: #(1000 100).
	self
		assert: (stock collect: #second) asArray
		equals: #('SandstoneBlock' 'GraniteBlock').
	self assert: (read value: 'editor-ada') equals: stock.
	token := String new: 32 withAll: $a.
	self
		assert: (spend
				value: 'editor-grace'
				value: 1000
				value: token) second
		equals: 409.
	result := spend
			value: 'editor-ada'
			value: 1000
			value: token.
	self assert: result second equals: 0.
	self assert: result first utf8Decoded equals: '[999]'.
	self
		assert: (spend
				value: 'editor-ada'
				value: 1000
				value: token) first
		equals: result first.
	self
		assert: (spend
				value: 'editor-ada'
				value: 1000
				value: (String new: 32 withAll: $b)) second
		equals: 409.
	self
		assert: (service
				pageFor: 'resources'
				after: ''
				forVerifiedUser: 'editor-ada') notNil.
	service
		replaceReadRows: {CIInventoryBuildingStackSummary
					stack: 'architect-starter-sandstone'
					definition: 'SandstoneBlock'
					name: 'Sandstone Block'
					count: 1}
		forOwner: 'editor-ada'.
	self
		assert: (spend
				value: 'editor-ada'
				value: 1
				value: token) first utf8Decoded
		equals: '[0]'.
	service stop.
	service := CGInventoryService new.
	service applyConfiguration: settings.
	gateway := CGInventoryGateway on: service.
	stock := read value: 'editor-ada'.
	self assert: (stock collect: #last) asArray equals: #(0 100).
	self
		assert: (spend
				value: 'editor-ada'
				value: 1
				value: token) first utf8Decoded
		equals: '[0]'.
	self
		assert: ((read value: 'editor-grace') collect: #last) asArray
		equals: #(1000 100).
	^ stock asArray ]
		ensure: [ service stop.
			path ensureDelete ]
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
CGEditorEquipGatewayFixture class >> testLargeEquippedInventoryFitsGateway [
	<gtExample>
	<return: #Dictionary>
	| service gateway weapons chest rows opening reply body json cards page detail |
	weapons := self weaponRows.
	chest := self starterItem
			equippedSlotIdentifier: 'Chest';
			yourself.
	weapons first equippedSlotIdentifier: 'MeleeWeapon'.
	weapons second equippedSlotIdentifier: 'LeftHandWeapon'.
	(weapons at: 41) equippedSlotIdentifier: 'RangedWeapon'.
	rows := {chest} , weapons.
	service := CGInventoryService new.
	[ service start.
	service replaceReadRows: rows forOwner: 'large-loadout'.
	opening := service
			openingGraphFor: 'large-loadout'
			rows: rows
			savedSets: Dictionary new.
	self assert: (CGInventoryProfileGraph encodeReply: opening) size > 4080.
	gateway := CGInventoryGateway on: service.
	reply := gateway
			replyToOperation: 112
			body: #[]
			forVerifiedUser: 'large-loadout'.
	self assert: reply second equals: 0.
	body := reply first.
	self assert: (body size between: 1 and: 4080).
	self assert: (body first: 4) utf8Decoded equals: 'ZLIB'.
	json := STONJSON
			fromString: (ZLibReadStream on: (body allButFirst: 8) readStream) upToEnd utf8Decoded.
	cards := (json at: 'objects')
			select: [ :row | (row at: 'description') = 'equipmentCard' ].
	self
		assert: (cards
				anySatisfy: [ :card |
					| fields |
					fields := card at: 'values'.
					((fields at: 'itemIdentifier') at: 'value') = weapons first itemIdentifier
						and: [ fields includesKey: 'weaponModelAsset' ] ]).
	self
		assert: ((json at: 'objects')
				anySatisfy: [ :record | (record at: 'id') = 'large-loadout:inventory:resources' ]).
	page := gateway
			replyToOperation: 113
			body: '["MeleeWeapon",""]' utf8Encoded
			forVerifiedUser: 'large-loadout'.
	self assert: page second equals: 0.
	self assert: (page first size between: 1 and: 4080).
	detail := gateway
			replyToOperation: 114
			body: (STONJSON toString: {weapons first itemIdentifier}) utf8Encoded
			forVerifiedUser: 'large-loadout'.
	self assert: detail second equals: 0.
	self assert: (detail first size between: 1 and: 4080).
	reply := gateway
			replyToOperation: 115
			body: (STONJSON
					toString: {'large-loadout'.
							'MeleeWeapon'.
							weapons third itemIdentifier}) utf8Encoded
			forVerifiedUser: 'large-loadout'.
	self assert: reply second equals: 0.
	self assert: (reply first size between: 1 and: 4080).
	^ json ] ensure: [ service stop ]
]

{ #category : 'qualification' }
CGEditorEquipGatewayFixture class >> testOpeningLoadoutKeepsEquippedAttributePresentation [
	<gtExample>
	<return: #Dictionary>
	| service weapon chest graph cards weaponCard chestCard |
	service := CGInventoryService new.
	[ service start.
	weapon := self weaponRows first.
	chest := self starterItem.
	service
		replaceReadRows: {weapon.
				chest.
				self alternateChestItem}
		forOwner: 'editor-ada'.
	self
		assert: (service
				equipItem: weapon itemIdentifier
				inSlot: 'MeleeWeapon'
				forVerifiedUser: 'editor-ada'
				openingOnly: true) notNil.
	self
		assert: (service
				equipItem: chest itemIdentifier
				inSlot: 'Chest'
				forVerifiedUser: 'editor-ada'
				openingOnly: true) notNil.
	graph := service
			openingGraphFor: 'editor-ada'
			rows: (service
					rowsForVerifiedUser: 'editor-ada'
					offset: 0
					limit: 3)
			savedSets: Dictionary new.
	cards := (graph at: 'objects')
			select: [ :record | (record at: 'description') = 'equipmentCard' ].
	weaponCard := (cards
			detect: [ :record |
				(((record at: 'values') at: 'itemIdentifier') at: 'value')
					= weapon itemIdentifier ]) at: 'values'.
	chestCard := (cards
			detect: [ :record |
				(((record at: 'values') at: 'itemIdentifier') at: 'value')
					= chest itemIdentifier ]) at: 'values'.
	self assert: ((weaponCard at: 'inventoryTypeCount') at: 'value') = '1'.
	self assert: ((chestCard at: 'inventoryTypeCount') at: 'value') = '2'.
	self assert: (weaponCard at: 'offensiveAttributes' ifAbsent: [ nil ]) notNil.
	self assert: (chestCard at: 'defensiveAttributes' ifAbsent: [ nil ]) notNil.
	self assert: (weaponCard at: 'inspector' ifAbsent: [ nil ]) notNil.
	self
		assert: (cards
				noneSatisfy: [ :record | (record at: 'id') includesSubstring: ':ownedEquipment:' ]).
	^ graph ] ensure: [ service stop ]
]

{ #category : 'qualification' }
CGEditorEquipGatewayFixture class >> testOwnedWeaponsAppearInTheirCompatibleSlots [
	<gtExample>
	<return: #Array>
	| service gateway rows profile gear cards commands |
	service := CGInventoryService new.
	[ service start.
	rows := self weaponRows.
	service replaceReadRows: rows forOwner: 'editor-ada'.
	profile := service profileGraphForVerifiedUser: 'editor-ada'.
	gear := (profile at: 'objects')
			detect: [ :node | (node at: 'id') = 'editor-ada:inventory:gear' ].
	cards := (((gear at: 'values') at: 'toolsWeapons') at: 'value')
			collect: [ :ref | (profile at: 'objects') detect: [ :node | (node at: 'id') = (ref at: 'value') ] ].
	self
		assert: (cards
				collect: [ :node | (((node at: 'values') at: 'compatibleEquipment') at: 'value') size ])
				= #(40 40 10).
	self assert: (CGInventoryProfileGraph encodeReply: profile) notNil.
	gateway := CGInventoryGateway on: service.
	commands := [ :subject :slot :item |
		gateway
			replyToOperation: 111
			body: (STONJSON
					toString: {subject.
							slot.
							item}) utf8Encoded
			forVerifiedUser: 'editor-ada' ].
	self
		assert: (commands
				value: 'editor-grace'
				value: 'MeleeWeapon'
				value: 'primary-owned-1') second = 403.
	self
		assert: (commands
				value: 'editor-ada'
				value: 'RangedWeapon'
				value: 'primary-owned-1') second = 422.
	self
		assert: (commands
				value: 'editor-ada'
				value: 'MeleeWeapon'
				value: 'sidearm-owned-1') second = 422.
	self
		assert: (commands
				value: 'editor-ada'
				value: 'MeleeWeapon'
				value: 'primary-owned-1') second = 0.
	self
		assert: (commands
				value: 'editor-ada'
				value: 'RangedWeapon'
				value: 'sidearm-owned-1') second = 0.
	^ {(service
			rowsForVerifiedUser: 'editor-ada'
			offset: 0
			limit: 1) first equippedSlotIdentifier.
		(service
			rowsForVerifiedUser: 'editor-ada'
			offset: 40
			limit: 1) first equippedSlotIdentifier} ] ensure: [ service stop ]
]

{ #category : 'qualification' }
CGEditorEquipGatewayFixture class >> testPlayProfileOffersTheOwnedPointman [
	<gtExample>
	<return: #Dictionary>
	| service graph chest refs choice inspector |
	service := CGInventoryService new.
	[ service start.
	service replaceReadRows: {self starterItem} forOwner: 'editor-ada'.
	graph := service profileGraphForVerifiedUser: 'editor-ada'.
	chest := (graph at: 'objects')
			detect: [ :object | (object at: 'id') = 'editor-ada:inventory:gear:equippedGear:Chest' ].
	refs := ((chest at: 'values') at: 'compatibleEquipment') at: 'value'.
	self assert: refs size = 1.
	choice := (graph at: 'objects')
			detect: [ :object | (object at: 'id') = (refs first at: 'value') ].
	self
		assert: (((choice at: 'values') at: 'itemIdentifier') at: 'value') = 'pointman-owned-1'.
	self
		assert: (((choice at: 'values') at: 'inspectorManufacturer') at: 'value') = 'Gila Guard'.
	inspector := ((choice at: 'values') at: 'inspector') at: 'value'.
	self
		assert: ((graph at: 'objects')
				anySatisfy: [ :object |
					(object at: 'id') = (inspector , ':primary')
						and: [ (object at: 'values') notEmpty ] ]).
	service equipWearableItem: 'pointman-owned-1' forVerifiedUser: 'editor-ada'.
	graph := service profileGraphForVerifiedUser: 'editor-ada'.
	chest := (graph at: 'objects')
			detect: [ :object | (object at: 'id') = 'editor-ada:inventory:gear:equippedGear:pointman-owned-1' ].
	self
		assert: (((chest at: 'values') at: 'displayName') at: 'value') = 'Pointman'.
	self assert: (((chest at: 'values') at: 'inspector') at: 'value') = inspector.
	^ graph ] ensure: [ service stop ]
]

{ #category : 'qualification' }
CGEditorEquipGatewayFixture class >> testSavedGearSetSurvivesRestart [
	<gtExample>
	<return: #String>
	| path settings service gateway row alternate profile inventory gear id renamed stored |
	path := FileLocator temp
			/ ('inventory-gear-sets-' , UUID new asString , '.ston').
	settings := CIInventoryConfiguration new
			inventorySnapshotPath: path fullName;
			yourself.
	service := CGInventoryService new.
	[ service applyConfiguration: settings.
	row := self starterItem.
	alternate := self alternateChestItem.
	service
		replaceReadRows: {row.
				alternate}
		forOwner: 'editor-ada'.
	service equipWearableItem: row itemIdentifier forVerifiedUser: 'editor-ada'.
	gateway := CGInventoryGateway on: service.
	self
		assert: (gateway
				replyToOperation: 104
				body: #[0]
				forVerifiedUser: 'editor-ada') second = 0.
	profile := service profileGraphForVerifiedUser: 'editor-ada'.
	inventory := (profile at: 'objects')
			detect: [ :object | (object at: 'id') = 'editor-ada:inventory:gear' ].
	gear := (((inventory at: 'values') at: 'gearSavedSets') at: 'value') first
			at: 'value'.
	stored := (profile at: 'objects')
			detect: [ :object | (object at: 'id') = gear ].
	id := ((stored at: 'values') at: 'itemIdentifier') at: 'value'.
	self
		assert: (gateway
				replyToOperation: 108
				body: (id , 'Exploration') utf8Encoded
				forVerifiedUser: 'editor-grace') second = 422.
	self
		assert: (gateway
				replyToOperation: 108
				body: (id , 'Exploration') utf8Encoded
				forVerifiedUser: 'editor-ada') second = 0.
	service
		equipWearableItem: alternate itemIdentifier
		forVerifiedUser: 'editor-ada'.
	self
		assert: (gateway
				replyToOperation: 106
				body: id utf8Encoded
				forVerifiedUser: 'editor-ada') second = 0.
	service equipWearableItem: row itemIdentifier forVerifiedUser: 'editor-ada'.
	service stop.
	service := CGInventoryService new.
	service applyConfiguration: settings.
	renamed := ((CIInventorySnapshotStore at: path fullName)
			savedSetsForOwner: 'editor-ada') at: 'gear'.
	self assert: (renamed first at: 'displayName') = 'Exploration'.
	gateway := CGInventoryGateway on: service.
	self
		assert: (gateway
				replyToOperation: 105
				body: id utf8Encoded
				forVerifiedUser: 'editor-ada') second = 0.
	self
		assert: (service
				rowsForVerifiedUser: 'editor-ada'
				offset: 0
				limit: 2) second equippedSlotIdentifier = 'Chest'.
	self
		assert: (gateway
				replyToOperation: 107
				body: id utf8Encoded
				forVerifiedUser: 'editor-ada') second = 0.
	self
		assert: (((CIInventorySnapshotStore at: path fullName) savedSetsForOwner: 'editor-ada')
				at: 'gear') isEmpty.
	^ id ]
		ensure: [ service stop.
			path ensureDelete ]
]

{ #category : 'qualification' }
CGEditorEquipGatewayFixture class >> testSlotEquipReturnsCommittedWearable [
	<gtExample>
	<return: #String>
	| service gateway row response |
	service := CGInventoryService new.
	[ service start.
	row := self starterItem.
	service replaceReadRows: {row} forOwner: 'editor-ada'.
	gateway := CGInventoryGateway on: service.
	response := gateway
			replyToOperation: 111
			body: (STONJSON
					toString: {'editor-ada'.
							'Mask'.
							row itemIdentifier}) utf8Encoded
			forVerifiedUser: 'editor-ada'.
	self assert: response second = 422.
	response := gateway
			replyToOperation: 111
			body: (STONJSON
					toString: {'editor-ada'.
							'Chest'.
							row itemIdentifier}) utf8Encoded
			forVerifiedUser: 'editor-ada'.
	self assert: response second = 0.
	self assert: response first notEmpty.
	^ (service
		rowsForVerifiedUser: 'editor-ada'
		offset: 0
		limit: 1) first equippedSlotIdentifier ] ensure: [ service stop ]
]

{ #category : 'qualification' }
CGEditorEquipGatewayFixture class >> useInventory: inventory [
	InventoryService := inventory.
	GearGateway := inventory ifNotNil: [ CGInventoryGateway on: inventory ]
]

{ #category : 'qualification' }
CGEditorEquipGatewayFixture class >> useProofs: twoStrings [
	Proofs := twoStrings ifNotNil: [ twoStrings collect: #utf8Encoded ]
]

{ #category : 'qualification' }
CGEditorEquipGatewayFixture class >> weaponRows [
	| catalog tier weapons groups |
	catalog := ThatGameCatalog buildCatalog.
	tier := CGItemTier standard.
	weapons := catalog items
			select: [ :item | item isWeapon and: [ item allowsTier: tier ] ].
	groups := {{weapons
					reject: [ :item | #('Pistol' 'Signature Weapon') includes: item type label ].
				40.
				'primary'}.
			{weapons select: [ :item | item type label = 'Pistol' ].
				10.
				'sidearm'}}.
	^ groups
		flatCollect: [ :group |
			(group first first: group second)
				withIndexCollect: [ :weapon :index |
					| definition row |
					definition := CIInventoryItemDefinition
							id: weapon identifier asString
							name: weapon label
							icon: nil.
					row := CIInventoryEquipmentSummary
							item: group third , '-owned-' , index asString
							fromDefinition: definition
							metadata: (Dictionary new
									at: #presentationKind put: 'weapon';
									at: #inventoryTypeCount put: 1;
									yourself).
					row withCarriedObject: (weapon newInstanceAtLevel: 1 tier: tier) ] ]
]

{ #category : 'authentication' }
CGEditorEquipGatewayFixture >> authenticationOperation [
	^ 101
]

{ #category : 'execution' }
CGEditorEquipGatewayFixture >> execute: request asVerifiedUser: identity using: producer [
	| reply bytes |
	GearGateway ifNil: [ ^ self replyWith: #[] status: 503 ].
	request operation = 103
		ifTrue: [ request body isEmpty ifFalse: [ ^ self replyWith: #[] status: 400 ].
			bytes := CGInventoryProfileGraph
					encodeReply: (InventoryService profileGraphForVerifiedUser: identity).
			^ bytes
				ifNil: [ self replyWith: #[] status: 422 ]
				ifNotNil: [ self replyWith: bytes status: 0 ] ].
	reply := GearGateway
			replyToOperation: request operation
			body: request body
			forVerifiedUser: identity.
	^ self replyWith: reply first status: reply second
]

{ #category : 'authentication' }
CGEditorEquipGatewayFixture >> verifiedUserForProof: proof connection: connection [
	| available |
	available := Proofs
			ifNil: [ #('fixture-ada' 'fixture-grace') collect: #utf8Encoded ].
	proof = available first
		ifTrue: [ ^ CUUser new
				userIdentifier: 'editor-ada';
				yourself ].
	proof = available second
		ifTrue: [ ^ CUUser new
				userIdentifier: 'editor-grace';
				yourself ].
	^ nil
]
