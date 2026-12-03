"
An item type for Gadgets.
"
Class {
	#name : 'CGGadgetType',
	#superclass : 'CGItemType',
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'testing' }
CGGadgetType >> isDecoy [
	^ false
]

{ #category : 'testing' }
CGGadgetType >> isShield [
	^ false
]
