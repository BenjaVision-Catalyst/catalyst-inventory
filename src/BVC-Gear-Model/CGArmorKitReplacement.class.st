Class {
	#name : 'CGArmorKitReplacement',
	#superclass : 'CFObject',
	#instVars : [
		'talent',
		'readyAt'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGArmorKitReplacement class >> talent: aTalent readyAt: aTime [
	^ self new initializeTalent: aTalent readyAt: aTime
]

{ #category : 'initialization' }
CGArmorKitReplacement >> initializeTalent: aTalent readyAt: aTime [
	talent := aTalent.
	readyAt := aTime.
	^ self
]

{ #category : 'accessing' }
CGArmorKitReplacement >> remainingAt: aTime [
	^ readyAt ifNil: [ 0 ] ifNotNil: [ 0 max: readyAt - aTime ]
]

{ #category : 'accessing' }
CGArmorKitReplacement >> talent [
	^ talent
]
