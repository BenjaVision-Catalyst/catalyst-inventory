"
The count or active expiry for one Chameleon bonus.
"
Class {
	#name : 'CGTGAdaptiveInstinctsState',
	#superclass : 'CFObject',
	#instVars : [
		'hitCount',
		'expiresAt'
	],
	#category : 'BVC-Gear-ThatGame-AssaultRifles',
	#package : 'BVC-Gear-ThatGame-AssaultRifles'
}

{ #category : 'instance creation' }
CGTGAdaptiveInstinctsState class >> activeUntil: aTime [
	^ self new initializeHits: 0 expiresAt: aTime
]

{ #category : 'instance creation' }
CGTGAdaptiveInstinctsState class >> hits: aCount [
	^ self new initializeHits: aCount expiresAt: nil
]

{ #category : 'accessing' }
CGTGAdaptiveInstinctsState >> hitCount [
	^ hitCount
]

{ #category : 'initialization' }
CGTGAdaptiveInstinctsState >> initializeHits: aCount expiresAt: aTime [
	hitCount := aCount.
	expiresAt := aTime.
	^ self
]

{ #category : 'testing' }
CGTGAdaptiveInstinctsState >> isActiveAt: aTime [
	^ expiresAt notNil and: [ aTime < expiresAt ]
]
