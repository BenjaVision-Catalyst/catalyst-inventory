"
Restricts a damage contribution to confirmed damage to health.
"
Class {
	#name : 'CGHealthDamageStatScope',
	#superclass : 'CGStatScope',
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'testing' }
CGHealthDamageStatScope >> includes: aContext sourceItem: anOrigin [
	^ (super includes: aContext sourceItem: anOrigin)
		and: [ aContext damageLayer == #health ]
]
