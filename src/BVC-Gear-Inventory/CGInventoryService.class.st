"
Gear-backed Inventory service. Wearable equipment replies describe the persisted owned loadout.
"
Class {
	#name : 'CGInventoryService',
	#superclass : 'CIInventoryService',
	#category : 'BVC-Gear-Inventory',
	#package : 'BVC-Gear-Inventory'
}

{ #category : 'migration' }
CGInventoryService >> backfillWeaponModelsFor: identity usingCatalog: aCatalog [
	| definitions |
	definitions := Dictionary new.
	(aCatalog items select: #isWeapon)
		do: [ :weapon | 
			definitions
				at: {weapon label.
						weapon type label}
				put: weapon ].
	^ savedSetsLock
		critical: [ | replacements changed |
			changed := 0.
			replacements := (readStore allRowsForOwner: identity)
					collect: [ :row | 
						| instance definition |
						instance := row carriedObject.
						((instance isKindOf: CGItemInstance)
							and: [ instance item isWeapon and: [ instance weaponModelAssetPath isNil ] ])
							ifTrue: [ definition := definitions
										at: {instance item label.
												instance type label}
										ifAbsent: [ self
												error: 'Unmatched legacy weapon: ' , instance item label ].
								changed := changed + 1.
								row withCarriedObject: (instance copy adoptWeaponModelFrom: definition) ]
							ifFalse: [ row ] ].
			changed > 0
				ifTrue: [ readStore replaceRows: replacements forOwner: identity ].
			changed ]
]

{ #category : 'gear loadout' }
CGInventoryService >> encodeOpeningProfileReply: graph [
	| reply |
	reply := CGInventoryProfileGraph
			encodeReply: graph
			maximumGraphBytes: 2097152
			maximumReplyBytes: 4080.
	reply ifNotNil: [ ^ reply ].
	^ CGInventoryProfileGraph
		encodeReply: (CGInventoryProfileGraph compactOpeningGraph: graph)
		maximumGraphBytes: 2097152
		maximumReplyBytes: 4080
]

{ #category : 'gear loadout' }
CGInventoryService >> encodeProfileReply: graph [
	^ CGInventoryProfileGraph encodeReply: graph
]

{ #category : 'gear loadout' }
CGInventoryService >> equipItem: identifier inSlot: slot forVerifiedUser: identity [
	^ self
		equipItem: identifier
		inSlot: slot
		forVerifiedUser: identity
		openingOnly: false
]

{ #category : 'gear loadout' }
CGInventoryService >> equipItem: identifier inSlot: slot forVerifiedUser: identity openingOnly: compact [
	^ savedSetsLock
		critical: [ | rows item wearable changed reply |
			rows := readStore allRowsForOwner: identity.
			item := rows
					detect: [ :row | row itemIdentifier = identifier ]
					ifNone: [ ^ nil ].
			wearable := self wearableSlotFor: item.
			(wearable = slot
				or: [ (CGInventoryProfileGraph weaponSlotsFor: item) includes: slot ])
				ifFalse: [ ^ nil ].
			changed := item equippedSlotIdentifier = slot
					ifTrue: [ rows ]
					ifFalse: [ readStore
							rowsAfterEquipping: {{slot.
										identifier}}
							forOwner: identity
							outfit: false ].
			reply := compact
					ifTrue: [ self
							encodeOpeningProfileReply: (self
									openingGraphFor: identity
									rows: changed
									savedSets: (readStore savedSetsForOwner: identity)) ]
					ifFalse: [ self
							encodeProfileReply: (self
									profileGraphFor: identity
									rows: changed
									savedSets: (readStore savedSetsForOwner: identity)) ].
			(reply notNil and: [ changed ~~ rows ])
				ifTrue: [ readStore replaceRows: changed forOwner: identity ].
			reply ]
]

{ #category : 'gear loadout' }
CGInventoryService >> equipWearableItem: identifier forVerifiedUser: identity [
	^ savedSetsLock
		critical: [ | rows item slot changed reply |
			rows := readStore allRowsForOwner: identity.
			item := rows
					detect: [ :row | row itemIdentifier = identifier ]
					ifNone: [ ^ nil ].
			slot := self wearableSlotFor: item.
			slot ifNil: [ ^ nil ].
			item equippedSlotIdentifier = slot
				ifTrue: [ ^ self wearableLoadoutReplyForRows: rows ].
			changed := readStore
					rowsAfterEquipping: {{slot.
								identifier}}
					forOwner: identity
					outfit: false.
			reply := self wearableLoadoutReplyForRows: changed.
			reply ifNotNil: [ readStore replaceRows: changed forOwner: identity ].
			reply ]
]

{ #category : 'reading' }
CGInventoryService >> itemDetailsFor: itemId forVerifiedUser: identity [
	| row graph |
	row := savedSetsLock
			critical: [ (readStore allRowsForOwner: identity)
					detect: [ :each | each itemIdentifier = itemId ]
					ifNone: [ nil ] ].
	row ifNil: [ ^ nil ].
	((row isKindOf: CIInventoryEquipmentSummary) or: [ row isModItem ])
		ifFalse: [ ^ nil ].
	graph := CGInventoryProfileGraph
			pageFor: {row}
			kind: 'equipmentCard'
			keyedBy: [ :ignored | identity , ':inventory:ownedEquipment:' , itemId ]
			details: true
			next: nil.
	^ CGInventoryProfileGraph
		encodeReply: graph
		maximumGraphBytes: 131072
		maximumReplyBytes: 4080
]

{ #category : 'projection' }
CGInventoryService >> openingGraphFor: identity rows: rows savedSets: sets [
	| graph |
	graph := CGInventoryProfileGraph
			forVerifiedUser: identity
			summaryRows: (rows
					select: [ :row | row isEquippedEquipment or: [ row isKindOf: CIInventoryApparelItemSummary ] ])
			ownedRows: #()
			savedSets: sets.
	CGInventoryProfileGraph
		addModStorageTo: graph
		for: identity
		count: (rows count: #isModItem)
		allowance: (readStore modStorageAllowanceForOwner: identity).
	CGInventoryProfileGraph addResourceFallbackTo: graph for: identity.
	CGInventoryProfileGraph
		applyEquipmentCountsFrom: rows
		to: graph
		for: identity.
	^ graph
]

{ #category : 'reading' }
CGInventoryService >> pageFor: scope after: cursor forVerifiedUser: identity [
	| rows |
	scope = 'resources'
		ifTrue: [ ^ super
				pageFor: scope
				after: cursor
				forVerifiedUser: identity ].
	(#('MeleeWeapon' 'LeftHandWeapon' 'RangedWeapon' 'Mask' 'Backpack' 'Chest' 'Gloves' 'KneePads' 'ModStorage')
		includes: scope) ifFalse: [ ^ nil ].
	rows := savedSetsLock
			critical: [ (readStore allRowsForOwner: identity)
					select: [ :row | (CGInventoryProfileGraph equipmentSlotsFor: row) includes: scope ] ].
	^ self
		encodedPageOf: rows
		kind: 'equipmentCard'
		after: cursor
		orderedBy: #itemIdentifier
		identifiedBy: [ :row | identity , ':inventory:ownedEquipment:' , row itemIdentifier ]
		graph: CGInventoryProfileGraph
]

{ #category : 'gear loadout' }
CGInventoryService >> profileGraphFor: identity rows: rows savedSets: sets [
	^ CGInventoryProfileGraph
		forVerifiedUser: identity
		rows: rows
		savedSets: sets
		modStorageAllowance: (readStore modStorageAllowanceForOwner: identity)
]

{ #category : 'gear loadout' }
CGInventoryService >> profileGraphForVerifiedUser: identity [
	^ super profileGraphForVerifiedUser: identity
]

{ #category : 'gear loadout' }
CGInventoryService >> wearableLoadoutForVerifiedUser: identity [
	^ savedSetsLock
		critical: [ self wearableLoadoutReplyForRows: (readStore allRowsForOwner: identity) ]
]

{ #category : 'gear loadout' }
CGInventoryService >> wearableLoadoutReplyForRows: rows [
	| view bytes |
	view := OrderedCollection new.
	rows
		do: [ :row |
			(self wearableSlotFor: row)
				ifNotNil: [ :slot |
					view
						add: {row itemIdentifier.
								row displayName.
								slot.
								row equippedSlotIdentifier = slot} ] ].
	bytes := (STONJSON
			toString: {1.
					view asArray}) utf8Encoded.
	^ bytes size <= 1048576 ifTrue: [ bytes ]
]

{ #category : 'gear loadout' }
CGInventoryService >> wearableSlotFor: row [
	^ CGInventoryProfileGraph wearableSlotFor: row
]
