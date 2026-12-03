Class {
	#name : 'CGGrenadeStockEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'count'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGGrenadeStockEvent class >> confirmedCount: aCount for: aWearer at: aTime [
	^ self
		confirmedCount: aCount
		for: aWearer
		at: aTime
		cause: nil
]

{ #category : 'instance creation' }
CGGrenadeStockEvent class >> confirmedCount: aCount for: aWearer at: aTime cause: anEffect [
	(aWearer notNil and: [ aCount isInteger and: [ aCount >= 0 ] ])
		ifFalse: [ self error: 'Expected a wearer and a nonnegative grenade count' ].
	^ (self
		confirmed: #grenadeStockChanged
		source: aWearer
		target: aWearer
		at: aTime
		cause: anEffect) initializeCount: aCount
]

{ #category : 'accessing' }
CGGrenadeStockEvent >> factAt: name [
	name == #grenadeCount ifTrue: [ ^ count ].
	^ super factAt: name
]

{ #category : 'initialization' }
CGGrenadeStockEvent >> initializeCount: aCount [
	count := aCount.
	^ self
]
