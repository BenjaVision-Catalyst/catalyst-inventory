Class {
	#name : 'CIInventoryProfileGraph',
	#superclass : 'Object',
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'projection' }
CIInventoryProfileGraph class >> addModStorageAllowanceFieldTo: descriptionId in: descriptions [
	| container |
	container := descriptions detect: [ :node | (node at: 'id') = descriptionId ].
	container
		at: 'children'
		put: ((container at: 'children') copyWith: 'modStorageAllowance')
]

{ #category : 'projection' }
CIInventoryProfileGraph class >> addModStorageTo: graph for: identity count: count allowance: allowance [
	| objects inventory storage descriptions |
	objects := graph at: 'objects'.
	inventory := objects
			detect: [ :row | (row at: 'id') = (identity , ':inventory') ].
	storage := objects
			detect: [ :row | (row at: 'id') = (identity , ':inventory:gear:equippedGear:ModStorage') ].
	(inventory at: 'values')
		at: 'modStorageAllowance'
		put: (self atomFor: allowance).
	(storage at: 'values')
		at: 'inventoryTypeCount' put: (self atomFor: count);
		at: 'modStorageAllowance' put: (self atomFor: allowance).
	descriptions := graph at: 'descriptions'.
	self addModStorageAllowanceFieldTo: 'inventoryModel' in: descriptions.
	self addModStorageAllowanceFieldTo: 'equipmentCard' in: descriptions.
	graph
		at: 'descriptions'
		put: (descriptions
				copyWith: (self
						field: 'modStorageAllowance'
						from: (MANumberDescription new
								label: 'Mod allowance';
								min: 0;
								yourself)))
]

{ #category : 'projection' }
CIInventoryProfileGraph class >> addRecord: id kind: kind values: values to: objects [
	| encoded |
	encoded := Dictionary new.
	values
		keysAndValuesDo: [ :key :value |
			encoded
				at: key
				put: (key = 'modSlots'
						ifTrue: [ self
								modSlotReferences: value
								for: id
								objects: objects ]
						ifFalse: [ self atomFor: value ]) ].
	objects
		add: (self
				object: id
				description: kind
				values: encoded)
]

{ #category : 'projection' }
CIInventoryProfileGraph class >> addRecordSchema: kind to: descriptions known: known [
	| fields |
	(known includes: kind) ifTrue: [ ^ self ].
	known add: kind.
	fields := self recordFieldsFor: kind.
	descriptions
		add: (self
				container: kind
				children: (fields collect: #asString)
				properties: Dictionary new).
	fields
		do: [ :selector |
			| id description field |
			id := selector asString.
			(known includes: id)
				ifFalse: [ known add: id.
					description := self descriptionForField: selector.
					field := self field: id from: description.
					(description isKindOf: MAToManyScalarRelationDescription)
						ifTrue: [ field
								at: 'reference' put: 'tileText';
								at: 'classes' put: (Array with: 'String').
							(known includes: 'tileText')
								ifFalse: [ known add: 'tileText'.
									descriptions
										add: (self field: 'tileText' from: MAStringDescription new) ] ].
					selector = #modSlots
						ifTrue: [ field
								at: 'reference' put: 'tileMod';
								at: 'classes' put: (Array with: 'MAAdaptiveModel').
							descriptions
								add: (self
										container: 'tileMod'
										children: #('slotIdentifier' 'equippedModIdentifier') copy
										properties: Dictionary new);
								add: (self field: 'slotIdentifier' from: (MAStringDescription new label: 'Mod slot'));
								add: (self
										field: 'equippedModIdentifier'
										from: (MAStringDescription new label: 'Equipped mod')) ].
					descriptions add: field ] ]
]

{ #category : 'projection' }
CIInventoryProfileGraph class >> atom: type value: value [
	^ Dictionary new
		at: 'type' put: type;
		at: 'value' put: value;
		yourself
]

{ #category : 'projection' }
CIInventoryProfileGraph class >> atomFor: value [
	value isInteger ifTrue: [ ^ self atom: 'integer' value: value asString ].
	(value == true or: [ value == false ])
		ifTrue: [ ^ self atom: 'boolean' value: value ].
	value isArray
		ifTrue: [ ^ self atom: 'array' value: (value collect: [ :each | self atomFor: each ]) ].
	^ self atom: 'string' value: value asString
]

{ #category : 'projection' }
CIInventoryProfileGraph class >> container: id children: children properties: properties [
	^ (self
		node: id
		class: 'MAPriorityContainer'
		properties: properties)
		at: 'children' put: children;
		yourself
]

{ #category : 'projection' }
CIInventoryProfileGraph class >> descriptionForField: field [
	| accessor label |
	accessor := field asSymbol.
	label := field asString.
	(#(tierId inventoryTypeCount expertiseLevel count) includes: accessor)
		ifTrue: [ ^ MANumberDescription new
				accessor: accessor;
				label: label;
				yourself ].
	accessor = #isEmptySlot
		ifTrue: [ ^ MABooleanDescription new
				accessor: accessor;
				label: 'Empty slot';
				yourself ].
	(#(offensiveAttributes defensiveAttributes utilityAttributes)
		includes: accessor)
		ifTrue: [ ^ MAToManyScalarRelationDescription new
				accessor: accessor;
				label: label;
				classes: {String};
				yourself ].
	accessor = #modSlots
		ifTrue: [ ^ MAToManyRelationDescription new
				accessor: accessor;
				label: 'Mod slots';
				yourself ].
	^ MAStringDescription new
		accessor: accessor;
		label: label;
		yourself
]

{ #category : 'projection' }
CIInventoryProfileGraph class >> encodeReply: graph [
	| bytes result stream size |
	"JSON has no object references. Shared description arrays must be expanded on both VMs."
	bytes := (String streamContents: [ :out |
		(STONWriter on: out) jsonMode: true; referencePolicy: #ignore; nextPut: graph ]) utf8Encoded.
	"The Inventory decoder accepts raw UTF-8 when the VM has no zlib stream."
	(Smalltalk globals at: #ZLibWriteStream ifAbsent: [ nil ]) ifNil: [ ^ bytes ].
	size := bytes size.
	result := ByteArray new writeStream.
	result nextPutAll: 'ZLIB' utf8Encoded.
	0 to: 3 do: [ :i | result nextPut: ((size bitShift: i * -8) bitAnd: 255) ].
	stream := ZLibWriteStream on: result.
	stream nextPutAll: bytes.
	stream close.
	^ result contents
]

{ #category : 'projection' }
CIInventoryProfileGraph class >> enrichPage: objects descriptions: descriptions rows: rows kind: kind details: includeDetails [
	^ self
]

{ #category : 'projection' }
CIInventoryProfileGraph class >> equipmentCardsFor: slots kind: kind owned: items [
	^ slots
		collect: [ :spec |
			| slot found |
			slot := spec first.
			found := items
					detect: [ :each | each equippedSlotIdentifier = slot ]
					ifNone: [ nil ].
			found
				ifNil: [ Dictionary new
						at: 'itemIdentifier' put: slot;
						at: 'definitionIdentifier' put: slot;
						at: 'displayName' put: spec second;
						at: 'presentationKind' put: kind;
						at: 'isEmptySlot' put: true;
						yourself ]
				ifNotNil: [ self
						valuesFor: found
						fields: (self recordFieldsFor: 'equipmentCard') ] ]
]

{ #category : 'projection' }
CIInventoryProfileGraph class >> field: id from: description [
	| properties |
	properties := Dictionary new
			at: 'label' put: (self atom: 'string' value: description label);
			at: 'priority'
				put: (self atom: 'integer' value: description priority asString);
			at: 'readOnly' put: (self atom: 'boolean' value: true);
			yourself.
	description group
		ifNotNil: [ :group | properties at: 'group' put: (self atom: 'string' value: group asString) ].
	description icon
		ifNotNil: [ :icon | properties at: 'metadata:cfIcon' put: (self atom: 'symbol' value: icon asString) ].
	^ (self
		node: id
		class: description class name asString
		properties: properties)
		at: 'accessor'
			put: (Dictionary new
					at: 'class' put: 'MADictionaryAccessor';
					at: 'key' put: id;
					yourself);
		yourself
]

{ #category : 'projection' }
CIInventoryProfileGraph class >> forVerifiedUser: identity rows: items [
	^ self
		forVerifiedUser: identity
		rows: items
		savedSets: Dictionary new
]

{ #category : 'projection' }
CIInventoryProfileGraph class >> forVerifiedUser: identity rows: items savedSets: savedSets [
	| sections descriptions objects inventoryId profileId profileValues known |
	sections := self inventoryDescription children asArray.
	inventoryId := identity , ':inventory'.
	profileId := identity , ':profile'.
	descriptions := OrderedCollection new.
	objects := OrderedCollection new.
	profileValues := Dictionary new.
	known := Set new.
	descriptions
		add: (self
				container: 'user'
				children: #('profile') copy
				properties: Dictionary new);
		add: (self
				relation: 'profile'
				from: (MAToOneRelationDescription new label: 'Game profile')
				to: 'userProfile');
		add: (self
				container: 'userProfile'
				children: #('inventory') copy
				properties: Dictionary new);
		add: (self
				relation: 'inventory'
				from: (MAToOneRelationDescription new label: 'Inventory')
				to: 'inventoryModel');
		add: (self
				container: 'inventoryModel'
				children: (sections collect: [ :each | each accessor readSelector asString ])
				properties: Dictionary new).
	sections
		do: [ :section |
			| key target sectionId properties contents groups |
			key := section accessor readSelector asString.
			target := key , 'Section'.
			sectionId := inventoryId , ':' , key.
			groups := self groupsFor: key owned: items.
			(#('gear' 'apparel') includes: key)
				ifTrue: [ groups := groups
							copyWith: {key , 'SavedSets'.
									'Saved sets'.
									'savedSet'.
									(savedSets at: key ifAbsent: [ #() ])
										collect: [ :entry | self savedSetValuesFor: entry ]} ].
			properties := Dictionary new.
			key = 'stats'
				ifFalse: [ properties at: 'metadata:ciGrid' put: (self atom: 'symbol' value: key) ].
			descriptions
				add: (self
						relation: key
						from: section
						to: target);
				add: (self
						container: target
						children: (groups collect: #first) asArray copy
						properties: properties).
			contents := Dictionary new.
			groups
				withIndexDo: [ :group :priority |
					| groupId rowKind groupDescription relation refs |
					groupId := group first.
					rowKind := group third.
					groupDescription := MAToManyRelationDescription new
							label: group second;
							group: group second;
							priority: priority * 10;
							yourself.
					relation := self
							relation: groupId
							from: groupDescription
							to: rowKind.
					rowKind = 'savedSet'
						ifTrue: [ (relation at: 'properties')
								at: 'visible'
								put: (self atom: 'boolean' value: false) ].
					descriptions add: relation.
					self
						addRecordSchema: rowKind
						to: descriptions
						known: known.
					refs := group fourth
							withIndexCollect: [ :values :index |
								| id |
								id := sectionId , ':' , groupId , ':'
										, (values
												at: 'itemIdentifier'
												ifAbsent: [ values at: 'categoryIdentifier' ifAbsent: [ index asString ] ]).
								self
									addRecord: id
									kind: rowKind
									values: values
									to: objects.
								self atom: 'reference' value: id ].
					contents at: groupId put: (self atom: 'array' value: refs asArray copy) ].
			profileValues at: key put: (self atom: 'reference' value: sectionId).
			objects
				add: (self
						object: sectionId
						description: target
						values: contents) ].
	objects
		add: (self
				object: identity
				description: 'user'
				values: (Dictionary new
						at: 'profile' put: (self atom: 'reference' value: profileId);
						yourself));
		add: (self
				object: profileId
				description: 'userProfile'
				values: (Dictionary new
						at: 'inventory' put: (self atom: 'reference' value: inventoryId);
						yourself));
		add: (self
				object: inventoryId
				description: 'inventoryModel'
				values: profileValues).
	^ Dictionary new
		at: 'format' put: 'magritte.graph/3';
		at: 'root' put: 'user';
		at: 'descriptions' put: descriptions asArray;
		at: 'objects' put: objects asArray;
		yourself
]

{ #category : 'building' }
CIInventoryProfileGraph class >> forVerifiedUser: identity rows: items savedSets: savedSets modStorageAllowance: allowance [
	| graph visibleItems |
	visibleItems := items first: (items size min: 32).
	visibleItems := visibleItems
			, ((items allButFirst: visibleItems size) select: #isEquippedEquipment).
	graph := self
			forVerifiedUser: identity
			rows: visibleItems
			savedSets: savedSets.
	self
		addModStorageTo: graph
		for: identity
		count: (items count: #isModItem)
		allowance: allowance.
	^ graph
]

{ #category : 'projection' }
CIInventoryProfileGraph class >> framedGlassPanes [
	"Crafted stock. Each definition keeps its finish and frame together."
	^ #('SandstoneFramedGlassPane' 'SandstoneFramedAmberGlassPane' 'SandstoneFramedLagoonGlassPane' 'SandstoneFramedDamaskGlassPane' 'SandstoneFramedGoldLeafGlassPane'
'GraniteFramedGlassPane' 'GraniteFramedAmberGlassPane' 'GraniteFramedLagoonGlassPane' 'GraniteFramedDamaskGlassPane' 'GraniteFramedGoldLeafGlassPane'
'RefinedGraniteFramedGlassPane' 'RefinedGraniteFramedAmberGlassPane' 'RefinedGraniteFramedLagoonGlassPane' 'RefinedGraniteFramedDamaskGlassPane' 'RefinedGraniteFramedGoldLeafGlassPane'
'PolishedGraniteFramedGlassPane' 'PolishedGraniteFramedAmberGlassPane' 'PolishedGraniteFramedLagoonGlassPane' 'PolishedGraniteFramedDamaskGlassPane' 'PolishedGraniteFramedGoldLeafGlassPane'
'MarbleFramedGlassPane' 'MarbleFramedAmberGlassPane' 'MarbleFramedLagoonGlassPane' 'MarbleFramedDamaskGlassPane' 'MarbleFramedGoldLeafGlassPane'
'RefinedMarbleFramedGlassPane' 'RefinedMarbleFramedAmberGlassPane' 'RefinedMarbleFramedLagoonGlassPane' 'RefinedMarbleFramedDamaskGlassPane' 'RefinedMarbleFramedGoldLeafGlassPane'
'PolishedMarbleFramedGlassPane' 'PolishedMarbleFramedAmberGlassPane' 'PolishedMarbleFramedLagoonGlassPane' 'PolishedMarbleFramedDamaskGlassPane' 'PolishedMarbleFramedGoldLeafGlassPane')
]

{ #category : 'projection' }
CIInventoryProfileGraph class >> groupsFor: section owned: items [
	| gear |
	section = 'apparel'
		ifTrue: [ ^ #(#('clothing' 'Clothing' #('Hat' 'Mask' 'Neck' 'Shirt' 'Pants' 'Shoes')) #('accessories' 'Accessories' #('Glasses' 'BackpackTrophy' 'Patches' 'Watch' 'Emotes' 'Uniforms')))
				collect: [ :group |
					{group first.
						group second.
						'apparelSlot'.
						group third
							collect: [ :category |
								| count slot equipped |
								count := category = 'Shoes'
										ifTrue: [ items count: [ :item | item definitionIdentifier = 'extraGripShoes' ] ]
										ifFalse: [ 0 ].
								equipped := items
										detect: [ :item |
											(item isKindOf: CIInventoryApparelItemSummary)
												and: [ item equippedApparelSlotIdentifier = category ] ]
										ifNone: [ nil ].
								slot := CIInventoryApparelSlotSummary
										category: category
										tier: 1
										inventoryCount: count
										equippedDefinition: (equipped
												ifNotNil: [ equipped definitionIdentifier ]).
								self valuesFor: slot fields: (self recordFieldsFor: 'apparelSlot') ]} ] ].
	section = 'resources'
		ifTrue: [ ^ self resourceGroups
				collect: [ :group |
					{group first.
						group second.
						'resourceStack'.
						(items
							select: [ :item |
								(item isKindOf: CIInventoryResourceStackSummary)
									and: [ item count > 0 and: [ (group third includes: item definitionIdentifier) or: [ group first = 'building' and: [ self isBuildingProduct: item definitionIdentifier ] ] ] ] ])
							collect: [ :item | self valuesFor: item fields: (self recordFieldsFor: 'resourceStack') ]} ] ].
	section = 'gear' ifFalse: [ ^ #() ].
	gear := items select: [ :item | item isKindOf: CIInventoryEquipmentSummary ].
	^ {{'toolsWeapons'.
			'Tools / Weapons'.
			'equipmentCard'.
			self
				equipmentCardsFor: #(#('MeleeWeapon' 'Melee weapon') #('LeftHandWeapon' 'Off-hand weapon') #('RangedWeapon' 'Ranged weapon'))
				kind: 'weapon'
				owned: gear}.
		{'equippedGear'.
			'Gear'.
			'equipmentCard'.
			self
				equipmentCardsFor: #(#('Mask' 'Mask') #('Backpack' 'Backpack') #('Chest' 'Vest') #('Gloves' 'Gloves') #('KneePads' 'Knee pads') #('ModStorage' 'Mod storage'))
				kind: 'gear'
				owned: gear}.
		{'gadgets'.
			'Gadgets'.
			'equipmentCard'.
			self
				equipmentCardsFor: #(#('GadgetLeft' 'Left gadget') #('GadgetRight' 'Right gadget'))
				kind: 'gadget'
				owned: gear}}
]

{ #category : 'describing' }
CIInventoryProfileGraph class >> inventoryDescription [
	| description |
	description := MAPriorityContainer new.
	#(#(apparel 'Apparel' shirt 10) #(gear 'Gear' helmetSafety 20) #(resources 'Resources' cubes 30) #(stats 'Stats' chartSimple 40))
		do: [ :section | | field |
			field := MAToOneRelationDescription new
				accessor: section first; label: section second; icon: section third;
				priority: section fourth; classes: { MAAdaptiveModel }; yourself.
			(field respondsTo: #beReadOnly) ifTrue: [ field beReadOnly ] ifFalse: [ field readonly: true ].
			description add: field ].
	^ description
]

{ #category : 'fixtures' }
CIInventoryProfileGraph class >> isBuildingProduct: id [
	"Only the crafted stock key is accepted. Label bytes encode printable ASCII
	so case-insensitive engine names preserve the exact lettering."
	| parts label |
	(id isString and: [ id size <= 96 ]) ifFalse: [ ^ false ].
	(self isCrystalBlock: id) ifTrue: [ ^ true ].
	(#('LightDimmer' 'DisplaySign' 'GroundPlinth' 'RaisedPlinth') includes: id) ifTrue: [ ^ true ].
	(id includes: $_) ifFalse: [ ^ false ].
	parts := id findTokens: '_'.
	('_' join: parts) = id ifFalse: [ ^ false ].
	parts size = 3 ifTrue: [
		^ parts first = 'MarbleInlay' and: [
			(#('Fluted' 'Circuit' 'Halos' 'Orbit') includes: parts second) and: [
				self metalBlocks includes: 'Polished', parts third, 'Block' ] ] ].
	(parts size = 2 and: [ #('DisplaySign' 'GroundPlinth' 'RaisedPlinth') includes: parts first ]) ifFalse: [ ^ false ].
	label := parts second.
	((label size between: 2 and: 64) and: [ label size even and: [
		label allSatisfy: [ :ch | '0123456789ABCDEF' includes: ch ] ] ]) ifFalse: [ ^ false ].
	^ (ByteArray readHexFrom: label) allSatisfy: [ :ch | ch between: 32 and: 126 ]
]

{ #category : 'fixtures' }
CIInventoryProfileGraph class >> isCrystalBlock: id [
	"Crafted stock uses the complete key, including host finish for an inset."
	| fields shade host |
	(id isString and: [ id size <= 96 and: [ id beginsWith: 'Crystal_' ] ]) ifFalse: [ ^ false ].
	fields := id findTokens: '_'.
	((#(3 5) includes: fields size) and: [ ('_' join: fields) = id ]) ifFalse: [ ^ false ].
	shade := fields second.
	(shade size > 3 and: [ (#('100' '200' '300' '400' '500' '600' '700' '800' '900') includes: (shade last: 3))
		and: [ #('Frost' 'CoolGrey' 'WarmGrey' 'Linen' 'Sand' 'Clay' 'Umber' 'Russet' 'Ember' 'Apricot' 'Honey' 'Citron' 'Lichen' 'Olive' 'Fern' 'Clover' 'Pine' 'Jade' 'Lagoon' 'Tide' 'Glacier' 'Sky' 'Cobalt' 'Ink' 'Iris' 'Violet' 'Orchid' 'Plum' 'Berry' 'Rose' 'Poppy' 'Coral') includes: (shade allButLast: 3) ] ]) ifFalse: [ ^ false ].
	(#('Glow' 'Soft' 'Standard' 'Bright' 'Brilliant') includes: fields third) ifFalse: [ ^ false ].
	fields size = 3 ifTrue: [ ^ true ].
	(#('Band' 'FineLine' 'Twin' 'Vertical' 'Frame' 'Edge' 'Cross' 'Panel') includes: fields fourth) ifFalse: [ ^ false ].
	host := fields fifth.
	^ (#('SandstoneBlock' 'GraniteBlock' 'RefinedGraniteBlock' 'PolishedGraniteBlock' 'MarbleBlock' 'RefinedMarbleBlock' 'PolishedMarbleBlock' 'GlassBlock' 'AmberGlassBlock' 'LagoonGlassBlock' 'DamaskGlassBlock' 'GoldLeafGlassBlock') includes: host)
		or: [ (self sandstoneFinishes includes: host) or: [ self metalBlocks includes: host ] ]
]

{ #category : 'fixtures' }
CIInventoryProfileGraph class >> metalBlocks [
	"Append only. The index is persisted in building regions."
	^ #('PolishedBrassBlock'
		'PolishedBronzeBlock'
		'PolishedCarbonSteelBlock'
		'PolishedCopperBlock'
		'PolishedGoldBlock'
		'PolishedIronBlock'
		'PolishedPlatinumBlock'
		'PolishedSilverBlock'
		'PolishedSteelBlock'
		'PolishedTitaniumBlock'
		'RawBauxiteBlock'
		'RawCassiteriteBlock'
		'RawChromiteBlock'
		'RawGraphiteBlock'
		'RawHematiteBlock'
		'RawLodestoneBlock'
		'RawMalachiteBlock'
		'RawNativeCopperBlock'
		'RawPentlanditeBlock'
		'RawPyrolusiteBlock'
		'RawSphaleriteBlock'
		'RefinedBrassBlock'
		'RefinedBronzeBlock'
		'RefinedCarbonSteelBlock'
		'RefinedCopperBlock'
		'RefinedGoldBlock'
		'RefinedIronBlock'
		'RefinedPlatinumBlock'
		'RefinedSilverBlock'
		'RefinedSteelBlock'
		'RefinedTitaniumBlock'
		'RawGoldBlock'
		'RawPlatinumBlock'
		'RawRutileBlock'
		'RawSilverBlock')
]

{ #category : 'projection' }
CIInventoryProfileGraph class >> miningResources [
	"Generated by ThatGame58 Tools/materials.py from Config/Materials.json."
	^ #(#('GraniteRubble' 'Granite Rubble' rock)
		#('GraniteBlock' 'Granite Block' building)
		#('SandstoneRubble' 'Sandstone Rubble' rock)
		#('SandstoneBlock' 'Sandstone Block' building)
		#('LimestoneRubble' 'Limestone Rubble' rock)
		#('LimestoneBlock' 'Limestone Block' building)
		#('SlateChips' 'Slate Chips' rock)
		#('SlateBlock' 'Slate Block' building)
		#('MarbleRubble' 'Marble Rubble' rock)
		#('MarbleBlock' 'Marble Block' building)
		#('QuartziteRubble' 'Quartzite Rubble' rock)
		#('BasaltRubble' 'Basalt Rubble' rock)
		#('BasaltBlock' 'Basalt Block' building)
		#('Loam' 'Loam' rock)
		#('Sand' 'Sand' rock)
		#('Gravel' 'Gravel' rock)
		#('PottersClay' 'Potter''s Clay' rock)
		#('Flint' 'Flint' rock)
		#('FireClay' 'Fire Clay' rock)
		#('QuartzSand' 'Quartz Sand' rock)
		#('Quartz' 'Quartz' rock)
		#('Cassiterite' 'Cassiterite' rock)
		#('Garnet' 'Garnet' rock)
		#('Graphite' 'Graphite' rock)
		#('Pumice' 'Pumice' rock)
		#('NativeCopper' 'Native Copper' rock)
		#('Lodestone' 'Lodestone' rock)
		#('Hematite' 'Hematite' rock)
		#('Ochre' 'Ochre' rock)
		#('Malachite' 'Malachite' rock)
		#('Pyrolusite' 'Pyrolusite' rock)
		#('Halite' 'Halite' rock)
		#('Borax' 'Borax' rock)
		#('Bauxite' 'Bauxite' rock)
		#('Chromite' 'Chromite' rock)
		#('Pentlandite' 'Pentlandite' rock)
		#('Sphalerite' 'Sphalerite' rock)
		#('Fluorite' 'Fluorite' rock)
		#('Apatite' 'Apatite' rock)
		#('Spodumene' 'Spodumene' rock))
]

{ #category : 'projection' }
CIInventoryProfileGraph class >> modSlotReferences: slots for: id objects: objects [
	| refs |
	refs := slots
			withIndexCollect: [ :mod :index |
				| modId fields |
				modId := id , ':mod:' , index asString.
				fields := Dictionary new
						at: 'slotIdentifier' put: (self atomFor: mod slotIdentifier);
						yourself.
				mod equippedModIdentifier
					ifNotNil: [ :name | fields at: 'equippedModIdentifier' put: (self atomFor: name) ].
				objects
					add: (self
							object: modId
							description: 'tileMod'
							values: fields).
				self atom: 'reference' value: modId ].
	^ self atom: 'array' value: refs asArray
]

{ #category : 'projection' }
CIInventoryProfileGraph class >> node: id class: className properties: properties [
	^ Dictionary new
		at: 'id' put: id;
		at: 'class' put: className;
		at: 'properties' put: properties;
		at: 'conditions' put: Array new;
		yourself
]

{ #category : 'projection' }
CIInventoryProfileGraph class >> object: id description: description values: values [
	^ Dictionary new
		at: 'id' put: id;
		at: 'description' put: description;
		at: 'values' put: values;
		yourself
]

{ #category : 'projection' }
CIInventoryProfileGraph class >> pageFor: rows kind: kind keyedBy: key details: includeDetails next: cursor [
	| descriptions objects page values known refs |
	descriptions := OrderedCollection new.
	objects := OrderedCollection new.
	known := Set new.
	self
		addRecordSchema: kind
		to: descriptions
		known: known.
	descriptions
		add: (self
				container: 'inventoryPage'
				children: #('pageRows' 'nextCursor')
				properties: Dictionary new).
	descriptions
		add: (self
				relation: 'pageRows'
				from: (MAToManyRelationDescription new label: 'Rows')
				to: kind).
	descriptions
		add: (self field: 'nextCursor' from: (MAStringDescription new label: 'Continuation')).
	refs := rows
			collect: [ :row |
				| id |
				id := key value: row.
				self
					addRecord: id
					kind: kind
					values: (self valuesFor: row fields: (self recordFieldsFor: kind))
					to: objects.
				self atom: 'reference' value: id ].
	self
		enrichPage: objects
		descriptions: descriptions
		rows: rows
		kind: kind
		details: includeDetails.
	values := Dictionary new
			at: 'pageRows' put: (self atom: 'array' value: refs asArray);
			yourself.
	cursor ifNotNil: [ values at: 'nextCursor' put: (self atomFor: cursor) ].
	page := self
			object: 'inventoryPage'
			description: 'inventoryPage'
			values: values.
	objects add: page.
	^ Dictionary new
		at: 'format' put: 'magritte.graph/3';
		at: 'root' put: 'inventoryPage';
		at: 'descriptions' put: descriptions asArray;
		at: 'objects' put: objects asArray;
		yourself
]

{ #category : 'fixtures' }
CIInventoryProfileGraph class >> pocketDoors [
	^ #('GlassPocketDoor' 'PolishedGraniteFramedGlassPocketDoor')
]

{ #category : 'projection' }
CIInventoryProfileGraph class >> recordFieldsFor: aKind [
	aKind = 'savedSet' ifTrue: [ ^ #(itemIdentifier displayName) ].
	aKind = 'apparelSlot'
		ifTrue: [ ^ #(categoryIdentifier inventoryTypeCount tierId equippedDefinitionIdentifier) ].
	aKind = 'resourceStack'
		ifTrue: [ ^ #(itemIdentifier definitionIdentifier displayName count) ].
	^ #(itemIdentifier definitionIdentifier displayName tierId presentationKind inventoryTypeCount expertiseLevel brandIdentifier talentIdentifier offensiveAttributes defensiveAttributes utilityAttributes modSlots isEmptySlot)
]

{ #category : 'projection' }
CIInventoryProfileGraph class >> relation: id from: description to: target [
	^ (self field: id from: description)
		at: 'reference' put: target;
		at: 'classes' put: (Array with: 'MAAdaptiveModel');
		yourself
]

{ #category : 'projection' }
CIInventoryProfileGraph class >> resourceGroupFor: row [
	(self isBuildingProduct: row definitionIdentifier) ifTrue: [ ^ 'building' ].
	^ (self resourceGroups
		detect: [ :group | group third includes: row definitionIdentifier ]
		ifNone: [ #('otherResources' 'Other resources' #()) ]) first
]

{ #category : 'projection' }
CIInventoryProfileGraph class >> resourceGroups [
	| loose blocks |
	loose := (self miningResources select: [ :each | each third = #rock ]) collect: #first.
	blocks := (self miningResources select: [ :each | each third = #building ]) collect: #first.
	^ {#('currencies' 'Currencies' #('Credits' 'Tokens' 'Marks')).
		#('keys' 'Keys' #('DepotKey' 'RelayKey')).
		#('foodDrink' 'Food / Drink' #('Water' 'Rations' 'Fruit' 'Tea' 'Bread')).
		{'rock'. 'Rock'. #('Granite' 'Shale') , loose}.
		#('wood' 'Wood' #('Oak' 'Birch' 'Pine')).
		#('garden' 'Garden' #('Seeds' 'Compost' 'Sprouts')).
		{'building'. 'Building'. #('Bricks' 'Panels' 'Fasteners' 'Glass') , blocks , #('RefinedGraniteBlock' 'PolishedGraniteBlock' 'RefinedMarbleBlock' 'PolishedMarbleBlock' 'GlassBlock'
		'AmberGlassBlock' 'LagoonGlassBlock' 'DamaskGlassBlock' 'GoldLeafGlassBlock'
		'GlassPane' 'AmberGlassPane' 'LagoonGlassPane' 'DamaskGlassPane' 'GoldLeafGlassPane') , self framedGlassPanes , self swingDoors , self pocketDoors , CIInventoryProfileGraph sandstoneFinishes , CIInventoryProfileGraph metalBlocks}}
]

{ #category : 'fixtures' }
CIInventoryProfileGraph class >> sandstoneFinishes [
	"Eight additions. SandstoneBlock remains rough Buff at wire index zero."
	^ #('RainbowSandstoneBlock'
		'RefinedRainbowSandstoneBlock'
		'PolishedRainbowSandstoneBlock'
		'WoodlandSandstoneBlock'
		'RefinedWoodlandSandstoneBlock'
		'PolishedWoodlandSandstoneBlock'
		'RefinedBuffSandstoneBlock'
		'PolishedBuffSandstoneBlock')
]

{ #category : 'projection' }
CIInventoryProfileGraph class >> savedSetValuesFor: entry [
	^ Dictionary new
		at: 'itemIdentifier' put: (entry at: 'itemIdentifier');
		at: 'displayName' put: (entry at: 'displayName');
		yourself
]

{ #category : 'fixtures' }
CIInventoryProfileGraph class >> swingDoors [
	"Finished stock. The frame, when present, is part of each unit."
	^ #('GlassDoor' 'PolishedGraniteFramedGlassDoor')
]

{ #category : 'projection' }
CIInventoryProfileGraph class >> valuesFor: item fields: fields [
	| values |
	values := Dictionary new.
	fields
		do: [ :selector |
			| value |
			(item respondsTo: selector)
				ifTrue: [ value := item perform: selector.
					value ifNotNil: [ values at: selector asString put: value ] ] ].
	^ values
]
