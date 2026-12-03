Class {
	#name : 'CGGadgetTrackExpertise',
	#superclass : 'CGGadgetExpertise',
	#instVars : [
		'track'
	],
	#category : 'BVC-Gear-Model-Progression',
	#package : 'BVC-Gear-Model',
	#tag : 'Progression'
}

{ #category : 'instance creation' }
CGGadgetTrackExpertise class >> track: aTrack perLevel: aFraction [
	^ (self perLevel: aFraction) initializeTrack: aTrack
]

{ #category : 'catalog' }
CGGadgetTrackExpertise >> catalogDependencies [
	^ {track}
]

{ #category : 'initialization' }
CGGadgetTrackExpertise >> initializeTrack: aTrack [
	track := aTrack.
	^ self
]

{ #category : 'calculation' }
CGGadgetTrackExpertise >> statBonusFor: aTrack atLevel: aLevel [
	track == aTrack ifFalse: [ ^ 0 ].
	^ (aTrack baseMagnitude ifNil: [ 0 ]) * (self fractionAtLevel: aLevel)
]
