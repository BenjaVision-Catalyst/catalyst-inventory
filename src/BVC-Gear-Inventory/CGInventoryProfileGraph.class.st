"
Projects wearable slots and their owned choices into the game inventory.
"
Class {
	#name : 'CGInventoryProfileGraph',
	#superclass : 'CIInventoryProfileGraph',
	#category : 'BVC-Gear-Inventory',
	#package : 'BVC-Gear-Inventory'
}

{ #category : 'projection' }
CGInventoryProfileGraph class >> addInspector: id summary: summary sections: sections descriptions: descriptions objects: objects [
	| values children |
	values := Dictionary new.
	children := sections
			withIndexCollect: [ :section :priority |
				| sectionId relationId relation fields |
				relationId := id , ':' , section first , ':section'.
				sectionId := section first = 'classifiedSet'
						ifTrue: [ 'gear:classifiedSet:' , section fourth ]
						ifFalse: [ id , ':' , section first ].
				relation := self
						relation: relationId
						from: (MAToOneRelationDescription new
								label: section second;
								priority: (section first = 'classifiedSet' ifTrue: [ 0 ] ifFalse: [ priority * 10 ]);
								yourself)
						to: sectionId.
				(relation at: 'properties')
					at: 'metadata:ciCard'
					put: (self atomFor: section first).
				descriptions add: relation.
				(section first ~= 'classifiedSet'
					or: [ objects noneSatisfy: [ :record | (record at: 'id') = sectionId ] ])
					ifTrue: [ fields := self
								addInspectorRows: section third
								in: sectionId
								kind: section first
								descriptions: descriptions
								objects: objects.
						descriptions
							add: (self
									container: sectionId
									children: fields
									properties: Dictionary new) ].
				values at: relationId put: (self atom: 'reference' value: sectionId).
				relationId ].
	summary
		ifNotEmpty: [ children := #('itemSummary') , children asArray.
			values at: 'itemSummary' put: (self atomFor: summary) ].
	descriptions
		add: (self
				container: id
				children: children asArray
				properties: Dictionary new).
	objects
		add: (self
				object: id
				description: id
				values: values).
	^ self atom: 'reference' value: id
]

{ #category : 'building graphs' }
CGInventoryProfileGraph class >> addInspectorRows: rows in: id kind: kind descriptions: descriptions objects: objects [
	| values fields |
	values := Dictionary new.
	fields := rows
			withIndexCollect: [ :row :index |
				| key field metadata descriptor labels |
				key := id , ':' , index asString.
				descriptor := row second isNumber
						ifTrue: [ MANumberDescription new ]
						ifFalse: [ MAStringDescription new ].
				field := self
						field: key
						from: (descriptor
								label: row first;
								priority: index;
								yourself).
				metadata := field at: 'properties'.
				labels := row last isDictionary
						ifTrue: [ row last at: 'numberLabels' ifAbsent: [ nil ] ].
				labels
					ifNotNil: [ metadata at: 'metadata:ciNumberLabels' put: (self atomFor: labels) ].
				kind = 'classifiedSet'
					ifTrue: [ metadata at: 'metadata:ciSetRow' put: (self atomFor: row third).
						metadata at: 'metadata:ciSetPieces' put: (self atomFor: row fourth).
						row fifth
							ifNotEmpty: [ metadata at: 'metadata:ciSetSlot' put: (self atomFor: row fifth) ] ].
				kind = 'meters'
					ifTrue: [ metadata at: 'metadata:ciHandlingMaximum' put: (self atomFor: row third) ].
				kind = 'falloff'
					ifTrue: [ metadata at: 'metadata:ciDistanceMetres' put: (self atomFor: row third) ].
				row size - (labels ifNil: [ 0 ] ifNotNil: [ 1 ]) = 6
					ifTrue: [ row fifth
							ifNotEmpty: [ :category | metadata at: 'metadata:ciAttributeType' put: (self atomFor: category) ].
						metadata
							at: 'metadata:ciAttributeIdentifier'
							put: (self atomFor: row sixth).
						(row fourth notNil and: [ row fourth > 0 ])
							ifTrue: [ metadata
									at: 'metadata:ciMeterMillionths'
									put: (self atomFor: (row third / row fourth * 1000000) rounded) ] ].
				values at: key put: (self atomFor: row second).
				descriptions add: field.
				key ].
	objects
		add: (self
				object: id
				description: id
				values: values).
	^ fields asArray
]

{ #category : 'projection' }
CGInventoryProfileGraph class >> addItemPresentationForRows: rows descriptions: descriptions objects: objects [
	| index projections cards |
	self addItemPresentationSchemaTo: descriptions.
	index := Dictionary new.
	rows do: [ :row | index at: row itemIdentifier put: row ].
	projections := Dictionary new.
	cards := objects
			select: [ :record | (record at: 'description') = 'equipmentCard' ].
	cards
		do: [ :card |
			| values id projection |
			values := card at: 'values'.
			id := (values at: 'itemIdentifier') at: 'value'.
			((values at: 'isEmptySlot' ifAbsent: [ nil ])
				ifNil: [ false ]
				ifNotNil: [ :atom | atom at: 'value' ])
				ifFalse: [ (index at: id ifAbsent: [ nil ])
						ifNotNil: [ :row |
							projection := projections
									at: id
									ifAbsentPut: [ self
											presentationValuesFor: row
											id: 'gear:' , id
											descriptions: descriptions
											objects: objects ].
							values addAll: projection deepCopy ] ] ]
]

{ #category : 'projection' }
CGInventoryProfileGraph class >> addItemPresentationSchemaTo: descriptions [
	| equipment children |
	equipment := descriptions detect: [ :node | (node at: 'id') = 'equipmentCard' ].
	children := equipment at: 'children'.
	#('inspectorCategory' 'inspectorManufacturer' 'weaponModelAsset' 'handheldToolId' 'inspectorArmour' 'gearLevel' 'itemArmor' 'inspectorConsumableIcon' 'classifiedSetKey' 'classifiedSetSubstitute' 'damagePerShot' 'roundsPerMinute' 'magazineCapacity' 'itemSummary')
		do: [ :id | 
			| entry |
			entry := (#('inspectorArmour' 'gearLevel' 'itemArmor' 'damagePerShot' 'roundsPerMinute' 'magazineCapacity')
					includes: id)
					ifTrue: [ MANumberDescription new ]
					ifFalse: [ id = 'classifiedSetSubstitute'
							ifTrue: [ MABooleanDescription new ]
							ifFalse: [ MAStringDescription new ] ].
			entry label: id.
			id = 'itemSummary' ifTrue: [ entry priority: 5 ].
			descriptions add: (self field: id from: entry) ].
	descriptions
		add: (self
				container: 'gearInspector'
				children: #()
				properties: Dictionary new).
	descriptions
		add: (self
				relation: 'inspector'
				from: (MAToOneRelationDescription new
						label: 'Inspector';
						yourself)
				to: 'gearInspector').
	equipment
		at: 'children'
		put: children
				, #('inspectorCategory' 'inspectorManufacturer' 'weaponModelAsset' 'handheldToolId' 'inspectorArmour' 'gearLevel' 'itemArmor' 'inspectorConsumableIcon' 'classifiedSetKey' 'classifiedSetSubstitute' 'damagePerShot' 'roundsPerMinute' 'magazineCapacity' 'inspector')
]

{ #category : 'projection' }
CGInventoryProfileGraph class >> addResourceFallbackTo: graph for: identity [
	| descriptions objects section |
	descriptions := graph at: 'descriptions'.
	section := descriptions
			detect: [ :node | (node at: 'id') = 'resourcesSection' ].
	section
		at: 'children'
		put: ((section at: 'children') copyWith: 'otherResources').
	graph
		at: 'descriptions'
		put: (descriptions
				copyWith: (self
						relation: 'otherResources'
						from: (MAToManyRelationDescription new
								label: 'Other resources';
								group: 'Other resources';
								priority: 1000;
								yourself)
						to: 'resourceStack')).
	objects := graph at: 'objects'.
	section := objects
			detect: [ :node | (node at: 'id') = (identity , ':inventory:resources') ].
	(section at: 'values')
		at: 'otherResources'
		put: (self atom: 'array' value: #())
]

{ #category : 'projection' }
CGInventoryProfileGraph class >> applyEquipmentCountsFrom: rows to: graph for: identity [
	| counts objects cards gear |
	counts := Bag new.
	rows do: [ :row | counts addAll: (self equipmentSlotsFor: row) ].
	objects := graph at: 'objects'.
	cards := Dictionary new.
	objects
		do: [ :record | cards at: (record at: 'id') put: (record at: 'values') ].
	gear := cards at: identity , ':inventory:gear'.
	#('toolsWeapons' 'equippedGear')
		do: [ :section |
			((gear at: section) at: 'value')
				do: [ :ref |
					| values slot |
					values := cards at: (ref at: 'value').
					slot := (values at: 'equipmentSlotIdentifier') at: 'value'.
					values
						at: 'inventoryTypeCount'
						put: (self atomFor: (counts occurrencesOf: slot)) ] ]
]

{ #category : 'projection' }
CGInventoryProfileGraph class >> compactOpeningGraph: graph [
	| objects fields |
	"Opening still carries item identity, slot counts and equipped models. Item details are available separately."
	fields := #('inspector' 'modSlots' 'offensiveAttributes' 'defensiveAttributes' 'utilityAttributes' 'itemSummary').
	objects := (graph at: 'objects')
			reject: [ :object | (object at: 'id') beginsWith: 'gear:' ].
	(objects select: [ :object | (object at: 'description') = 'equipmentCard' ])
		do: [ :card | fields do: [ :field | (card at: 'values') removeKey: field ifAbsent: [  ] ] ].
	^ graph
		at: 'objects' put: objects;
		at: 'descriptions'
			put: ((graph at: 'descriptions')
					reject: [ :description | (description at: 'id') beginsWith: 'gear:' ]);
		yourself
]

{ #category : 'projection' }
CGInventoryProfileGraph class >> descriptionForField: field [
	(#(isFavorite isJunk isProficient) includes: field)
		ifTrue: [ ^ MABooleanDescription new
				accessor: field;
				label: field asString;
				yourself ].
	field = #requiredPlayerLevel
		ifTrue: [ ^ MANumberDescription new
				accessor: field;
				label: 'Required player level';
				yourself ].
	^ super descriptionForField: field
]

{ #category : 'projection' }
CGInventoryProfileGraph class >> encodeReply: graph [
	^ self
		encodeReply: graph
		maximumGraphBytes: 2097152
		maximumReplyBytes: 262144
]

{ #category : 'projection' }
CGInventoryProfileGraph class >> enrichPage: objects descriptions: descriptions rows: rows kind: kind details: includeDetails [
	kind = 'equipmentCard' ifFalse: [ ^ self ].
	self addItemPresentationSchemaTo: descriptions.
	(objects select: [ :record | (record at: 'description') = kind ])
		with: rows
		do: [ :record :row |
			| fields |
			fields := includeDetails
					ifTrue: [ self
							presentationValuesFor: row
							id: 'gear:' , row itemIdentifier
							descriptions: descriptions
							objects: objects ]
					ifFalse: [ self
							summaryValuesFor: row
							id: 'gear:' , row itemIdentifier
							objects: objects ].
			(record at: 'values') addAll: fields ]
]

{ #category : 'projection' }
CGInventoryProfileGraph class >> equipmentCardsFor: slots kind: kind owned: items [
	| cards |
	cards := super
			equipmentCardsFor: slots
			kind: kind
			owned: items.
	cards
		with: slots
		do: [ :card :spec | card at: 'equipmentSlotIdentifier' put: spec first ].
	^ cards
]

{ #category : 'projection' }
CGInventoryProfileGraph class >> equipmentSlotsFor: row [
	| wearable |
	row isModItem ifTrue: [ ^ #('ModStorage') ].
	wearable := self wearableSlotFor: row.
	^ wearable ifNil: [ self weaponSlotsFor: row ] ifNotNil: [ {wearable} ]
]

{ #category : 'projection' }
CGInventoryProfileGraph class >> forVerifiedUser: identity rows: rows savedSets: sets [
	^ self
		forVerifiedUser: identity
		summaryRows: rows
		ownedRows: rows
		savedSets: sets
]

{ #category : 'projection' }
CGInventoryProfileGraph class >> forVerifiedUser: identity rows: rows savedSets: sets modStorageAllowance: allowance [
	| graph visibleRows |
	visibleRows := rows first: (rows size min: 32).
	visibleRows := visibleRows
			, ((rows allButFirst: visibleRows size) select: #isEquippedEquipment).
	graph := self
			forVerifiedUser: identity
			summaryRows: visibleRows
			ownedRows: rows
			savedSets: sets.
	self
		addModStorageTo: graph
		for: identity
		count: (rows count: #isModItem)
		allowance: allowance.
	^ graph
]

{ #category : 'projection' }
CGInventoryProfileGraph class >> forVerifiedUser: identity summaryRows: visibleRows ownedRows: ownedRows savedSets: sets [
	| graph descriptions equipment objects index slots choices ownedIds |
	graph := super
			forVerifiedUser: identity
			rows: visibleRows
			savedSets: sets.
	descriptions := (graph at: 'descriptions') asOrderedCollection.
	equipment := descriptions
			detect: [ :entry | (entry at: 'id') = 'equipmentCard' ].
	equipment
		at: 'children'
		put: ((equipment at: 'children') copyWith: 'compatibleEquipment').
	descriptions
		add: (self
				relation: 'compatibleEquipment'
				from: (MAToManyRelationDescription new label: 'Compatible equipment')
				to: 'equipmentCard').
	objects := (graph at: 'objects') asOrderedCollection.
	index := Dictionary new.
	objects do: [ :entry | index at: (entry at: 'id') put: (entry at: 'values') ].
	slots := index at: identity , ':inventory:gear'.
	choices := Dictionary new.
	ownedIds := Dictionary new.
	ownedRows
		do: [ :row |
			(self equipmentSlotsFor: row)
				do: [ :slot | (choices at: slot ifAbsentPut: [ OrderedCollection new ]) add: row ] ].
	#('toolsWeapons' 'equippedGear')
		do: [ :section |
			((slots at: section) at: 'value')
				do: [ :ref |
					| card slot candidates links |
					card := index at: (ref at: 'value').
					slot := (card at: 'equipmentSlotIdentifier') at: 'value'.
					candidates := choices at: slot ifAbsent: [ #() ].
					links := candidates
							collect: [ :row |
								| choiceId |
								choiceId := ownedIds
										at: row itemIdentifier
										ifAbsentPut: [ | id |
											id := identity , ':inventory:ownedEquipment:' , row itemIdentifier.
											self
												addRecord: id
												kind: 'equipmentCard'
												values: (self
														valuesFor: row
														fields: (self recordFieldsFor: 'equipmentCard'))
												to: objects.
											id ].
								self atom: 'reference' value: choiceId ].
					card
						at: 'compatibleEquipment'
						put: (self atom: 'array' value: links asArray).
					card at: 'inventoryTypeCount' put: (self atomFor: candidates size) ] ].
	self
		addItemPresentationForRows: visibleRows , ownedRows
		descriptions: descriptions
		objects: objects.
	graph
		at: 'descriptions' put: descriptions asArray;
		at: 'objects' put: objects asArray.
	^ graph
]

{ #category : 'projection' }
CGInventoryProfileGraph class >> presentationValuesFor: row id: itemId descriptions: descriptions objects: objects [
	| presentation fields sections |
	presentation := CGInventoryItemPresentation on: row.
	presentation isAvailable ifFalse: [ ^ Dictionary new ].
	fields := presentation tileFields.
	fields addAll: presentation identityFields.
	fields := fields collect: [ :value | self atomFor: value ].
	presentation modSlots
		ifNotEmpty: [ :slots |
			fields
				at: 'modSlots'
				put: (self
						modSlotReferences: slots
						for: itemId
						objects: objects) ].
	sections := presentation inspectorSections.
	fields
		at: 'inspector'
		put: (self
				addInspector: itemId , ':inspector'
				summary: presentation summary
				sections: sections
				descriptions: descriptions
				objects: objects).
	^ fields
]

{ #category : 'projection' }
CGInventoryProfileGraph class >> recordFieldsFor: kind [
	| fields |
	fields := super recordFieldsFor: kind.
	^ kind = 'equipmentCard'
		ifTrue: [ fields
				, #(equipmentSlotIdentifier gearSlotIdentifier requiredPlayerLevel isFavorite isJunk isProficient) ]
		ifFalse: [ fields ]
]

{ #category : 'projection' }
CGInventoryProfileGraph class >> summaryValuesFor: row id: itemId objects: objects [
	| presentation fields |
	presentation := CGInventoryItemPresentation on: row.
	presentation isAvailable ifFalse: [ ^ Dictionary new ].
	fields := presentation tileFields.
	fields addAll: presentation identityFields.
	fields := fields collect: [ :value | self atomFor: value ].
	presentation modSlots
		ifNotEmpty: [ :slots |
			fields
				at: 'modSlots'
				put: (self
						modSlotReferences: slots
						for: itemId
						objects: objects) ].
	^ fields
]

{ #category : 'projection' }
CGInventoryProfileGraph class >> weaponSlotsFor: row [
	| instance item slots |
	(row isKindOf: CIInventoryEquipmentSummary) ifFalse: [ ^ #() ].
	instance := row carriedObject.
	(instance isKindOf: CGItemInstance) ifFalse: [ ^ #() ].
	item := instance item.
	row presentationKind = 'tool'
		ifTrue: [ ((item isKindOf: CGTool) and: [ item isWeapon not ]) ifFalse: [ ^ #() ].
			slots := item isAuxiliary
					ifTrue: [ #('RangedWeapon') ]
					ifFalse: [ #('MeleeWeapon' 'LeftHandWeapon') ] ]
		ifFalse: [ (row presentationKind = 'weapon'
				and: [ item isWeapon and: [ (item isKindOf: CGSignatureWeapon) not ] ])
				ifFalse: [ ^ #() ].
			slots := item type label = 'Pistol'
					ifTrue: [ #('RangedWeapon') ]
					ifFalse: [ #('MeleeWeapon' 'LeftHandWeapon') ] ].
	^ slots select: [ :slot | row permitsCapturedEquipmentSlot: slot ]
]

{ #category : 'projection' }
CGInventoryProfileGraph class >> wearableSlotFor: row [
	| slot |
	(row isKindOf: CIInventoryGearSummary) ifFalse: [ ^ nil ].
	slot := row gearSlotIdentifier.
	((#('Mask' 'Backpack' 'Chest' 'Gloves' 'KneePads') includes: slot)
		and: [ row permitsCapturedEquipmentSlot: slot ]) ifFalse: [ ^ nil ].
	^ slot
]
