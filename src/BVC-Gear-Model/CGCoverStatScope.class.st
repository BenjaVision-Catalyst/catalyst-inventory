Class {
	#name : 'CGCoverStatScope',
	#superclass : 'CGStatScope',
	#category : 'BVC-Gear-Model-Stats',
	#package : 'BVC-Gear-Model',
	#tag : 'Stats'
}

{ #category : 'testing' }
CGCoverStatScope >> includes: aContext sourceItem: anItem [
	^ aContext inCover == true and: [ super includes: aContext sourceItem: anItem ]
]
