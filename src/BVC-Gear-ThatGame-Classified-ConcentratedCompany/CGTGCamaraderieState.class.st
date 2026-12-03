Class {
	#name : 'CGTGCamaraderieState',
	#superclass : 'CFObject',
	#instVars : [
		'combatMode',
		'marks',
		'stacks',
		'nextDecayAt'
	],
	#category : 'BVC-Gear-ThatGame-Classified-ConcentratedCompany',
	#package : 'BVC-Gear-ThatGame-Classified-ConcentratedCompany'
}

{ #category : 'instance creation' }
CGTGCamaraderieState class >> mode: aMode [
	^ self new initializeMode: aMode
]

{ #category : 'gameplay' }
CGTGCamaraderieState >> advanceTo: aTime decayEvery: interval [
	| decays |
	marks := marks reject: [ :entry | aTime >= entry value ].
	decays := self decaysBy: aTime every: interval.
	decays = 0 ifTrue: [ ^ self ].
	stacks := 0 max: stacks - decays.
	nextDecayAt := stacks = 0 ifFalse: [ nextDecayAt + (decays * interval) ]
]

{ #category : 'accessing' }
CGTGCamaraderieState >> combatMode [
	^ combatMode
]

{ #category : 'private' }
CGTGCamaraderieState >> decaysBy: aTime every: interval [
	^ (nextDecayAt isNil or: [ aTime < nextDecayAt ])
		ifTrue: [ 0 ]
		ifFalse: [ ((aTime - nextDecayAt) / interval) floor + 1 ]
]

{ #category : 'gameplay' }
CGTGCamaraderieState >> gain: aCount maximum: aCap at: aTime decayEvery: interval [
	aCount = 0 ifTrue: [ ^ self ].
	stacks := aCap min: stacks + aCount.
	nextDecayAt := aTime + interval
]

{ #category : 'initialization' }
CGTGCamaraderieState >> initializeMode: aMode [
	combatMode := aMode.
	marks := OrderedCollection new.
	stacks := 0
]

{ #category : 'gameplay' }
CGTGCamaraderieState >> markEnemy: anEnemy until: aTime [
	marks add: anEnemy -> aTime
]

{ #category : 'accessing' }
CGTGCamaraderieState >> markOn: anEnemy [
	^ marks detect: [ :entry | entry key == anEnemy ] ifNone: [ nil ]
]

{ #category : 'accessing' }
CGTGCamaraderieState >> marks [
	^ marks copy
]

{ #category : 'copying' }
CGTGCamaraderieState >> postCopy [
	super postCopy.
	marks := marks copy
]

{ #category : 'gameplay' }
CGTGCamaraderieState >> removeMark: aMark [
	marks remove: aMark
]

{ #category : 'accessing' }
CGTGCamaraderieState >> stacks [
	^ stacks
]

{ #category : 'calculating' }
CGTGCamaraderieState >> stacksAt: aTime decayEvery: interval [
	^ 0 max: stacks - (self decaysBy: aTime every: interval)
]
