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
CGInventoryProfileGraph class >> forVerifiedUser: identity rows: rows savedSets: savedSets [
	| graph descriptions cards objects choices group values slot refs choiceId |
	graph := super
			forVerifiedUser: identity
			rows: rows
			savedSets: savedSets.
	descriptions := (graph at: 'descriptions') asOrderedCollection.
	cards := descriptions detect: [ :entry | (entry at: 'id') = 'equipmentCard' ].
	cards
		at: 'children'
		put: ((cards at: 'children') copyWith: 'compatibleEquipment').
	descriptions
		add: (self
				relation: 'compatibleEquipment'
				from: (MAToManyRelationDescription new label: 'Compatible equipment')
				to: 'equipmentCard').
	objects := (graph at: 'objects') asOrderedCollection.
	choices := Dictionary new.
	rows
		do: [ :row |
			slot := self wearableSlotFor: row.
			slot
				ifNotNil: [ (choices at: slot ifAbsentPut: [ OrderedCollection new ]) add: row ] ].
	group := objects
			detect: [ :entry | (entry at: 'id') = (identity , ':inventory:gear') ].
	refs := ((group at: 'values') at: 'equippedGear') at: 'value'.
	refs
		do: [ :reference |
			| card cardValues candidates links |
			card := objects
					detect: [ :object | (object at: 'id') = (reference at: 'value') ].
			cardValues := card at: 'values'.
			slot := (cardValues at: 'equipmentSlotIdentifier') at: 'value'.
			candidates := choices at: slot ifAbsent: [ #() ].
			links := candidates
					collect: [ :row |
						choiceId := (card at: 'id') , ':owned:' , row itemIdentifier.
						values := self
								valuesFor: row
								fields: (self recordFieldsFor: 'equipmentCard').
						self
							addRecord: choiceId
							kind: 'equipmentCard'
							values: values
							to: objects.
						self atom: 'reference' value: choiceId ].
			cardValues
				at: 'compatibleEquipment'
				put: (self atom: 'array' value: links asArray) ].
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
CGInventoryProfileGraph class >> wearableSlotFor: row [
	| slot |
	(row isKindOf: CIInventoryGearSummary) ifFalse: [ ^ nil ].
	slot := row gearSlotIdentifier.
	((#('Mask' 'Backpack' 'Chest' 'Gloves' 'KneePads') includes: slot)
		and: [ row permitsCapturedEquipmentSlot: slot ]) ifFalse: [ ^ nil ].
	^ slot
]
