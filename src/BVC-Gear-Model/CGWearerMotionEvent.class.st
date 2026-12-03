Class {
	#name : 'CGWearerMotionEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'stationary'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGWearerMotionEvent class >> confirmedFor: aWearer stationary: isStationary at: aTime [
	(aWearer notNil and: [ isStationary == true or: [ isStationary == false ] ])
		ifFalse: [ self error: 'Expected the wearer and whether they are stationary' ].
	^ (self
		confirmed: #wearerMotionObserved
		source: aWearer
		target: nil
		at: aTime) initializeStationary: isStationary
]

{ #category : 'accessing' }
CGWearerMotionEvent >> factAt: aName [
	aName == #stationary ifTrue: [ ^ stationary ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGWearerMotionEvent >> initializeStationary: isStationary [
	stationary := isStationary
]
