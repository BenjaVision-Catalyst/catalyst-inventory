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

{ #category : 'testing' }
CGGear >> isGear [
	^ true
]
