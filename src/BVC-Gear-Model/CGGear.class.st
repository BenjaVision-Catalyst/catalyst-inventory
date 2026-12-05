"
An authored wearable gear definition.
"
Class {
	#name : 'CGGear',
	#superclass : 'CGItem',
	#instVars : [
		'baseArmorMultiplier'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'accessing' }
CGGear class >> itemTypeClass [
	^ CGGearType
]

{ #category : 'accessing' }
CGGear >> baseArmorMultiplier [
	^ baseArmorMultiplier
		ifNil: [ self setMembership ifNil: [ 1 ] ifNotNil: [ :set | set baseArmorMultiplier ] ]
]

{ #category : 'authoring' }
CGGear >> baseArmorMultiplier: aMultiplier [
	self requireCatalogDraft.
	aMultiplier
		ifNotNil: [ CGWearableProgression validateBaseArmorMultiplier: aMultiplier ].
	baseArmorMultiplier := aMultiplier
]

{ #category : 'progression' }
CGGear >> expertiseArmorBonusAtLevel: aLevel base: aBase [
	CGAttributeValue validateMagnitude: aBase.
	aBase < 0 ifTrue: [ self error: 'Expected nonnegative base armor' ].
	^ aBase * (self expertiseFractionAtLevel: aLevel)
]

{ #category : 'testing' }
CGGear >> isGear [
	^ true
]
