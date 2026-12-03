Class {
	#name : 'CGTGTransfusionState',
	#superclass : 'Object',
	#instVars : [
		'count',
		'headshotsUntil'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'instance creation' }
CGTGTransfusionState class >> empty [
	^ self new initializeCount: 0 headshotsUntil: nil
]

{ #category : 'transitions' }
CGTGTransfusionState >> afterRepairAt: aTime [
	count = 8 ifFalse: [ ^ self ].
	^ self class new initializeCount: count headshotsUntil: aTime + 8
]

{ #category : 'accessing' }
CGTGTransfusionState >> count [
	^ count
]

{ #category : 'transitions' }
CGTGTransfusionState >> gainingStack [
	count = 8 ifTrue: [ ^ self ].
	^ self class new initializeCount: count + 1 headshotsUntil: headshotsUntil
]

{ #category : 'accessing' }
CGTGTransfusionState >> guaranteesHeadshotsAt: aTime [
	^ headshotsUntil notNil and: [ aTime < headshotsUntil ]
]

{ #category : 'initialization' }
CGTGTransfusionState >> initializeCount: aCount headshotsUntil: aTime [
	count ifNotNil: [ self error: 'Transfusion state is already initialized' ].
	count := aCount.
	headshotsUntil := aTime.
	^ self
]
