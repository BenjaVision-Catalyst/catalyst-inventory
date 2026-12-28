"
Exercises Inventory-authoritative equipment and confirmed gameplay through a pinned Gear encounter.
"
Class {
	#name : 'CGInventoryEncounterTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'qualification' }
CGInventoryEncounterTest class >> miningToolRows [
	| catalog |
	catalog := ThatGameCatalog buildCatalog.
	^ #('tool.mining.laserBlockCutter' 'tool.mining.looseMaterialCollector')
		collect: [ :key | 
			| item definition row |
			item := catalog items detect: [ :each | each catalogKey = key asSymbol ].
			definition := CIInventoryItemDefinition
					id: key
					name: item label
					icon: nil.
			row := CIInventoryEquipmentSummary
					item: key , '.test-owned'
					fromDefinition: definition
					metadata: (Dictionary new
							at: #presentationKind put: 'tool';
							at: #inventoryTypeCount put: 1;
							yourself).
			row withCarriedObject: (item newInstanceAtLevel: 1 tier: CGItemTier standard) ]
]

{ #category : 'helpers' }
CGInventoryEncounterTest >> assignments: someAssignments [
	| assignments |
	assignments := IdentityDictionary new.
	someAssignments
		do: [ :assignment | assignments at: assignment key put: assignment value ].
	^ assignments
]

{ #category : 'helpers' }
CGInventoryEncounterTest >> beginWith: someAssignments slots: someSlots inventory: aStore server: aServer [
	| service |
	service := CGInventoryEncounterTestService new
			inventoryStore: aStore;
			yourself.
	^ service
		beginGearEncounterForVerifiedUser: 'alice'
		catalogServer: aServer
		slots: someSlots
		loadout: someAssignments
		confirmedAt: 20
]

{ #category : 'helpers' }
CGInventoryEncounterTest >> row: aName carrying: anItem [
	^ (CIInventoryItemSummary
		item: aName
		definition: 'equipment'
		name: aName) withCarriedObject: anItem
]

{ #category : 'helpers' }
CGInventoryEncounterTest >> serverFor: someDefinitions [
	| catalog server |
	catalog := CGCatalog new.
	someDefinitions do: [ :definition | catalog registerItem: definition ].
	server := CGCatalogServer new.
	server publish: catalog.
	^ server
]

{ #category : 'tests' }
CGInventoryEncounterTest >> testApplyingLoadoutSwapsItemsAndKeepsTheUnchangedGadgetTimer [
	| weapon gadget first second deployed store primary secondary gadgetSlot server encounter |
	weapon := CGWeapon new
			type: CGWeaponType new;
			yourself.
	gadget := CGGadget new
			type: CGGadgetType new;
			cooldownDuration: 10;
			yourself.
	first := weapon newInstance.
	second := weapon newInstance.
	deployed := gadget newInstance.
	store := CIInventoryReadStore new.
	store
		replaceRows: {self row: 'first' carrying: first.
				self row: 'second' carrying: second.
				self row: 'gadget' carrying: deployed}
		forOwner: 'alice'.
	primary := CGEquipmentSlot primary.
	secondary := CGEquipmentSlot secondary.
	gadgetSlot := CGEquipmentSlot accepting: CGGadgetType.
	server := self
			serverFor: {weapon.
					gadget}.
	encounter := self
			beginWith: (self
					assignments: {primary -> first.
							secondary -> second.
							gadgetSlot -> deployed})
			slots: {primary.
					secondary.
					gadgetSlot}
			inventory: store
			server: server.
	encounter gearSet
		activeHandheldSlots: {primary.
				secondary}.
	encounter
		applyLoadout: (self
				assignments: {primary -> second.
						secondary -> first.
						gadgetSlot -> deployed})
		confirmedAt: 24.
	self assert: (encounter equippedItemAt: primary) identicalTo: second.
	self assert: (encounter equippedItemAt: secondary) identicalTo: first.
	self assertEmpty: encounter gearSet activeHandheldItems.
	self assert: (encounter gearSet gadgetCooldownRemainingFor: deployed) equals: 6.
	self
		should: [ encounter
				applyLoadout: (self
						assignments: {primary -> first.
								secondary -> first})
				confirmedAt: 25 ]
		raise: Error.
	self assert: encounter gearSet confirmedServerTime equals: 24.
	self assert: (encounter requestedItemAt: primary) identicalTo: second.
	self assert: (encounter equippedItemAt: primary) identicalTo: second
]

{ #category : 'tests' }
CGInventoryEncounterTest >> testClassifiedPanelsShareDefinitionsAndPreserveModeAndWeaponScope [
	| catalog release makeRow rows graph panel measured breaker core efficiency |
	catalog := ThatGameCatalog buildCatalog.
	release := CGCatalogRelease catalog: catalog after: nil.
	makeRow := [ :name |
		| item |
		item := release
				generateWearable: (catalog named: name among: catalog items)
				atNormalizedLevel: 0.6
				using: (Random seed: 7)
				requests: #().
		(CIInventoryGearSummary
			item: name
			fromDefinition: (CIInventoryItemDefinition
					id: name
					name: name
					icon: nil)
			metadata: (Dictionary
					newFromPairs: #(#presentationKind 'gear' #gearSlotIdentifier 'Backpack' #inventoryTypeCount 1)))
			withCarriedObject: item ].
	rows := #('Measured Assembly Vest' 'Measured Assembly Backpack' 'Heartbreaker Vest' 'Core Strength Backpack' 'NinjaBike Messenger Backpack' 'Ortiz: Reficere Vest')
			collect: makeRow.
	graph := CGInventoryProfileGraph
			pageFor: rows
			kind: 'equipmentCard'
			keyedBy: #itemIdentifier
			details: true
			next: nil.
	self
		assert: ((graph at: 'objects')
				count: [ :entry | (entry at: 'id') beginsWith: 'gear:classifiedSet:' ])
		equals: 4.
	panel := (CGInventoryItemPresentation on: rows first) inspectorSections first.
	self assert: panel second equals: 'Measured Assembly'.
	measured := panel third.
	self
		assert: ((measured first: 5) collect: #third)
		equals: #('slot' 'slot' 'slot' 'slot' 'slot').
	self deny: (measured anySatisfy: [ :entry | entry third = 'title' ]).
	self
		assert: ((measured select: [ :each | each third = 'slot' ]) collect: #second)
		equals: #('Mask' 'Chest' 'Backpack' 'Gloves' 'KneePads').
	self
		assert: (measured detect: [ :each | each first = 'Gadget Haste' ]) second
		equals: 'PvE +15% / PvP +10%'.
	self
		assert: (measured detect: [ :each | each first = 'Gadget Repair' ]) second
		equals: '+60%'.
	breaker := (CGInventoryItemPresentation on: rows third) inspectorSections first
			third.
	self
		assert: (breaker detect: [ :each | each first = 'Weapon Damage (Assault Rifle)' ])
				second
		equals: '+15%'.
	self
		assert: (breaker detect: [ :each | each first = 'Weapon Damage (Light Machine Gun)' ])
				second
		equals: '+15%'.
	core := (CGInventoryItemPresentation on: rows fourth) inspectorSections first
			third.
	self
		assert: ((core select: [ :each | each third = 'stat' and: [ each fourth = 3 ] ])
				collect: #first)
		equals: #('Weapon Damage' 'Armour' 'Gadget Efficiency').
	efficiency := (CGInventoryItemPresentation on: rows sixth) inspectorSections
			first third.
	self
		assert: ((efficiency select: [ :each | each third = 'stat' and: [ each fourth = 2 ] ])
				collect: [ :each |
					{each first.
						each second} ])
		equals: #(#('Gadget Efficiency' '+8%')).
	self
		assert: ((CGInventoryItemPresentation on: rows fifth) identityFields
				at: 'classifiedSetSubstitute')
]

{ #category : 'tests' }
CGInventoryEncounterTest >> testInspectorAttributeValuesUseReadablePrecision [
	| presentation |
	presentation := CGInventoryItemPresentation new.
	#(#(#fraction 0.1236 '12.4%') #(#fraction 0.2 '20%') #(#fraction 0.05 '5%') #(#fraction 0.1996 '20%') #(#fraction 0.2014 '20.1%') #(#fraction -0.1242 '-12.4%') #(#fraction 0 '0%') #(#pointsPerSecond 499.7 '500/s') #(#pointsPerSecond 1525 '1.5k/s') #(#pointsPerSecond 1990 '2.0k/s') #(#pointsPerSecond -4925 '-4.9k/s') #(#seconds 1.74 '1.74 s') #(#points 8700 '8700'))
		do: [ :entry |
			| attribute value |
			attribute := CGAttribute new
					label: 'Test attribute';
					unit: entry first;
					yourself.
			value := CGAttributeValue attribute: attribute magnitude: entry second.
			self assert: (presentation statRowFor: value) second equals: entry third ]
]

{ #category : 'tests' }
CGInventoryEncounterTest >> testInspectorHealthUsesCompactWholePointsAndPercentages [
	| presentation |
	presentation := CGInventoryItemPresentation new.
	{{CGTGAttributes new health.
			498.6.
			'499'}.
		{CGTGAttributes new health.
			18935.
			'18.9k'}.
		{CGTGGearStats new gadgetHealth.
			152500.
			'152.5k'}.
		{CGTGAttributes new healthDamage.
			0.1264.
			'12.6%'}.
		{CGTGAttributes new healthOnKill.
			0.075.
			'7.5%'}}
		do: [ :entry |
			| value |
			value := CGAttributeValue attribute: entry first magnitude: entry second.
			self assert: (presentation statRowFor: value) second equals: entry third ]
]

{ #category : 'tests' }
CGInventoryEncounterTest >> testInspectorProjectsClassifiedUpgradesForTheirOwnedSlots [
	| catalog release |
	catalog := ThatGameCatalog buildCatalog.
	release := CGCatalogRelease catalog: catalog after: nil.
	#(#('Foundry Bulwark Vest' 'Chest' 'Process Refinery') #('Tipping Scales Backpack' 'Backpack' 'Snowball') #('Core Strength Backpack' 'Backpack' 'Outer Core') #('Heartbreaker Kneepads' 'KneePads' nil))
		do: [ :example |
			| definition item row expected summary details talentRecords |
			definition := catalog named: example first among: catalog items.
			item := release
					generateWearable: definition
					atNormalizedLevel: 0.6
					using: (Random seed: 37)
					requests: #().
			item := STON fromString: (STON toString: item).
			row := CIInventoryGearSummary
					item: 'classified-piece'
					fromDefinition: (CIInventoryItemDefinition
							id: definition identifier asString
							name: definition label
							icon: nil)
					metadata: (Dictionary
							newFromPairs: {#presentationKind.
									'gear'.
									#gearSlotIdentifier.
									example second.
									#inventoryTypeCount.
									1}).
			row := row withCarriedObject: item.
			summary := CGInventoryProfileGraph
					summaryValuesFor: row
					id: 'classified-piece'
					objects: OrderedCollection new.
			details := CGInventoryProfileGraph
					pageFor: {row}
					kind: 'equipmentCard'
					keyedBy: #itemIdentifier
					details: true
					next: nil.
			talentRecords := (details at: 'objects')
					select: [ :object | (object at: 'id') endsWith: ':inspector:talent' ].
			self
				assert: ((summary at: 'classifiedSetKey') at: 'value')
				equals: item setMembership label asString.
			example third
				ifNil: [ self deny: (summary includesKey: 'talentIdentifier').
					self assert: talentRecords isEmpty ]
				ifNotNil: [ | record values id panel |
					expected := (item setMembership slotUpgrades
							detect: [ :upgrade | upgrade itemType == item type ]) talent.
					self
						assert: ((summary at: 'talentIdentifier') at: 'value')
						equals: expected identifier asString.
					self assert: talentRecords size equals: 1.
					record := talentRecords first.
					id := record at: 'id'.
					values := record at: 'values'.
					self assert: ((values at: id , ':1') at: 'value') equals: example third.
					self
						assert: ((values at: id , ':2') at: 'value')
						equals: (CGInventoryTalentDescription for: expected).
					panel := (CGInventoryItemPresentation on: row) inspectorSections first
							third.
					self deny: (panel anySatisfy: [ :entry | entry first = example third ]) ].
			self assert: item talents isEmpty ]
]

{ #category : 'tests' }
CGInventoryEncounterTest >> testInspectorProjectsFixedUtilityAsACoreAttributeWithoutAMeter [
	| catalog item row presentation sections core tile graph field metadata utility rolledCore |
	catalog := ThatGameCatalog buildCatalog.
	item := (catalog named: 'BTSU Datagloves' among: catalog items) newInstance.
	row := CIInventoryGearSummary
			item: 'utility-core'
			fromDefinition: (CIInventoryItemDefinition
					id: 'utility-core'
					name: 'BTSU Datagloves'
					icon: nil)
			metadata: (Dictionary
					newFromPairs: #(#presentationKind 'gear' #gearSlotIdentifier 'Gloves' #inventoryTypeCount 1)).
	row := row withCarriedObject: item.
	presentation := CGInventoryItemPresentation on: row.
	sections := presentation inspectorSections.
	self deny: (sections anySatisfy: [ :section | section first = 'stats' ]).
	core := (sections detect: [ :section | section first = 'primary' ]) third first.
	self assert: core first equals: 'Utility'.
	self assert: core second equals: '+1'.
	self assert: core third equals: 1.
	self assert: core fourth isNil.
	self assert: core fifth equals: 'utility'.
	tile := presentation tileFields.
	self assert: ((tile at: 'utilityAttributes') includes: core sixth).
	graph := CGInventoryProfileGraph
			pageFor: {row}
			kind: 'equipmentCard'
			keyedBy: #itemIdentifier
			details: true
			next: nil.
	field := (graph at: 'descriptions')
			detect: [ :entry | (entry at: 'id') endsWith: ':primary:1' ].
	metadata := field at: 'properties'.
	self
		assert: ((metadata at: 'metadata:ciAttributeType') at: 'value')
		equals: 'utility'.
	self deny: (metadata includesKey: 'metadata:ciMeterMillionths').
	self assert: (metadata includesKey: 'metadata:ciNumberLabels').
	utility := catalog named: 'Utility' among: catalog attributes.
	rolledCore := presentation
			rollRowFor: (CGAttributeRoll
					slot: (CGAttributeSlot
							attribute: utility
							minimum: 1
							maximum: 1)
					value: (CGAttributeValue attribute: utility magnitude: 1)).
	self assert: rolledCore second equals: '+1'.
	self assert: rolledCore fourth isNil
]

{ #category : 'tests' }
CGInventoryEncounterTest >> testInspectorSignsAttributeBonusesAndKeepsBaseStatsUnsigned [
	| presentation stats assertions |
	presentation := CGInventoryItemPresentation new.
	assertions := {{CGTGGearStats new armourRegeneration.
				1625.
				'Armour Regeneration'.
				'+1.6k/s'}.
			{CGTGAttributes new weaponDamageBonus.
				0.015.
				'Weapon Damage'.
				'+1.5%'}.
			{CGTGAttributes new weaponDamageBonus.
				-0.015.
				'Weapon Damage'.
				'-1.5%'}.
			{CGTGAttributes new weaponDamageBonus.
				0.
				'Weapon Damage'.
				'0%'}}.
	assertions
		do: [ :entry |
			| value attributeRow |
			value := CGAttributeValue attribute: entry first magnitude: entry second.
			attributeRow := presentation attributeRowFor: value maximum: nil.
			self assert: attributeRow first equals: entry third.
			self assert: attributeRow second equals: entry fourth.
			self assert: attributeRow third equals: entry second ].
	stats := presentation
			statRowFor: (CGAttributeValue attribute: CGTGAttributes new weaponDamage magnitude: 1200).
	self assert: stats first equals: 'Damage'.
	self assert: stats second equals: '1200'
]

{ #category : 'tests' }
CGInventoryEncounterTest >> testInventoryEquipsOnlyTheExactObjectsCarriedByTheVerifiedOwner [
	| weapon carried other store legacy primary secondary server encounter |
	weapon := CGWeapon new
			type: CGWeaponType new;
			yourself.
	carried := weapon newInstance.
	other := weapon newInstance.
	store := CIInventoryReadStore new.
	legacy := CIInventoryItemSummary
			item: 'legacy'
			definition: 'equipment'
			name: 'Legacy'.
	store
		replaceRows: {self row: 'same-id' carrying: carried.
				legacy}
		forOwner: 'alice'.
	store replaceRows: {self row: 'same-id' carrying: other} forOwner: 'bob'.
	primary := CGEquipmentSlot primary.
	secondary := CGEquipmentSlot secondary.
	server := self serverFor: {weapon}.
	server
		publish: (CGCatalog new
				registerItem: weapon copy;
				yourself).
	encounter := self
			beginWith: (self
					assignments: {primary -> carried.
							secondary -> other})
			slots: {primary.
					secondary}
			inventory: store
			server: server.
	self assert: encounter gearSet catalogRelease identicalTo: server activeRelease.
	self assert: (server activeRelease catalog includesItem: weapon) equals: false.
	self assert: (encounter equippedItemAt: primary) item identicalTo: weapon.
	self assert: (store carriedObjectsForOwner: 'alice') equals: {carried}.
	self assert: (encounter equippedItemAt: primary) identicalTo: carried.
	self deny: (encounter isMissingAt: primary).
	self assert: (encounter requestedItemAt: secondary) identicalTo: other.
	self assert: (encounter equippedItemAt: secondary) isNil.
	self assert: (encounter isMissingAt: secondary)
]

{ #category : 'tests' }
CGInventoryEncounterTest >> testInventoryForwardsConfirmedActionsAndTheirCauses [
	| weapon carried store slot server encounter signal request completion |
	weapon := CGWeapon new
			type: CGWeaponType new;
			yourself.
	weapon
		gameplayRules: {CGGameplayRuleFixture
					action: [ :event :build :origin | 
						event kind == #vaultCompleted
							ifTrue: [ {CGGameplayEffect
										kind: #reload
										target: origin
										value: nil
										confirms: #reloadCompleted} ]
							ifFalse: [ #() ] ]}.
	carried := weapon newInstance.
	store := CIInventoryReadStore new.
	store replaceRows: {self row: 'weapon' carrying: carried} forOwner: 'alice'.
	slot := CGEquipmentSlot primary.
	server := self serverFor: {weapon}.
	encounter := self
			beginWith: (self assignments: {slot -> carried})
			slots: {slot}
			inventory: store
			server: server.
	signal := CGGameplayEvent
			confirmed: #vaultCompleted
			source: nil
			target: nil
			at: 20.
	request := (encounter receiveConfirmedEvent: signal) first.
	completion := request confirmedAt: 21.
	self assertEmpty: (encounter receiveConfirmedEvent: completion).
	self assert: request target identicalTo: carried.
	self assert: encounter gearSet gameplayOutcomes size equals: 2.
	self
		assert: encounter gearSet gameplayOutcomes last event cause
		identicalTo: request
]

{ #category : 'tests' }
CGInventoryEncounterTest >> testInventoryServiceKeepsCarriedGearAndSavedLoadoutsWithoutALegacyCatalog [
	| service weapon carried definition row padding slot server encounter graph |
	weapon := CGWeapon new
			type: CGWeaponType new;
			yourself.
	carried := weapon newInstance.
	definition := CIInventoryItemDefinition
			id: 'equipped-weapon'
			name: 'Carried weapon'
			icon: nil.
	row := (CIInventoryEquipmentSummary
			item: 'equipped-weapon'
			fromDefinition: definition
			metadata: (Dictionary new
					at: #presentationKind put: 'weapon';
					at: #inventoryTypeCount put: 1;
					at: #equippedSlotIdentifier put: 'RangedWeapon';
					yourself)) withCarriedObject: carried.
	padding := (1 to: 32)
			collect: [ :index | 
				CIInventoryItemSummary
					item: index asString
					definition: 'other'
					name: 'Other' ].
	slot := CGEquipmentSlot primary.
	server := self serverFor: {weapon}.
	service := CIInventoryService new.
	[ service start.
	service replaceReadRows: (padding copyWith: row) forOwner: 'alice'.
	encounter := service
			beginGearEncounterForVerifiedUser: 'alice'
			catalogServer: server
			slots: {slot}
			loadout: (self assignments: {slot -> carried})
			confirmedAt: 0.
	self assert: (encounter equippedItemAt: slot) identicalTo: carried.
	graph := service profileGraphForVerifiedUser: 'alice'.
	self
		assert: ((graph at: 'objects')
				anySatisfy: [ :entry | (entry at: 'id') = 'alice:inventory:gear:toolsWeapons:equipped-weapon' ]).
	self deny: (service createSavedSetFor: 'alice' outfit: false) isNil.
	self
		assertEmpty: (service
				rowsForVerifiedUser: 'bob'
				offset: 0
				limit: 32) ] ensure: [ service stop ]
]

{ #category : 'tests' }
CGInventoryEncounterTest >> testInventorySnapshotKeepsGenericRowsAndStorageAllowance [
	| file row updated store restored |
	file := FileLocator temp
			/ ('catalyst-inventory-' , UUID new asString , '.ston').
	row := CIInventoryItemSummary
			item: 'carried'
			definition: 'item'
			name: 'Carried item'.
	updated := CIInventoryItemSummary
			item: 'added'
			definition: 'item'
			name: 'Added item'.
	[ file
		writeStreamDo: [ :stream | 
			STON
				put: {1.
						Dictionary new
							at: 'alice' put: {row};
							yourself.
						nil}
				onStream: stream ].
	store := CIInventorySnapshotStore at: file.
	self
		assert: ((store allRowsForOwner: 'alice') collect: #itemIdentifier) asArray
		equals: #('carried').
	store
		replaceRows: {row.
				updated}
		forOwner: 'alice'.
	store modStorageAllowance: 9 forOwner: 'alice'.
	restored := CIInventorySnapshotStore at: file.
	self
		assert: ((restored allRowsForOwner: 'alice') collect: #itemIdentifier) asArray
		equals: #('carried' 'added').
	self assert: (restored modStorageAllowanceForOwner: 'alice') equals: 9.
	self assertEmpty: (restored allRowsForOwner: 'bob') ]
		ensure: [ file ensureDelete ]
]

{ #category : 'tests' }
CGInventoryEncounterTest >> testMiningToolsUseBothMainHandheldSlots [
	| rows service store owned target |
	rows := self class miningToolRows.
	store := CIInventoryReadStore new.
	service := CGInventoryService new.
	service instVarNamed: 'readStore' put: store.
	service instVarNamed: 'savedSetsLock' put: Mutex new.
	store replaceRows: rows forOwner: 'mining-test'.
	rows
		do: [ :row | 
			| tool presentation |
			tool := row carriedObject.
			self assert: (tool item isKindOf: CGTool).
			self deny: tool item isWeapon.
			self assert: tool majorAttributeRolls size equals: 1.
			self assert: tool minorAttributeRolls size equals: 1.
			self
				assert: (CGInventoryProfileGraph weaponSlotsFor: row)
				equals: #('MeleeWeapon' 'LeftHandWeapon').
			presentation := CGInventoryItemPresentation on: row.
			self
				assert: (presentation identityFields at: 'handheldToolId')
				equals: row definitionIdentifier.
			self
				assert: (service
						equipItem: row itemIdentifier
						inSlot: 'RangedWeapon'
						forVerifiedUser: 'mining-test'
						openingOnly: true) isNil ].
	target := rows first itemIdentifier.
	self
		assert: (service
				equipItem: target
				inSlot: 'MeleeWeapon'
				forVerifiedUser: 'mining-test'
				openingOnly: true) notNil.
	self
		assert: (service
				equipItem: target
				inSlot: 'LeftHandWeapon'
				forVerifiedUser: 'mining-test'
				openingOnly: true) notNil.
	owned := store equippedSlotsForOwner: 'mining-test' outfit: false.
	self
		assert: owned
		equals: {{'LeftHandWeapon'.
					target}}
]

{ #category : 'tests' }
CGInventoryEncounterTest >> testPagedWeaponCardsIncludeTheThreeCombatStats [
	| catalog item row graph record values equipment |
	catalog := ThatGameCatalog buildCatalog.
	item := (catalog named: 'Tactical .308' among: catalog items) newInstance.
	row := CIInventoryEquipmentSummary
			item: 'weapon-card'
			fromDefinition: (CIInventoryItemDefinition
					id: 'weapon-card'
					name: 'Tactical .308'
					icon: nil)
			metadata: (Dictionary
					newFromPairs: #(#presentationKind 'weapon' #inventoryTypeCount 1)).
	row := row withCarriedObject: item.
	graph := CGInventoryProfileGraph
			pageFor: {row}
			kind: 'equipmentCard'
			keyedBy: #itemIdentifier
			details: false
			next: nil.
	record := (graph at: 'objects')
			detect: [ :entry | (entry at: 'description') = 'equipmentCard' ].
	values := record at: 'values'.
	equipment := (graph at: 'descriptions')
			detect: [ :entry | (entry at: 'id') = 'equipmentCard' ].
	#('damagePerShot' 'roundsPerMinute' 'magazineCapacity' 'weaponModelAsset')
		do: [ :key | self assert: ((equipment at: 'children') includes: key) ].
	self
		assert: ((values at: 'damagePerShot') at: 'value') asNumber
		equals: 403809.5.
	self assert: ((values at: 'roundsPerMinute') at: 'value') asNumber equals: 90.
	self assert: ((values at: 'magazineCapacity') at: 'value') asNumber equals: 7.
	self
		assert: ((values at: 'weaponModelAsset') at: 'value')
		equals: CGTGWeaponModels rifle.
	self deny: (values includesKey: 'damagePerSecond').
	self deny: (values includesKey: 'inspector')
]

{ #category : 'tests' }
CGInventoryEncounterTest >> testPartySignatureAmmoPointsGoToTheVerifiedRecipient [
	| catalog specialization sourceBuild recipientBuild slot signature weapon store source recipient actor defeat award receipt effects |
	catalog := ThatGameCatalog buildCatalog.
	specialization := catalog named: 'Survivalist' among: catalog specializations.
	sourceBuild := CGGearSet equipmentSlots: #().
	sourceBuild
		selectSpecialization: specialization
		perks: {specialization perkNamed: 'Group Signature Ammo Supply'}
		confirmedAt: 0.
	slot := CGEquipmentSlot signature.
	recipientBuild := CGGearSet equipmentSlots: {slot}.
	recipientBuild
		selectSpecialization: specialization
		perks: #()
		confirmedAt: 0.
	signature := specialization signatureWeapon newInstance.
	weapon := (catalog named: 'Police M4' among: catalog items) newInstance.
	store := CIInventoryReadStore new.
	actor := 'bob' copy.
	store replaceRows: {self row: 'signature' carrying: signature} forOwner: actor.
	source := CGInventoryEncounter
			gearSet: sourceBuild
			inventory: store
			forOwner: 'alice'
			at: 0
			loadout: IdentityDictionary new.
	recipient := CGInventoryEncounter
			gearSet: recipientBuild
			inventory: store
			forOwner: actor
			at: 0
			loadout: (self assignments: {slot -> signature}).
	1
		to: 4
		do: [ :time | 
			defeat := CGEnemyDefeatEvent
					confirmed: time
					at: time
					nearby: nil
					facts: {#attacker -> 'alice'.
							#wearerDefeat -> true.
							#defeatingItem -> weapon.
							#targetStatusAffected -> true.
							#partyMembers -> {actor}}
					cause: nil.
			award := (source receiveConfirmedEvent: defeat) first.
			receipt := CGSignatureAmmoPointsEvent
					confirmed: 3
					for: actor
					at: time
					cause: award.
			time = 1
				ifTrue: [ self should: [ source receiveConfirmedEvent: receipt ] raise: Error ].
			effects := source
					receiveConfirmedEvent: receipt
					creditingSignatureAmmoTo: recipient.
			time < 4
				ifTrue: [ self assertEmpty: effects.
					self assert: recipientBuild signatureAmmoPoints equals: time * 3 ] ].
	self assert: sourceBuild signatureAmmoPoints equals: 0.
	self assert: recipientBuild signatureAmmoPoints equals: 0.
	self assert: effects size equals: 1.
	self assert: effects first kind equals: #grantSignatureAmmo.
	self assert: effects first value equals: 1.
	self assert: effects first target identicalTo: signature.
	self
		assertEmpty: (source receiveConfirmedEvent: receipt creditingSignatureAmmoTo: recipient)
]

{ #category : 'tests' }
CGInventoryEncounterTest >> testRemovingAnItemFromInventoryIsAppliedBeforeConfirmedGameplay [
	| gadget item row store slot server encounter assignment use |
	gadget := CGGadget new
			type: CGGadgetType new;
			cooldownDuration: 8;
			yourself.
	item := gadget newInstance.
	row := self row: 'gadget' carrying: item.
	store := CIInventoryReadStore new.
	store replaceRows: {row} forOwner: 'alice'.
	slot := CGEquipmentSlot accepting: CGGadgetType.
	server := self serverFor: {gadget}.
	assignment := self assignments: {slot -> item}.
	encounter := self
			beginWith: assignment
			slots: {slot}
			inventory: store
			server: server.
	self assert: (encounter gearSet gadgetCooldownRemainingFor: item) equals: 8.
	store replaceRows: #() forOwner: 'alice'.
	self assert: (encounter isMissingAt: slot).
	use := CGGameplayEvent
			confirmed: #gadgetDeployed
			source: item
			target: nil
			at: 30.
	self should: [ encounter receiveConfirmedEvent: use ] raise: Error.
	self assert: (encounter gearSet configuredItemAt: slot) isNil.
	self assert: (encounter gearSet gadgetCooldownRemainingFor: item) isNil.
	self assert: encounter gearSet confirmedServerTime equals: 20.
	self assertEmpty: encounter gearSet gameplayOutcomes.
	store replaceRows: {row} forOwner: 'alice'.
	encounter refreshCarriedItemsAt: 32.
	self assert: (encounter equippedItemAt: slot) isNil.
	encounter applyLoadout: assignment confirmedAt: 33.
	self assert: (encounter equippedItemAt: slot) identicalTo: item.
	self assert: (encounter gearSet gadgetCooldownRemainingFor: item) equals: 8
]

{ #category : 'tests' }
CGInventoryEncounterTest >> testSurveyProjectorUsesAuxiliarySlot [
	| catalog projector key row store service id |
	key := 'tool.building.surveyProjector'.
	catalog := ThatGameCatalog buildCatalog.
	projector := catalog items detect: [ :tool | tool catalogKey = key asSymbol ].
	self assert: projector isAuxiliary.
	id := 'survey-projector-test'.
	row := (CIInventoryEquipmentSummary
			item: id
			fromDefinition: (CIInventoryItemDefinition
					id: key
					name: projector label
					icon: nil)
			metadata: (Dictionary
					newFromPairs: #(#presentationKind 'tool' #inventoryTypeCount 1)))
			withCarriedObject: (projector newInstanceAtLevel: 1 tier: CGItemTier standard).
	self
		assert: ((CGInventoryItemPresentation on: row) identityFields at: 'handheldToolId')
		equals: key.
	self
		assert: ((CGInventoryItemPresentation on: row) identityFields at: 'optimalRangeMetres')
		equals: 100.0.
	self
		assert: (CGInventoryProfileGraph weaponSlotsFor: row)
		equals: #('RangedWeapon').
	store := CIInventoryReadStore new.
	service := CGInventoryService new.
	service instVarNamed: 'readStore' put: store.
	service instVarNamed: 'savedSetsLock' put: Mutex new.
	store replaceRows: {row} forOwner: 'surveyor'.
	self
		assert: (service
				equipItem: id
				inSlot: 'MeleeWeapon'
				forVerifiedUser: 'surveyor'
				openingOnly: true) isNil.
	self
		assert: (service
				equipItem: id
				inSlot: 'RangedWeapon'
				forVerifiedUser: 'other-owner'
				openingOnly: true) isNil.
	self
		assert: (service
				equipItem: id
				inSlot: 'RangedWeapon'
				forVerifiedUser: 'surveyor'
				openingOnly: true) notNil.
	self
		assert: (store equippedSlotsForOwner: 'surveyor' outfit: false)
		equals: {{'RangedWeapon'.
					id}}
]

{ #category : 'tests' }
CGInventoryEncounterTest >> testTalentDescriptionsUsePvEValuesAndKeepAuthoredCombatText [
	| catalog flagged slots |
	catalog := ThatGameCatalog buildCatalog.
	flagged := catalog talents
			select: [ :talent | (talent comment ifNil: [ '' ]) asLowercase includesSubstring: 'pvp' ].
	slots := (catalog classifiedSets flatCollect: #slotUpgrades) collect: #talent.
	self assert: flagged notEmpty.
	flagged
		do: [ :talent |
			| description |
			description := CGInventoryTalentDescription for: talent.
			self assert: description notNil.
			self deny: description isEmpty.
			self
				deny: ((description asLowercase includesSubstring: 'pvp')
						or: [ description asLowercase includesSubstring: 'pve' ]).
			self
				assert: (talent gameplayRules notEmpty or: [ slots identityIncludes: talent ]) ].
	#(#('Glass Cannon' 'All damage you deal is amplified by 25%. All damage you take is amplified by 50%.' '20% in PvP') #('Process Refinery' 'With four Foundry Bulwark pieces and the set''s chest equipped, Makeshift Repairs completes in five seconds.' 'eight seconds in PvP') #('Perfect Brazen' 'Hit one enemy with at least 4 pellets to amplify the next shot by 1% per pellet, counting up to 8 pellets.' '3% per pellet in PvP'))
		do: [ :example |
			| talent |
			talent := catalog named: example first among: catalog talents.
			self assert: (talent comment asString includesSubstring: example third).
			self
				assert: (CGInventoryTalentDescription for: talent)
				equals: example second ]
]
