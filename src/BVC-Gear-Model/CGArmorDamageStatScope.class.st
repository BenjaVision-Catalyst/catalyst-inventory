Class {
	#name : 'CGArmorDamageStatScope',
	#superclass : 'CGStatScope',
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'testing' }
CGArmorDamageStatScope >> includes: aContext sourceItem: anOrigin [
	^ (super includes: aContext sourceItem: anOrigin)
		and: [ #(armor armorPlate) includes: aContext damageLayer ]
]
