"
An authored wearable gear definition.
"
Class {
	#name : 'CGGear',
	#superclass : 'CGItem',
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'accessing' }
CGGear class >> itemTypeClass [
	^ CGGearType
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
