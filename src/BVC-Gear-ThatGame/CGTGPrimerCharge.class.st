Class {
	#name : 'CGTGPrimerCharge',
	#superclass : 'Object',
	#instVars : [
		'shoulder',
		'count'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'instance creation' }
CGTGPrimerCharge class >> shoulder: aShoulder count: aCount [
	^ self new initializeShoulder: aShoulder count: aCount
]

{ #category : 'accessing' }
CGTGPrimerCharge >> count [
	^ count
]

{ #category : 'accessing' }
CGTGPrimerCharge >> effectiveness [
	^ count >= 10 ifTrue: [ count * 2 ] ifFalse: [ count ]
]

{ #category : 'initialization' }
CGTGPrimerCharge >> initializeShoulder: aShoulder count: aCount [
	shoulder ifNotNil: [ self error: 'The primer charge is already initialized' ].
	shoulder := aShoulder.
	count := aCount.
	^ self
]

{ #category : 'accessing' }
CGTGPrimerCharge >> shoulder [
	^ shoulder
]
