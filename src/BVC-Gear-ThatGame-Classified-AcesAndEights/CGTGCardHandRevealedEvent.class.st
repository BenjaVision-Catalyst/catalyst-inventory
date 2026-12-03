Class {
	#name : 'CGTGCardHandRevealedEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'hand'
	],
	#category : 'BVC-Gear-ThatGame-Classified-AcesAndEights',
	#package : 'BVC-Gear-ThatGame-Classified-AcesAndEights'
}

{ #category : 'instance creation' }
CGTGCardHandRevealedEvent class >> confirmedHand: aRank at: aTime cause: anEffect [
	(#(fourOfAKind fullHouse acesAndEights other) includes: aRank)
		ifFalse: [ self error: 'Expected a known rank for the revealed hand' ].
	(anEffect notNil
		and: [ anEffect kind == #revealDeadMansHand
				and: [ anEffect event notNil and: [ aTime >= anEffect event time ] ] ])
		ifFalse: [ self error: 'Expected an issued Dead Man''s Hand reveal' ].
	^ (self
		confirmed: #deadMansHandRevealed
		source: anEffect target
		target: nil
		at: aTime
		cause: anEffect) initializeHand: aRank
]

{ #category : 'accessing' }
CGTGCardHandRevealedEvent >> factAt: aName [
	aName == #revealedCardHand ifTrue: [ ^ hand ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGTGCardHandRevealedEvent >> initializeHand: aRank [
	hand := aRank
]
