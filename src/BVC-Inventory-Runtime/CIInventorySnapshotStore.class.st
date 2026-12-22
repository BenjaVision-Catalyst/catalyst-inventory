Class {
	#name : 'CIInventorySnapshotStore',
	#superclass : 'CIInventoryReadStore',
	#instVars : [
		'snapshotFile',
		'storageByOwner'
	],
	#category : 'BVC-Inventory-Runtime',
	#package : 'BVC-Inventory-Runtime'
}

{ #category : 'instance creation' }
CIInventorySnapshotStore class >> at: aPath [
	^ self new openSnapshotAt: aPath
]

{ #category : 'storage' }
CIInventorySnapshotStore >> addChestStack: stack to: rows capacity: capacity [
	"Use the same order as the destination grid. Only mutate the candidate collection."
	| indexes remaining limit |
	remaining := stack count.
	limit := stack stackLimit.
	limit > 0 ifFalse: [ ^ false ].
	indexes := (1 to: rows size) asArray.
	capacity ifNil: [
		indexes sort: [:a :b | (rows at: a) itemIdentifier < (rows at: b) itemIdentifier ] ].
	indexes do: [ :i |
		| target units |
		target := rows at: i.
		(target class = stack class and: [ target definitionIdentifier = stack definitionIdentifier ]) ifTrue: [
			units := remaining min: limit - target count.
			units > 0 ifTrue: [
				rows at: i put: (target copy initializeCount: target count + units).
				remaining := remaining - units.
				remaining = 0 ifTrue: [ ^ true ] ] ] ].
	[ remaining > 0 ] whileTrue: [
		| next units |
		(capacity notNil and: [ rows size >= capacity ]) ifTrue: [ ^ false ].
		units := remaining min: limit.
		next := remaining = stack count
			ifTrue: [ stack copy initializeCount: units ]
			ifFalse: [ stack class stack: UUID new asString definition: stack definitionIdentifier name: stack displayName count: units ].
		rows add: next.
		remaining := remaining - units ].
	^ true
]

{ #category : 'manufacturing' }
CIInventorySnapshotStore >> advanceFinisherAt: key time: now [
	"An empty tray releases the next prepaid order. Recover between unload and promotion on first read."
	| queue feed |
	queue := self chestRowsAt: (key copyWith: #orders).
	queue notEmpty ifTrue: [
		^ self saveAfter: [
			storageByOwner at: (key copyWith: #orders) put: queue allButFirst.
			self startFinisher: queue first at: key time: now ] ].
	feed := self chestRowsAt: (key copyWith: #feed).
	feed notEmpty ifTrue: [
		self saveAfter: [
			storageByOwner removeKey: (key copyWith: #feed).
			storageByOwner at: key put: feed ] ]
]

{ #category : 'storage' }
CIInventorySnapshotStore >> chestRowsAt: key [
	"Device contents share the same atomic snapshot as player rows. Three-part keys are distinct from world checkpoints."
	^ storageByOwner ifNil: [ #() ] ifNotNil: [ (storageByOwner at: key ifAbsent: [ #() ]) copy ]
]

{ #category : 'storage' }
CIInventorySnapshotStore >> collectMiningDrops: ids for: player device: device ownedBy: owner expected: version [
	"Consume persisted units and credit their collector in the same snapshot."
	| checkpoint root loose definition pack stack request |
	checkpoint := self storageFor: device ownedBy: owner.
	request := {'mining'. player. version. ids}.
	checkpoint third = request ifTrue: [ ^ checkpoint first ].
	(checkpoint first = version and: [version > 0]) ifFalse: [ ^ nil ].
	root := STONJSON fromString: checkpoint second.
	((root at: 'players') includesKey: player) ifFalse: [ ^ nil ].
	loose := root at: 'loose' ifAbsent: [ ^ nil ].
	ids do: [ :id | | row |
		row := loose removeKey: id ifAbsent: [ ^ nil ].
		definition ifNil: [ definition := row first ].
		definition = row first ifFalse: [ ^ nil ] ].
	(#('StrongRock' 'MixedRock' 'WeakRock' 'Rock' 'Scree' 'Soil' 'Alluvium' 'VolcanicAsh') includes: definition) ifFalse: [ ^ nil ].
	pack := (self allRowsForOwner: player) asOrderedCollection.
	stack := CIInventoryResourceStackSummary stack: UUID new asString definition: definition name: definition count: ids size.
	(self addChestStack: stack to: pack capacity: nil) ifFalse: [ ^ nil ].
	self saveAfter: [
		super replaceRows: pack asArray forOwner: player.
		storageByOwner at: {owner. device} put: {version + 1. STONJSON toString: root. request} ].
	^ version + 1
]

{ #category : 'manufacturing' }
CIInventorySnapshotStore >> creditRecipe: version outputs: quantity to: player [
	"Only inside the settlement snapshot, never on collection or replay."
	| key |
	key := {#recipeOutputs. player. (version copyUpTo: $.)}.
	storageByOwner at: key put: (storageByOwner at: key ifAbsent: [0]) + quantity
]

{ #category : 'manufacturing' }
CIInventorySnapshotStore >> finisherAt: key request: request player: player time: now [
	| state item recipe amount level |
	state := self finisherAt: key time: now.
	amount := request fifth.
	amount isInteger ifFalse: [ ^ nil ].
	request first = 'activate' ifTrue: [
		((request third beginsWith: 'first:') or: [request third endsWith: '.v2']) ifTrue: [
			^ self finisherOrderAt: key request: request player: player state: state time: now ].
		(request sixth or: [state isEmpty or: [state second ~= 'loaded']]) ifTrue: [ ^ nil ].
		item := state first.
		(item itemIdentifier = request third and: [item count = request fourth and: [amount = item count]]) ifFalse: [ ^ nil ].
		recipe := self finisherRecipeFor: item definitionIdentifier.
		level := state fifth.
		self saveAfter: [
			storageByOwner at: (key copyWith: #finisher) put:
				{item itemIdentifier. now + level fourth. recipe first. recipe second. recipe third. level. player} ].
		^ self finisherAt: key time: now ].
	request first = 'intent' ifFalse: [ ^ nil ].
	request sixth
		ifTrue: [
			state isEmpty ifFalse: [ ^ nil ].
			item := (self allRowsForOwner: player) detect: [:row | row itemIdentifier = request third] ifNone: [ ^ nil ].
			((item isKindOf: CIInventoryBuildingStackSummary) and: [amount <= item stackLimit]) ifFalse: [ ^ nil ].
			recipe := self finisherRecipeFor: item definitionIdentifier.
			level := self resourceLevelFor: recipe input: amount.
			level ifNil: [ ^ nil ].
			(CIInventoryBuildingStackSummary stack: 'capacity' definition: recipe second name: recipe third count: 1) stackLimit < level second ifTrue: [ ^ nil ] ]
		ifFalse: [ (state isEmpty or: [state second = 'running' or: [amount ~= state first count]]) ifTrue: [ ^ nil ] ].
	(self moveChestItem: request third expected: request fourth amount: amount depositing: request sixth
		player: player key: key capacity: 1) ifNil: [ ^ nil ].
	^ self finisherAt: key time: now
]

{ #category : 'manufacturing' }
CIInventorySnapshotStore >> finisherAt: key time: now [
	"Settle product and usage together under the service lock. Pre-level jobs have no usage quote."
	| bin jobKey job input recipe output level usageKey usage |
	bin := self chestRowsAt: key.
	bin isEmpty ifTrue: [
		self advanceFinisherAt: key time: now.
		bin := self chestRowsAt: key.
		bin isEmpty ifTrue: [ ^ #() ] ].
	input := bin first.
	jobKey := key copyWith: #finisher.
	job := storageByOwner at: jobKey ifAbsent: [nil].
	job ifNil: [
		recipe := self finisherRecipeFor: input definitionIdentifier.
		level := self resourceLevelFor: recipe input: input count.
		level ifNil: [ ^ {input. 'stock'. recipe first. 0. #('Stock' 0 0 0 0 0 0)} ].
		^ {input. 'loaded'. recipe first. level fourth. level} ].
	job first = input itemIdentifier ifFalse: [self error: 'Finisher workpiece mismatch'].
	level := job size >= 6 ifTrue: [job sixth] ifFalse: [#('Single' 1 1 12 0 0 0)].
	job second > now ifTrue: [ ^ {input. 'running'. job third. job second - now. level} ].
	job second = 0 ifTrue: [ ^ {input. 'ready'. job third. 0. level} ].
	output := CIInventoryBuildingStackSummary stack: UUID new asString definition: job fourth name: job fifth count: level second.
	usageKey := key copyWith: #finisherUsage.
	usage := storageByOwner at: usageKey ifAbsent: [#(0 0 0)].
	self saveAfter: [
		storageByOwner at: key put: {output}.
		(job size >= 7 and: [job seventh notNil]) ifTrue: [
			self creditRecipe: job third outputs: level second to: job seventh ].
		storageByOwner at: usageKey put: (usage with: (level copyFrom: 5 to: 7) collect: [:total :cost | total + cost]).
		storageByOwner at: jobKey put: {output itemIdentifier. 0. job third. job fourth. job fifth. level} ].
	^ {output. 'ready'. job third. 0. level}
]

{ #category : 'manufacturing' }
CIInventorySnapshotStore >> finisherDetailsAt: key [
	| feed queue |
	feed := self chestRowsAt: (key copyWith: #feed).
	queue := self chestRowsAt: (key copyWith: #orders).
	^ {feed isEmpty ifTrue: [#()] ifFalse: [{feed first definitionIdentifier. feed first count}].
		queue collect: [:order | {order first itemIdentifier. order second. order fifth copy}].
		self finisherQueueCapacityAt: key}
]

{ #category : 'manufacturing' }
CIInventorySnapshotStore >> finisherOrderAt: key request: request player: player state: state time: now [
	"Reserve whole inputs once. The tray may contain a job or stock, never both."
	| definition recipe level busy feed queue required pack reserve order amount |
	request sixth ifTrue: [ ^ nil ].
	queue := self chestRowsAt: (key copyWith: #orders).
	(request third beginsWith: 'first:') ifTrue: [
		| selected |
		selected := queue detect: [:each | each first itemIdentifier = (request third allButFirst: 6)] ifNone: [ ^ nil ].
		self saveAfter: [storageByOwner at: (key copyWith: #orders) put: {selected} , (queue copyWithout: selected)].
		^ state ].
	definition := #('GraniteBlock' 'RefinedGraniteBlock') detect: [:id |
		(self finisherRecipeFor: id) first = request third] ifNone: [ ^ nil ].
	recipe := self finisherRecipeFor: definition.
	level := recipe fourth detect: [:each | each second = request fifth] ifNone: [ ^ nil ].
	busy := state notEmpty and: [(#('stock' 'loaded') includes: state second) not].
	queue size >= (self finisherQueueCapacityAt: key) ifTrue: [ ^ nil ].
	feed := busy ifTrue: [self chestRowsAt: (key copyWith: #feed)] ifFalse: [self chestRowsAt: key].
	amount := (feed notEmpty and: [feed first definitionIdentifier = definition]) ifTrue: [feed first count min: level third] ifFalse: [0].
	amount = request fourth ifFalse: [ ^ nil ].
	required := level third - amount.
	pack := (self allRowsForOwner: player) collect: [:row |
		(required > 0 and: [(row isKindOf: CIInventoryBuildingStackSummary) and: [row definitionIdentifier = definition]])
			ifTrue: [ | take |
				take := required min: row count.
				required := required - take.
				row copy initializeCount: row count - take ]
			ifFalse: [row] ].
	required = 0 ifFalse: [ ^ nil ].
	amount > 0 ifTrue: [
		feed := amount = feed first count ifTrue: [#()] ifFalse: [{feed first copy initializeCount: feed first count - amount}] ].
	reserve := CIInventoryBuildingStackSummary stack: UUID new asString definition: definition
		name: (definition = 'GraniteBlock' ifTrue: ['Rough Granite Block'] ifFalse: ['Refined Granite Block']) count: level third.
	order := {reserve. recipe first. recipe second. recipe third. level. player}.
	self saveAfter: [
		storageByOwner ifNil: [storageByOwner := Dictionary new].
		super replaceRows: pack asArray forOwner: player.
		storageByOwner at: (key copyWith: #feed) put: feed.
		busy ifTrue: [storageByOwner at: (key copyWith: #orders) put: (queue copyWith: order)]
			ifFalse: [self startFinisher: order at: key time: now] ].
	^ self finisherAt: key time: now
]

{ #category : 'manufacturing' }
CIInventorySnapshotStore >> finisherQueueCapacityAt: key [
	"Waiting positions only. The active work bay and output tray never consume queue slots."
	| base |
	base := 8.
	^ storageByOwner ifNil: [base] ifNotNil: [base + (storageByOwner at: (key copyWith: #queueBonus) ifAbsent: [0])]
]

{ #category : 'manufacturing' }
CIInventorySnapshotStore >> finisherRecipeFor: definition [
	"Offer, product, label, levels. Each level specifies name, output, input, seconds, energy, wear and abrasive units."
	definition = 'GraniteBlock' ifTrue: [ ^ #('RefineGranite.v2' 'RefinedGraniteBlock' 'Refined Granite Block'
		#(#('Single' 1 1 12 100 50 10) #('Bulk' 10 10 120 950 480 96) #('Mass' 100 100 1200 9000 4600 920))) ].
	definition = 'RefinedGraniteBlock' ifTrue: [ ^ #('PolishGranite.v2' 'PolishedGraniteBlock' 'Polished Granite Block'
		#(#('Single' 1 1 12 120 40 10) #('Bulk' 10 10 120 1150 385 97) #('Mass' 100 100 1200 11100 3720 940))) ].
	^ nil
]

{ #category : 'writing' }
CIInventorySnapshotStore >> modStorageAllowance: allowance forOwner: identity [
	^ self saveAfter: [ super modStorageAllowance: allowance forOwner: identity ]
]

{ #category : 'storage' }
CIInventorySnapshotStore >> moveChestItem: identifier expected: expected amount: requested depositing: deposit player: player key: key capacity: capacity [
	"Called under the inventory service lock. Preserve whole instances and create a fresh identity only for a split."
	| pack bin from to item stack count moved next existing amount |
	amount := requested.
	pack := (player isArray ifTrue: [self chestRowsAt: player] ifFalse: [self allRowsForOwner: player]) asOrderedCollection.
	bin := (self chestRowsAt: key) asOrderedCollection.
	from := deposit ifTrue: [ pack ] ifFalse: [ bin ].
	to := deposit ifTrue: [ bin ] ifFalse: [ pack ].
	item := from detect: [ :row | row itemIdentifier = identifier ] ifNone: [ ^ nil ].
	stack := item isKindOf: CIInventoryResourceStackSummary.
	count := stack ifTrue: [ item count ] ifFalse: [ 1 ].
	(count = expected and: [ amount isInteger and: [ amount between: 1 and: count ] ]) ifFalse: [ ^ nil ].
	(deposit and: [ stack not and: [ bin size >= capacity ] ]) ifTrue: [ ^ nil ].
	(deposit and: [ stack ]) ifTrue: [
		| room |
		room := (capacity - bin size) * item stackLimit.
		bin do: [ :row |
			(row class = item class and: [ row definitionIdentifier = item definitionIdentifier ])
				ifTrue: [room := room + ((row stackLimit - row count) max: 0)] ].
		amount := amount min: room.
		amount <= 0 ifTrue: [ ^ nil ] ].
	moved := item.
	(amount < count or: [ deposit and: [ item isKindOf: CIInventoryBuildingStackSummary ] ])
		ifTrue: [
			from at: (from indexOf: item) put: (item copy initializeCount: count - amount).
			moved := item class stack: UUID new asString definition: item definitionIdentifier name: item displayName count: amount ]
		ifFalse: [ from remove: item ].
	(deposit and: [ item isKindOf: CIInventoryEquipmentSummary ])
		ifTrue: [ moved := self copyRow: item inSlot: nil outfit: false ].
	(deposit and: [ item isKindOf: CIInventoryApparelItemSummary ])
		ifTrue: [ moved := self copyRow: item inSlot: nil outfit: true ].
	existing := to detect: [ :row | row itemIdentifier = moved itemIdentifier ] ifNone: [ nil ].
	existing ifNotNil: [ ^ nil ].
	stack
		ifTrue: [ (self addChestStack: moved to: to capacity: (deposit ifTrue: [ capacity ] ifFalse: [ nil ])) ifFalse: [ ^ nil ] ]
		ifFalse: [ to add: moved ].
	next := bin asArray.
	self saveAfter: [
		player isArray ifTrue: [ storageByOwner at: player put: pack asArray ] ifFalse: [ super replaceRows: pack asArray forOwner: player ].
		storageByOwner ifNil: [ storageByOwner := Dictionary new ].
		(next isEmpty and: [key size = 3]) ifTrue: [storageByOwner removeKey: (key copyWith: #finisher) ifAbsent: []].
		(next isEmpty and: [key size = 4]) ifTrue: [storageByOwner removeKey: key] ifFalse: [storageByOwner at: key copy put: next] ].
	^ next
]

{ #category : 'initialization' }
CIInventorySnapshotStore >> openSnapshotAt: aPath [
	| snapshot validVersion |
	snapshotFile := aPath asFileReference asAbsolute.
	snapshotFile exists ifFalse: [ ^ self ].
	snapshot := STON fromString: snapshotFile contents.
	validVersion := snapshot isArray
			and: [ (snapshot size = 3 and: [ snapshot first = 1 ])
					or: [ (snapshot size = 4 and: [ snapshot first = 2 ])
							or: [ snapshot size = 5
									and: [ snapshot first = 3 and: [ snapshot fifth isDictionary ] ] ] ] ].
	validVersion := validVersion
			or: [ snapshot isArray
					and: [ snapshot size = 6
							and: [ snapshot first = 4
									and: [ snapshot fifth isDictionary and: [ snapshot sixth isDictionary ] ] ] ] ].
	(validVersion and: [ snapshot second isDictionary ])
		ifFalse: [ self error: 'Invalid inventory snapshot' ].
	(snapshot size >= 4
		and: [ snapshot fourth notNil and: [ snapshot fourth isEmpty not ] ])
		ifTrue: [ self
				error: 'The inventory snapshot contains selection data that requires migration' ].
	snapshot second
		keysAndValuesDo: [ :owner :rows | super replaceRows: rows forOwner: owner ].
	snapshot third
		ifNotNil: [ :allowances |
			allowances
				keysAndValuesDo: [ :owner :allowance | super modStorageAllowance: allowance forOwner: owner ] ].
	snapshot size = 6 ifTrue: [ storageByOwner := snapshot sixth ].
	snapshot size >= 5
		ifTrue: [ snapshot fifth
				keysAndValuesDo: [ :owner :sets | super replaceSavedSets: sets forOwner: owner ] ].
	^ self
]

{ #category : 'manufacturing' }
CIInventorySnapshotStore >> raiseFinisherQueueBonusAt: key to: bonus [
	"Trusted progression hook under the service lock. An absolute award makes replay harmless.
	No player command grants these slots."
	| slot |
	(bonus isInteger and: [bonus between: 1 and: 2147483639]) ifFalse: [ ^ false ].
	slot := key copyWith: #queueBonus.
	(storageByOwner notNil and: [(storageByOwner at: slot ifAbsent: [0]) >= bonus]) ifTrue: [ ^ false ].
	self saveAfter: [
		storageByOwner ifNil: [storageByOwner := Dictionary new].
		storageByOwner at: slot put: bonus ].
	^ true
]

{ #category : 'manufacturing' }
CIInventorySnapshotStore >> recipeProgressFor: player [
	"Stable recipe names span offer revisions. Proficiency is the only count-based milestone."
	^ #('RefineGranite' 'PolishGranite') collect: [:id |
		| count |
		count := storageByOwner ifNil: [0] ifNotNil: [storageByOwner at: {#recipeOutputs. player. id} ifAbsent: [0]].
		{id. count. 10. count >= 10}]
]

{ #category : 'writing' }
CIInventorySnapshotStore >> replaceRows: aCollection forOwner: identity [
	^ self saveAfter: [ super replaceRows: aCollection forOwner: identity ]
]

{ #category : 'writing' }
CIInventorySnapshotStore >> replaceSavedSets: sets forOwner: identity [
	^ self saveAfter: [ super replaceSavedSets: sets forOwner: identity ]
]

{ #category : 'manufacturing' }
CIInventorySnapshotStore >> resourceLevelFor: recipe input: count [
	"The loaded quantity must identify exactly one authored run."
	| levels previous |
	recipe ifNil: [ ^ nil ].
	levels := recipe fourth.
	(levels collect: #first) = #('Single' 'Bulk' 'Mass') ifFalse: [ ^ nil ].
	(levels collect: #second) = #(1 10 100) ifFalse: [ ^ nil ].
	previous := 0.
	levels do: [:level |
		(level size = 7 and: [level third > previous and: [level allButFirst allSatisfy: [:n | n isInteger and: [n positive]]]]) ifFalse: [ ^ nil ].
		previous := level third ].
	^ levels detect: [:level | level third = count] ifNone: [nil]
]

{ #category : 'private' }
CIInventorySnapshotStore >> saveAfter: mutation [
	| previousRows previousAllowances previousSets previousStorage result |
	previousStorage := storageByOwner.
	storageByOwner := previousStorage ifNotNil: #copy.
	previousRows := rowsByOwner.
	previousAllowances := modStorageAllowancesByOwner.
	previousSets := savedSetsByOwner.
	rowsByOwner := previousRows copy.
	modStorageAllowancesByOwner := previousAllowances ifNotNil: #copy.
	savedSetsByOwner := previousSets ifNotNil: #copy.
	[ result := mutation value.
	self writeSnapshot ]
		ifCurtailed: [ storageByOwner := previousStorage.
			rowsByOwner := previousRows.
			modStorageAllowancesByOwner := previousAllowances.
			savedSetsByOwner := previousSets ].
	^ result
]

{ #category : 'storage' }
CIInventorySnapshotStore >> saveStorage: payload for: device ownedBy: owner expected: version request: request [
	"The host commits the complete device and participant checkpoint in one file replacement."

	| current |
	current := self storageFor: device ownedBy: owner.
	current third = request
		ifTrue: [ ^ (current second = payload and: [ current first = (version + 1) ])
				ifTrue: [ current first ]
				ifFalse: [ nil ] ].
	current first = version ifFalse: [ ^ nil ].
	self
		saveAfter: [ storageByOwner ifNil: [ storageByOwner := Dictionary new ].
			storageByOwner
				at: {owner copy.
						device copy}
				put: {version + 1.
						payload copy.
						request copy} ].
	^ version + 1
]

{ #category : 'manufacturing' }
CIInventorySnapshotStore >> startFinisher: order at: key time: now [
	storageByOwner at: key put: {order first}.
	storageByOwner at: (key copyWith: #finisher) put:
		{order first itemIdentifier. now + order fifth fourth. order second. order third. order fourth. order fifth. (order size >= 6 ifTrue: [order sixth] ifFalse: [nil])}
]

{ #category : 'storage' }
CIInventorySnapshotStore >> storageFor: device ownedBy: owner [
	^ (storageByOwner
		ifNil: [ ^ {0.
				''.
				''} ])
		at: {owner.
				device}
		ifAbsent: [ {0.
				''.
				''} ]
]

{ #category : 'storage' }
CIInventorySnapshotStore >> upgradeDevicesIn: root [
	"Keep the original kit key so existing chest balances need no copying."
	| devices |
	devices := Dictionary new.
	(root at: 'players') keysAndValuesDo: [:player :record |
		| kit chest |
		kit := record removeKey: 'kit' ifAbsent: [nil].
		chest := record removeKey: 'chest' ifAbsent: [nil].
		record at: 'issued' put: (kit ifNil: [0] ifNotNil: [1]).
		record at: 'kits' put: #().
		kit ifNotNil: [
			chest ifNil: [record at: 'kits' put: {{kit. 'WorkshopChest'. 4. false}}]
				ifNotNil: [
					(devices includesKey: kit) ifTrue: [self error: 'Duplicate storage identity'].
					chest at: 'owner' put: player; at: 'definition' put: 'WorkshopChest'; at: 'capacity' put: 4.
					devices at: kit put: chest ] ] ].
	root removeKey: 'capacity' ifAbsent: [].
	root at: 'devices' put: devices; at: 'format' put: 7.
	^ STONJSON toString: root
]

{ #category : 'storage' }
CIInventorySnapshotStore >> worldFor: device ownedBy: owner [
	"Upgrade old world checkpoints once. Keep the original record for recovery. Player fixture packs never mint account items."
	| record root players legacy updates imported |
	record := self storageFor: device ownedBy: owner.
	(record second isEmpty or: [ (device beginsWith: 'FirstPlanet/Workshop/') not ]) ifTrue: [ ^ record ].
	root := STONJSON fromString: record second.
	(root at: 'format') >= 7 ifTrue: [ ^ record ].
	(root at: 'format') = 6 ifTrue: [
		| upgraded |
		upgraded := {record first + 1. self upgradeDevicesIn: root. UUID new asString}.
		self saveAfter: [
			storageByOwner at: {owner. device. #beforeDevices} put: record.
			storageByOwner at: {owner. device} put: upgraded ].
		^ upgraded ].
	players := root at: 'players'.
	legacy := root removeKey: 'items' ifAbsent: [ #() ].
	updates := Dictionary new.
	legacy ifNotEmpty: [
		| host |
		host := players at: owner ifAbsentPut: [Dictionary new at: 'access' put: 0; yourself].
		host at: 'kit' ifAbsentPut: [ UUID new asString ] ].
	players keysAndValuesDo: [:name :data |
		| chest rows key bin |
		data removeKey: 'items' ifAbsent: [].
		data removeKey: 'requests' ifAbsent: [].
		chest := data at: 'chest' ifAbsent: [Dictionary new].
		rows := chest removeKey: 'items' ifAbsent: [ #() ].
		name = owner ifTrue: [ rows := rows , legacy ].
		rows ifNotEmpty: [
			key := {owner. device. data at: 'kit'}.
			bin := (self chestRowsAt: key) asOrderedCollection.
			rows do: [:row |
				| type count |
				type := (row at: 'type') withoutPrefix: 'CIResource'.
				count := row at: 'count'.
				((#('Granite' 'Shale' 'Quartz' 'Flint') includes: type) and: [
					count isInteger and: [count between: 1 and: 100]]) ifFalse: [self error: 'Invalid stored mineral'].
				bin add: (CIInventoryResourceStackSummary stack: (row at: 'id') definition: type name: type count: count) ].
			bin size > 4 ifTrue: [self error: 'Invalid chest capacity'].
			updates at: key put: bin asArray ] ].
	root at: 'format' put: 6.
	root at: 'accessFormat' put: ((STONJSON fromString: record second) at: 'format').
	imported := {record first + 1. self upgradeDevicesIn: root. UUID new asString}.
	self saveAfter: [
		storageByOwner at: {owner. device. #beforeCatalog} put: record.
		updates keysAndValuesDo: [:k :v | storageByOwner at: k put: v].
		storageByOwner at: {owner. device} put: imported ].
	^ imported
]

{ #category : 'private' }
CIInventorySnapshotStore >> writeSnapshot [
	| temporary data |
	snapshotFile parent ensureCreateDirectory.
	temporary := snapshotFile parent
			/ (snapshotFile basename , '.' , UUID new asString , '.tmp').
	[ temporary
		writeStreamDo: [ :stream |
			data := {3.
					rowsByOwner.
					modStorageAllowancesByOwner.
					nil.
					savedSetsByOwner ifNil: [ Dictionary new ]}.
			storageByOwner
				ifNotNil: [ data at: 1 put: 4.
					data := data copyWith: storageByOwner ].
			STON put: data onStream: stream ].
	File
		rename: (File encodePathString: temporary pathString)
		to: (File encodePathString: snapshotFile pathString) ]
		ensure: [ temporary ensureDelete ]
]
