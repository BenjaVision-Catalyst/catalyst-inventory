Class {
	#name : 'CGStatusProcObservation',
	#superclass : 'CFObject',
	#instVars : [
		'creditedActor',
		'sample',
		'secondaryStatusDuration'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGStatusProcObservation class >> creditedTo: anActor sample: aSample secondaryStatusDuration: aDuration [
	anActor
		ifNil: [ self error: 'Expected the credited actor for this status application' ].
	aSample
		ifNotNil: [ CGAttributeValue validateMagnitude: aSample.
			(aSample >= 0 and: [ aSample < 1 ])
				ifFalse: [ self error: 'Expected a sample between zero and one, excluding one' ] ].
	aDuration
		ifNotNil: [ CGAttributeValue validateMagnitude: aDuration.
			aDuration <= 0
				ifTrue: [ self error: 'Expected a positive secondary status duration' ] ].
	^ self new
		initializeCreditedTo: anActor
		sample: aSample
		secondaryStatusDuration: aDuration
]

{ #category : 'accessing' }
CGStatusProcObservation >> creditedActor [
	^ creditedActor
]

{ #category : 'initialization' }
CGStatusProcObservation >> initializeCreditedTo: anActor sample: aSample secondaryStatusDuration: aDuration [
	creditedActor := anActor.
	sample := aSample.
	secondaryStatusDuration := aDuration
]

{ #category : 'accessing' }
CGStatusProcObservation >> sample [
	^ sample
]

{ #category : 'accessing' }
CGStatusProcObservation >> secondaryStatusDuration [
	^ secondaryStatusDuration
]
