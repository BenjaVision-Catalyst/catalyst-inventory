Class {
	#name : 'CGTGApexPredatorStacks',
	#superclass : 'CFObject',
	#instVars : [
		'combatMode',
		'count',
		'expiresAt'
	],
	#category : 'BVC-Gear-ThatGame-Classified-HuntersFury',
	#package : 'BVC-Gear-ThatGame-Classified-HuntersFury'
}

{ #category : 'instance creation' }
CGTGApexPredatorStacks class >> count: aCount expiresAt: aTime mode: aMode [
	^ self new
		initializeCount: aCount
		expiresAt: aTime
		mode: aMode
]

{ #category : 'accessing' }
CGTGApexPredatorStacks >> count [
	^ count
]

{ #category : 'initialization' }
CGTGApexPredatorStacks >> initializeCount: aCount expiresAt: aTime mode: aMode [
	count := aCount.
	expiresAt := aTime.
	combatMode := aMode.
	^ self
]

{ #category : 'testing' }
CGTGApexPredatorStacks >> isActiveAt: aTime inMode: aMode [
	^ combatMode == aMode and: [ aTime < expiresAt ]
]
