"
A Bighorn stack count with its optional next decay tick.
"
Class {
	#name : 'CGTGBighornStacks',
	#superclass : 'CFObject',
	#instVars : [
		'count',
		'nextDecayAt'
	],
	#category : 'BVC-Gear-ThatGame-AssaultRifles',
	#package : 'BVC-Gear-ThatGame-AssaultRifles'
}

{ #category : 'instance creation' }
CGTGBighornStacks class >> count: aCount nextDecayAt: aTime [
	^ self new initializeCount: aCount nextDecayAt: aTime
]

{ #category : 'decay' }
CGTGBighornStacks >> afterHeadshotAt: aTime [
	| active nextCount decays |
	active := self countAt: aTime.
	nextCount := active + 1 min: 25.
	decays := nextCount = 25 or: [ active > 0 and: [ nextDecayAt notNil ] ].
	^ self class count: nextCount nextDecayAt: (decays ifTrue: [ aTime + 4 ])
]

{ #category : 'decay' }
CGTGBighornStacks >> countAt: aTime [
	(nextDecayAt isNil or: [ aTime < nextDecayAt ]) ifTrue: [ ^ count ].
	^ count - (((aTime - nextDecayAt) // 4 + 1) * 10) max: 0
]

{ #category : 'initialization' }
CGTGBighornStacks >> initializeCount: aCount nextDecayAt: aTime [
	count := aCount.
	nextDecayAt := aTime.
	^ self
]
