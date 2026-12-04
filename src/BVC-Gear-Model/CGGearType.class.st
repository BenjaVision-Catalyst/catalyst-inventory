"
An item type for wearable gear.
"
Class {
	#name : 'CGGearType',
	#superclass : 'CGItemType',
	#instVars : [
		'wearableProgression'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'accessing' }
CGGearType >> wearableProgression [
	^ wearableProgression
]

{ #category : 'accessing' }
CGGearType >> wearableProgression: aProgression [
	self requireCatalogDraft.
	(aProgression isKindOf: CGWearableProgression)
		ifFalse: [ self error: 'Expected wearable progression' ].
	wearableProgression := aProgression
]
