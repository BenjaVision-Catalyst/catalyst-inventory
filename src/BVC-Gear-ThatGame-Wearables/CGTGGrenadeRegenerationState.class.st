Class {
	#name : 'CGTGGrenadeRegenerationState',
	#superclass : 'CFObject',
	#instVars : [
		'period',
		'wearer',
		'count',
		'pending',
		'nextAt'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'instance creation' }
CGTGGrenadeRegenerationState class >> period: aPeriod wearer: aWearer count: aCount pending: pendingEvents nextAt: aTime [
	^ self new
		initializePeriod: aPeriod
		wearer: aWearer
		count: aCount
		pending: pendingEvents
		nextAt: aTime
]

{ #category : 'testing' }
CGTGGrenadeRegenerationState >> canRequestAt: time [
	^ nextAt notNil and: [ time >= nextAt and: [ count + pending size < 2 ] ]
]

{ #category : 'initialization' }
CGTGGrenadeRegenerationState >> initializePeriod: aPeriod wearer: aWearer count: aCount pending: pendingEvents nextAt: aTime [
	period := aPeriod.
	wearer := aWearer.
	count := aCount.
	pending := pendingEvents.
	nextAt := aTime.
	^ self
]

{ #category : 'updating' }
CGTGGrenadeRegenerationState >> observingCount: aCount at: time acknowledging: requestEvent [
	| deadline outstanding |
	deadline := aCount < 2 ifTrue: [ nextAt ifNil: [ time + 30 ] ].
	outstanding := requestEvent
			ifNil: [ pending ]
			ifNotNil: [ pending reject: [ :each | each == requestEvent ] ].
	^ self class
		period: period
		wearer: wearer
		count: aCount
		pending: outstanding
		nextAt: deadline
]

{ #category : 'accessing' }
CGTGGrenadeRegenerationState >> period [
	^ period
]

{ #category : 'updating' }
CGTGGrenadeRegenerationState >> requestingAt: anEvent [
	^ self class
		period: period
		wearer: wearer
		count: count
		pending: (pending copyWith: anEvent)
		nextAt: anEvent time + 30
]

{ #category : 'accessing' }
CGTGGrenadeRegenerationState >> wearer [
	^ wearer
]
