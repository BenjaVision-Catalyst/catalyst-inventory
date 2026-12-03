Class {
	#name : 'CGIncomingGadgetDamageScope',
	#superclass : 'CGStatScope',
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'testing' }
CGIncomingGadgetDamageScope >> includes: aContext sourceItem: anItem [
	^ aContext isIncomingGadgetDamage
		and: [ super includes: aContext sourceItem: anItem ]
]
