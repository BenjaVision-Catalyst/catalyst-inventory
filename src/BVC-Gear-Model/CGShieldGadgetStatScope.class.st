"
Restricts a contribution to a query for a carried Shield gadget.
"
Class {
	#name : 'CGShieldGadgetStatScope',
	#superclass : 'CGStatScope',
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'testing' }
CGShieldGadgetStatScope >> includes: aContext sourceItem: anOrigin [
	| source |
	(super includes: aContext sourceItem: anOrigin) ifFalse: [ ^ false ].
	source := aContext sourceItem ifNil: [ ^ false ].
	^ source item isGadget and: [ source type isShield ]
]
