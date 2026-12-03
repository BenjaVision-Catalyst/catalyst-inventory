Class {
	#name : 'CGTGCatalysisState',
	#superclass : 'CFObject',
	#instVars : [
		'exposure',
		'stacks',
		'accountedAt',
		'reloadUntil',
		'period'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'instance creation' }
CGTGCatalysisState class >> exposure: anObservation stacks: stackCount accountedAt: aTime reloadUntil: expiresAt period: aPeriod [
	^ self new
		initializeExposure: anObservation
		stacks: stackCount
		accountedAt: aTime
		reloadUntil: expiresAt
		period: aPeriod
]

{ #category : 'accessing' }
CGTGCatalysisState >> accountedAt [
	^ accountedAt
]

{ #category : 'updating' }
CGTGCatalysisState >> advancedTo: aTime [
	| intervals rate change |
	intervals := (aTime - accountedAt) floor.
	intervals <= 0 ifTrue: [ ^ self ].
	rate := self gainPerSecondFrom: exposure.
	change := rate = 0 ifTrue: [ intervals negated ] ifFalse: [ intervals * rate ].
	^ self class
		exposure: exposure
		stacks: ((stacks + change max: 0) min: 12)
		accountedAt: accountedAt + intervals
		reloadUntil: reloadUntil
		period: period
]

{ #category : 'accessing' }
CGTGCatalysisState >> exposure [
	^ exposure
]

{ #category : 'private' }
CGTGCatalysisState >> gainPerSecondFrom: anObservation [
	| sources |
	sources := self qualifyingStatuses.
	^ (anObservation enemiesAffectedByAny: sources within: 25)
		+ ((anObservation wearerHasAnyStatusIn: sources) ifTrue: [ 2 ] ifFalse: [ 0 ])
]

{ #category : 'initialization' }
CGTGCatalysisState >> initializeExposure: anObservation stacks: stackCount accountedAt: aTime reloadUntil: expiresAt period: aPeriod [
	exposure := anObservation.
	stacks := stackCount.
	accountedAt := aTime.
	reloadUntil := expiresAt.
	period := aPeriod.
	^ self
]

{ #category : 'updating' }
CGTGCatalysisState >> observing: anObservation [
	| advanced previousRate newRate anchor |
	advanced := self advancedTo: anObservation time.
	previousRate := self gainPerSecondFrom: exposure.
	newRate := self gainPerSecondFrom: anObservation.
	anchor := previousRate = newRate
			ifTrue: [ advanced accountedAt ]
			ifFalse: [ anObservation time + (newRate = 0 ifTrue: [ 5 ] ifFalse: [ 0 ]) ].
	^ self class
		exposure: anObservation
		stacks: advanced stacks
		accountedAt: anchor
		reloadUntil: reloadUntil
		period: period
]

{ #category : 'accessing' }
CGTGCatalysisState >> period [
	^ period
]

{ #category : 'private' }
CGTGCatalysisState >> qualifyingStatuses [
	^ #(burn bleed shock emp disrupt poison blind disorient)
]

{ #category : 'accessing' }
CGTGCatalysisState >> reloadUntil [
	^ reloadUntil
]

{ #category : 'accessing' }
CGTGCatalysisState >> stacks [
	^ stacks
]

{ #category : 'querying' }
CGTGCatalysisState >> wearerBurning [
	^ exposure wearerHasStatus: #burn
]

{ #category : 'updating' }
CGTGCatalysisState >> withReloadUntil: aTime [
	^ self class
		exposure: exposure
		stacks: stacks
		accountedAt: accountedAt
		reloadUntil: aTime
		period: period
]
