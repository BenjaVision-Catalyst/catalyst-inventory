"
An armor repair amount expressed as a fraction of maximum armor over a duration.
"
Class {
	#name : 'CGArmorRepair',
	#superclass : 'CFObject',
	#instVars : [
		'fraction',
		'durationSeconds'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGArmorRepair class >> fraction: aFraction durationSeconds: seconds [
	^ self new initializeFraction: aFraction durationSeconds: seconds
]

{ #category : 'accessing' }
CGArmorRepair >> durationSeconds [
	^ durationSeconds
]

{ #category : 'accessing' }
CGArmorRepair >> fraction [
	^ fraction
]

{ #category : 'initialization' }
CGArmorRepair >> initializeFraction: aFraction durationSeconds: seconds [
	fraction ifNotNil: [ self error: 'The armor repair is already configured' ].
	CGAttributeValue validateMagnitude: aFraction.
	CGAttributeValue validateMagnitude: seconds.
	(aFraction > 0 and: [ seconds > 0 ])
		ifFalse: [ self error: 'An armor repair needs a positive fraction and duration' ].
	fraction := aFraction.
	durationSeconds := seconds.
	^ self
]
