Class {
	#name : 'CGArmorPlateStatScope',
	#superclass : 'CGStatScope',
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'testing' }
CGArmorPlateStatScope >> includes: aContext sourceItem: anOrigin [
	| weaponContext |
	weaponContext := aContext weaponContext.
	^ (super includes: aContext sourceItem: anOrigin)
		and: [ weaponContext notNil and: [ weaponContext armorPlateHit == true ] ]
]
