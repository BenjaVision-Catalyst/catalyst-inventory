Class {
	#name : 'CGFullArmorStatScope',
	#superclass : 'CGStatScope',
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'testing' }
CGFullArmorStatScope >> includes: aContext sourceItem: anItem [
	| armor |
	(super includes: aContext sourceItem: anItem) ifFalse: [ ^ false ].
	armor := aContext wearerArmor ifNil: [ ^ false ].
	^ armor fractionRemaining = 1
		and: [ aContext recipient isNil or: [ aContext recipient == armor wearer ] ]
]
