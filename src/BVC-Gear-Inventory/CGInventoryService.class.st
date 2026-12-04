"
Gear-backed Inventory service. Wearable equipment replies describe the persisted owned loadout.
"
Class {
	#name : 'CGInventoryService',
	#superclass : 'CIInventoryService',
	#category : 'BVC-Gear-Inventory',
	#package : 'BVC-Gear-Inventory'
}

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
	| slot |
	(row isKindOf: CIInventoryGearSummary) ifFalse: [ ^ nil ].
	slot := row gearSlotIdentifier.
	((#('Mask' 'Backpack' 'Chest' 'Gloves' 'KneePads') includes: slot)
		and: [ row permitsCapturedEquipmentSlot: slot ]) ifFalse: [ ^ nil ].
	^ slot
]
