Class {
	#name : 'CIInventoryReadStoreTest',
	#superclass : 'TestCase',
	#instVars : [
		'store'
	],
	#category : 'BVC-Inventory-Tests',
	#package : 'BVC-Inventory-Tests'
}

{ #category : 'running' }
CIInventoryReadStoreTest >> setUp [
	super setUp.
	store := CIInventoryReadStore new
]

{ #category : 'tests' }
CIInventoryReadStoreTest >> testApplyingGearSetPreservesMissingSourcesAndEquipsTheRest [
	| saved current source available displaced forbidden result makeWeapon |
	makeWeapon := [ :id :slot |
		CIInventoryEquipmentSummary
			item: id
			fromDefinition: (CIInventoryItemDefinition
					id: id
					name: id
					icon: nil)
			metadata: (Dictionary new
					at: #presentationKind put: 'weapon';
					at: #inventoryTypeCount put: 1;
					at: #equippedSlotIdentifier put: slot;
					yourself) ].
	current := makeWeapon value: 'current' value: 'MeleeWeapon'.
	source := makeWeapon value: 'target' value: 'LeftHandWeapon'.
	available := makeWeapon value: 'available' value: nil.
	displaced := makeWeapon value: 'displaced' value: 'RangedWeapon'.
	forbidden := makeWeapon value: 'forbidden' value: nil.
	forbidden availableEquipmentSlotIdentifiers: #('LeftHandWeapon').
	store
		replaceRows: {current.
				source.
				available.
				displaced.
				forbidden}
		forOwner: 'owner'.
	saved := #(#('MeleeWeapon' 'target') #('LeftHandWeapon' 'missing') #('RangedWeapon' 'available') #('OtherSlot' 'forbidden')).
	result := store
			rowsAfterEquipping: saved
			forOwner: 'owner'
			outfit: false.
	self
		assert: (result collect: #equippedSlotIdentifier) asArray
		equals: #('MeleeWeapon' 'LeftHandWeapon' 'RangedWeapon' nil nil).
	self assert: available equippedSlotIdentifier isNil.
	self assert: displaced equippedSlotIdentifier equals: 'RangedWeapon'.
	self
		assertEmpty: (store
				rowsAfterEquipping: saved
				forOwner: 'other'
				outfit: false)
]

{ #category : 'tests' }
CIInventoryReadStoreTest >> testApplyingOutfitSwapsItemsAndKeepsUnlistedSlots [
	| first second cap result makeApparel |
	makeApparel := [ :id :slot |
		(CIInventoryApparelItemSummary
			item: id
			fromDefinition: (CIInventoryItemDefinition
					id: id
					name: id
					icon: nil))
			equippedApparelSlotIdentifier: slot;
			yourself ].
	first := makeApparel value: 'first' value: 'Mask'.
	second := makeApparel value: 'second' value: 'Neck'.
	cap := makeApparel value: 'cap' value: 'Hat'.
	store
		replaceRows: {first.
				second.
				cap}
		forOwner: 'owner'.
	result := store
			rowsAfterEquipping: #(#('Mask' 'second') #('Neck' 'first') #('Shoes' 'missing'))
			forOwner: 'owner'
			outfit: true.
	self
		assert: (result collect: #equippedApparelSlotIdentifier)
		equals: #('Neck' 'Mask' 'Hat').
	self assert: first equippedApparelSlotIdentifier equals: 'Mask'.
	self assert: second equippedApparelSlotIdentifier equals: 'Neck'
]

{ #category : 'tests' }
CIInventoryReadStoreTest >> testChestMovesPreserveInventoryAcrossRestart [
	| path chest pack cap item bin result block equipment |
	path := FileLocator temp asFileReference / UUID new asString.
	[ chest := {'host'. 'world'. 'kit'}.
	pack := CIInventorySnapshotStore at: path fullName.
	cap := (CIInventoryApparelItemSummary item: 'hat' fromDefinition: (CIInventoryItemDefinition id: 'hat' name: 'Hat' icon: nil))
		equippedApparelSlotIdentifier: 'Hat'; yourself.
	item := CIInventoryResourceStackSummary stack: 'rock' definition: 'Granite' name: 'Granite' count: 8.
	block := CIInventoryBuildingStackSummary stack: 'starter' definition: 'SandstoneBlock' name: 'Sandstone' count: 1000.
	equipment := (CIInventoryEquipmentSummary item: 'vest' fromDefinition: (CIInventoryItemDefinition id: 'vest' name: 'Vest' icon: nil)
		metadata: (Dictionary new at:#presentationKind put:'gear'; at:#inventoryTypeCount put:1; yourself)) equippedSlotIdentifier: 'Chest'; yourself.
	pack replaceRows: {cap. item. block. equipment} forOwner: 'owner'.
	self assert: (pack moveChestItem: 'rock' expected: 9 amount: 3 depositing: true player: 'owner' key: chest capacity: 4) isNil.
	#('hat' 'vest' 'starter' 'rock') with: #(1 1 1000 8) do: [ :id :n |
		bin := pack moveChestItem: id expected: n amount: (id = 'rock' ifTrue: [3] ifFalse: [n]) depositing: true player: 'owner' key: chest capacity: 4 ].
	self assert: bin size equals: 4.
	bin := pack moveChestItem: 'rock' expected: 5 amount: 1 depositing: true player: 'owner' key: chest capacity: 4.
	pack := CIInventorySnapshotStore at: path fullName.
	bin := pack chestRowsAt: chest.
	self assert: bin first equippedApparelSlotIdentifier isNil.
	self deny: bin second isEquippedEquipment.
	self assert: bin third count equals: 1000.
	self assert: bin fourth count equals: 4.
	self assert: (pack allRowsForOwner: 'owner') first count equals: 4.
	result := pack moveChestItem: 'vest' expected: 1 amount: 1 depositing: false player: 'guest' key: chest capacity: 4.
	self assert: result size equals: 3.
	self assert: ((CIInventorySnapshotStore at: path fullName) allRowsForOwner: 'guest') first itemIdentifier equals: 'vest'
	] ensure: [path ensureDelete]
]

{ #category : 'tests' }
CIInventoryReadStoreTest >> testChestStacksFillInDestinationOrder [
	| path store key make move rows |
	path := FileLocator temp asFileReference / UUID new asString.
	[ store := CIInventorySnapshotStore at: path fullName.
	key := #('host' 'world' 'chest').
	make := [ :id :n | CIInventoryResourceStackSummary stack: id definition: 'Granite' name: 'Granite' count: n ].
	store replaceRows: {make value: 'a' value: 97. make value: 'b' value: 12} forOwner: 'player'.
	move := [ :id :n :capacity | store moveChestItem: id expected: n amount: n depositing: true player: 'player' key: key capacity: capacity ].
	move value: 'a' value: 97 value: 1.
	rows := move value: 'b' value: 12 value: 1.
	self assert: rows first count equals: 100.
	store := CIInventorySnapshotStore at: path fullName.
	self assert: (move value: 'b' value: 9 value: 1) isNil.
	self assert: (store chestRowsAt: key) first count equals: 100.
	self assert: (store allRowsForOwner: 'player') first count equals: 9.
	rows := move value: 'b' value: 9 value: 2.
	self assert: (rows collect: #count) equals: #(100 9).
	self assert: rows first itemIdentifier equals: 'a'.
	store replaceRows: {make value: 'c' value: 60. make value: 'b' value: 99. make value: 'd' value: 90} forOwner: 'other'.
	store moveChestItem: 'a' expected: 100 amount: 100 depositing: false player: 'other' key: key capacity: 2.
	store := CIInventorySnapshotStore at: path fullName.
	self assert: ((store allRowsForOwner: 'other') asArray collect: #count) equals: #(100 100 100 49).
	self assert: (store chestRowsAt: key) first count equals: 9
	] ensure: [path ensureDelete]
]

{ #category : 'tests' }
CIInventoryReadStoreTest >> testDeviceMigrationKeepsPlacedAndUnspentKits [
	| path store device old world data |
	path := FileLocator temp asFileReference / UUID new asString.
	[ store := CIInventorySnapshotStore at: path fullName.
	device := 'FirstPlanet/Workshop/FirstPlanet'.
	old := '{"format":6,"accessFormat":5,"capacity":4,"players":{"a":{"kit":"x","chest":{"globalAccess":1,"grants":{"b":2}}},"b":{"kit":"y"}}}'.
	store saveStorage: old for: device ownedBy: 'a' expected: 0 request: 'old'.
	world := store worldFor: device ownedBy: 'a'.
	data := STONJSON fromString: world second.
	self assert: (data at:'format') equals: 7.
	self assert: (((data at:'devices') at:'x') at:'owner') equals: 'a'.
	self assert: ((((data at:'devices') at:'x') at:'grants') at:'b') equals: 2.
	self assert: (((data at:'players') at:'a') at:'kits') isEmpty.
	self assert: (((data at:'players') at:'b') at:'kits') first first equals: 'y'.
	store := CIInventorySnapshotStore at: path fullName.
	self assert: (store worldFor: device ownedBy: 'a') equals: world
	] ensure: [path ensureDelete]
]

{ #category : 'tests' }
CIInventoryReadStoreTest >> testInvalidBoundsAndMissingOwnerRefuse [
	self
		should: [ store
				rowsForOwner: nil
				offset: 0
				limit: 1 ]
		raise: Error.
	self
		should: [ store
				rowsForOwner: 'user-a'
				offset: -1
				limit: 1 ]
		raise: Error.
	self
		should: [ store
				rowsForOwner: 'user-a'
				offset: 0
				limit: 33 ]
		raise: Error
]

{ #category : 'tests' }
CIInventoryReadStoreTest >> testMinedPickupIsAtomicAcrossRestart [
	| path store collect rows |
	path := FileLocator temp asFileReference / UUID new asString.
	[ store := CIInventorySnapshotStore at: path fullName.
	store replaceRows: {CIInventoryResourceStackSummary stack: 'one' definition: 'Sand' name: 'Sand' count: 99} forOwner: 'guest'.
	store saveStorage: '{"players":{"guest":{}},"loose":{"a":["Sand",[],"Alluvium",1],"b":["Sand",[],"Alluvium",1],"c":["GraniteBlock",[],"StrongRock",1]}}' for: 'world' ownedBy: 'host' expected: 0 request: 'save'.
	collect := [:ids :user :rev | store collectMiningDrops: ids for: user device: 'world' ownedBy: 'host' expected: rev].
	self assert: (collect value: #('a' 'a') value: 'guest' value: 1) isNil.
	self assert: (collect value: #('a' 'c') value: 'guest' value: 1) isNil.
	self assert: (collect value: #('a') value: 'unknown' value: 1) isNil.
	self assert: (collect value: #('a' 'b') value: 'guest' value: 1) equals: 2.
	store := CIInventorySnapshotStore at: path fullName.
	self assert: (collect value: #('a' 'b') value: 'guest' value: 1) equals: 2.
	self assert: (collect value: #('a') value: 'guest' value: 2) isNil.
	rows := store allRowsForOwner: 'guest'.
	self assert: (rows asArray collect: #count) equals: #(100 1).
	self assert: (collect value: #('c') value: 'guest' value: 2) equals: 3
	] ensure: [path ensureDelete]
]

{ #category : 'tests' }
CIInventoryReadStoreTest >> testMiningCatalogueAcrossRestart [
	| path store products loose expected rows |
	products := CIInventoryProfileGraph miningResources.
	self assert: products size >= 40.
	self assert: (products collect: #first) asSet size equals: products size.
	self assert: (products count: [:p | p third = #building]) >= 6.
	path := FileLocator temp asFileReference / UUID new asString.
	[ store := CIInventorySnapshotStore at: path fullName.
	loose := Dictionary new.
	products do: [:p | loose at: p first put: {p first. {1}. 'SharedArt'. 1} ].
	loose at: 'invalid' put: #('StrongRock' #() 'StrongRock' 1).
	store saveStorage: (STONJSON toString: (Dictionary new
		at: 'players' put: (Dictionary new at: 'guest' put: Dictionary new; yourself);
		at: 'loose' put: loose; yourself))
		for: 'world' ownedBy: 'host' expected: 0 request: 'save'.
	self assert: (store collectMiningDrops: #('invalid') for: 'guest' device: 'world' ownedBy: 'host' expected: 1) isNil.
	expected := 1.
	products do: [:p |
		self assert: (store collectMiningDrops: {p first} for: 'guest' device: 'world' ownedBy: 'host' expected: expected) equals: expected + 1.
		expected := expected + 1].
	store := CIInventorySnapshotStore at: path fullName.
	rows := store allRowsForOwner: 'guest'.
	self assert: rows size equals: products size.
	products do: [:p | | row |
		row := rows detect: [:each | each definitionIdentifier = p first].
		self assert: row count equals: 1.
		self assert: row displayName equals: p second.
		self assert: (CIInventoryProfileGraph resourceGroupFor: row) equals: p third asString.
		self assert: (row isKindOf: CIInventoryBuildingStackSummary) equals: (p third = #building)]
	] ensure: [path ensureDelete]
]

{ #category : 'tests' }
CIInventoryReadStoreTest >> testOwnersSeeTheirOwnRows [
	| boots coat |
	boots := CIInventoryItemSummary
			item: 'one'
			definition: 'boots'
			name: 'Boots'.
	coat := CIInventoryItemSummary
			item: 'two'
			definition: 'coat'
			name: 'Coat'.
	store replaceRows: {boots} forOwner: 'user-a'.
	store replaceRows: {coat} forOwner: 'user-b'.
	self
		assert: (store
				rowsForOwner: 'user-a'
				offset: 0
				limit: 32)
		equals: {boots}.
	self
		assert: (store
				rowsForOwner: 'user-b'
				offset: 0
				limit: 32)
		equals: {coat}.
	self
		assertEmpty: (store
				rowsForOwner: 'unknown'
				offset: 0
				limit: 32)
]

{ #category : 'tests' }
CIInventoryReadStoreTest >> testPageDoesNotExposeBackingCollection [
	| first second rows page |
	first := CIInventoryItemSummary
			item: 'one'
			definition: 'boots'
			name: 'Boots'.
	second := CIInventoryItemSummary
			item: 'two'
			definition: 'coat'
			name: 'Coat'.
	rows := {first.
			second}.
	store replaceRows: rows forOwner: 'user-a'.
	rows at: 2 put: first.
	page := store
			rowsForOwner: 'user-a'
			offset: 1
			limit: 1.
	self assert: page equals: {second}.
	page at: 1 put: first.
	self
		assert: (store
				rowsForOwner: 'user-a'
				offset: 1
				limit: 1)
		equals: {second}.
	self
		assertEmpty: (store
				rowsForOwner: 'user-a'
				offset: 2
				limit: 1)
]

{ #category : 'tests' }
CIInventoryReadStoreTest >> testSavedSetsCaptureOnlyEquippedSlotsForTheirOwnerAndKind [
	| weapon vest gizmo unequipped shoes owned clothes supplies makeEquipment |
	makeEquipment := [ :id :kind :slot |
		CIInventoryEquipmentSummary
			item: id
			fromDefinition: (CIInventoryItemDefinition
					id: id
					name: id
					icon: nil)
			metadata: (Dictionary new
					at: #presentationKind put: kind;
					at: #inventoryTypeCount put: 1;
					at: #equippedSlotIdentifier put: slot;
					yourself) ].
	weapon := makeEquipment
			value: 'rifle'
			value: 'weapon'
			value: 'RangedWeapon'.
	vest := makeEquipment
			value: 'vest'
			value: 'gear'
			value: 'Chest'.
	gizmo := makeEquipment
			value: 'gadget'
			value: 'gadget'
			value: 'GadgetLeft'.
	unequipped := makeEquipment
			value: 'spare'
			value: 'weapon'
			value: nil.
	shoes := CIInventoryApparelItemSummary
			item: 'shoes'
			fromDefinition: (CIInventoryItemDefinition
					id: 'boots'
					name: 'Boots'
					icon: nil).
	shoes equippedApparelSlotIdentifier: 'Shoes'.
	clothes := CIInventoryApparelItemSummary
			item: 'spare-shirt'
			fromDefinition: (CIInventoryItemDefinition
					id: 'shirt'
					name: 'Shirt'
					icon: nil).
	supplies := (1 to: 32)
			collect: [ :number |
				CIInventoryItemSummary
					item: 'supply' , number asString
					definition: 'supply'
					name: 'Supply' ].
	owned := supplies
			, {weapon.
					vest.
					gizmo.
					unequipped.
					shoes.
					clothes}.
	store replaceRows: owned forOwner: 'user-a'.
	store
		replaceRows: {unequipped.
				clothes}
		forOwner: 'user-b'.
	self
		assert: (store equippedSlotsForOwner: 'user-a' outfit: false)
		equals: #(#('RangedWeapon' 'rifle') #('Chest' 'vest') #('GadgetLeft' 'gadget')).
	self
		assert: (store equippedSlotsForOwner: 'user-a' outfit: true)
		equals: #(#('Shoes' 'shoes')).
	self assertEmpty: (store equippedSlotsForOwner: 'user-b' outfit: false).
	self assertEmpty: (store equippedSlotsForOwner: 'user-b' outfit: true)
]

{ #category : 'tests' }
CIInventoryReadStoreTest >> testWorldUpgradeAndDropCollection [
	| path store world owner device rows kit before |
	path := FileLocator temp asFileReference / UUID new asString.
	[ store := CIInventorySnapshotStore at: path fullName.
	owner := 'host'.
	device := 'FirstPlanet/Workshop/FirstPlanet'.
	kit := {owner. device. 'kit'}.
	before := '{"format":5,"capacity":4,"players":{"host":{"kit":"kit","items":[],"requests":[],"chest":{"items":[{"type":"CIResourceGranite","id":"old","count":19}]}}},"items":[]}'.
	store saveStorage: before for: device ownedBy: owner expected: 0 request: 'migrate'.
	world := store worldFor: device ownedBy: owner.
	self assert: world first equals: 2.
	self deny: (world second includesSubstring: '"items"').
	store := CIInventorySnapshotStore at: path fullName.
	self assert: (store worldFor: device ownedBy: owner) equals: world.
	self assert: (store chestRowsAt: kit) size equals: 1.
	rows := store moveChestItem: 'old' expected: 19 amount: 19 depositing: false player: (kit copyWith: 'pickup') key: kit capacity: 4.
	self assert: rows isEmpty.
	self assert: (store allRowsForOwner: owner) isEmpty.
	rows := store moveChestItem: 'old' expected: 19 amount: 19 depositing: false player: owner key: (kit copyWith: 'pickup') capacity: 1.
	self assert: rows isEmpty.
	self assert: (store allRowsForOwner: owner) first count equals: 19
	] ensure: [path ensureDelete]
]
