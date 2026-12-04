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
CGInventoryProfileGraph class >> encodeReply: graph [
	^ self
		encodeReply: graph
		maximumGraphBytes: 2097152
		maximumReplyBytes: 262144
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
			| wearable destinations |
			wearable := self wearableSlotFor: row.
			destinations := wearable
					ifNil: [ self weaponSlotsFor: row ]
					ifNotNil: [ {wearable} ].
			destinations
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
					section = 'toolsWeapons'
						ifTrue: [ card at: 'inventoryTypeCount' put: (self atomFor: candidates size) ] ] ].
	graph
		at: 'descriptions' put: descriptions asArray;
		at: 'objects' put: objects asArray.
	^ graph
]

{ #category : 'projection' }
CGInventoryProfileGraph class >> recordFieldsFor: kind [
	| fields |
	fields := super recordFieldsFor: kind.
	^ kind = 'equipmentCard'
		ifTrue: [ fields copyWith: #equipmentSlotIdentifier ]
		ifFalse: [ fields ]
]

{ #category : 'projection' }
CGInventoryProfileGraph class >> weaponSlotsFor: row [
	| instance weapon slots |
	((row isKindOf: CIInventoryEquipmentSummary)
		and: [ row presentationKind = 'weapon' ]) ifFalse: [ ^ #() ].
	instance := row carriedObject.
	(instance isKindOf: CGItemInstance) ifFalse: [ ^ #() ].
	weapon := instance item.
	(weapon isWeapon and: [ (weapon isKindOf: CGSignatureWeapon) not ])
		ifFalse: [ ^ #() ].
	slots := weapon type label = 'Pistol'
			ifTrue: [ #('RangedWeapon') ]
			ifFalse: [ #('MeleeWeapon' 'LeftHandWeapon') ].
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
