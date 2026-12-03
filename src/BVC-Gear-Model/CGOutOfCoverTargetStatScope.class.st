"
Restricts a damage contribution to confirmed targets outside cover.
"
Class {
	#name : 'CGOutOfCoverTargetStatScope',
	#superclass : 'CGStatScope',
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'testing' }
CGOutOfCoverTargetStatScope >> includes: aContext sourceItem: anOrigin [
	^ (super includes: aContext sourceItem: anOrigin)
		and: [ aContext weaponContext notNil
				and: [ aContext weaponContext targetInCover == false ] ]
]
