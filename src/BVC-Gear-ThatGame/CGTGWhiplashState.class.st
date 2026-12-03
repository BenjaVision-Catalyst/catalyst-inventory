Class {
	#name : 'CGTGWhiplashState',
	#superclass : 'Object',
	#instVars : [
		'holsteredAt',
		'reloadRequested',
		'bonusActive'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'instance creation' }
CGTGWhiplashState class >> empty [
	^ self new
		initializeHolsteredAt: nil
		reloadRequested: false
		active: false
]

{ #category : 'instance creation' }
CGTGWhiplashState class >> holsteredAt: aTime [
	^ self new
		initializeHolsteredAt: aTime
		reloadRequested: false
		active: false
]

{ #category : 'testing' }
CGTGWhiplashState >> bonusActive [
	^ bonusActive
]

{ #category : 'transitions' }
CGTGWhiplashState >> drawingAt: aTime [
	^ (self isPrimedAt: aTime)
		ifTrue: [ self class new
				initializeHolsteredAt: nil
				reloadRequested: false
				active: true ]
]

{ #category : 'initialization' }
CGTGWhiplashState >> initializeHolsteredAt: aTime reloadRequested: wasRequested active: isActive [
	reloadRequested ifNotNil: [ self error: 'Whiplash state already initialized' ].
	holsteredAt := aTime.
	reloadRequested := wasRequested.
	bonusActive := isActive.
	^ self
]

{ #category : 'testing' }
CGTGWhiplashState >> isPrimedAt: aTime [
	^ holsteredAt notNil and: [ aTime >= (holsteredAt + 5) ]
]

{ #category : 'testing' }
CGTGWhiplashState >> needsHolsteredReloadAt: aTime [
	^ reloadRequested not and: [ self isPrimedAt: aTime ]
]

{ #category : 'transitions' }
CGTGWhiplashState >> requestingReload [
	^ self class new
		initializeHolsteredAt: holsteredAt
		reloadRequested: true
		active: false
]
