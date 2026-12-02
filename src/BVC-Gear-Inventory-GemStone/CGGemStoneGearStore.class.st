Class {
	#name : #CGGemStoneGearStore,
	#superclass : #Object,
	#instVars : [
		'catalogServer',
		'inventory',
		'encounters'
	],
	#category : #BVC-Gear-Inventory-GemStone
}

{ #category : #installation }
CGGemStoneGearStore class >> installedIn: aSymbolDictionary [
  ^ aSymbolDictionary at: #CatalystGearStore ifAbsent: [ nil ]
]

{ #category : #installation }
CGGemStoneGearStore class >> installIn: aSymbolDictionary [
  System inTransaction ifFalse: [ self error: 'Install the GemStone Gear store inside the caller transaction' ].
  ^ aSymbolDictionary at: #CatalystGearStore ifAbsentPut: [ self new ]
]

{ #category : #accessing }
CGGemStoneGearStore >> activeRelease [
  ^ catalogServer activeRelease
]

{ #category : #encounters }
CGGemStoneGearStore >> beginEncounterForVerifiedUser: identity slots: someSlots loadout: someAssignments confirmedAt: aTime [
  | encounter |
  System inTransaction ifFalse: [ self error: 'Start a GemStone encounter inside the caller transaction' ].
  encounter := CGInventoryEncounter
    gearSet: (catalogServer beginEncounterWithSlots: someSlots)
    inventory: inventory
    forOwner: identity
    at: aTime
    loadout: someAssignments.
  encounters add: encounter.
  ^ encounter
]

{ #category : #accessing }
CGGemStoneGearStore >> encounters [
  ^ encounters copy
]

{ #category : #initialization }
CGGemStoneGearStore >> initialize [
  super initialize.
  catalogServer := CGGemStoneCatalogServer new.
  inventory := CIInventoryCarriedStore new.
  encounters := OrderedCollection new
]

{ #category : #accessing }
CGGemStoneGearStore >> inventory [
  ^ inventory
]

{ #category : #publishing }
CGGemStoneGearStore >> publish: aCatalog [
  ^ catalogServer publish: aCatalog
]
