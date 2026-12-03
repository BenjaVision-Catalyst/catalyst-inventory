Class {
	#name : 'CGTGRevealCardHandEffect',
	#superclass : 'CGGameplayEffect',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'gameplay' }
CGTGRevealCardHandEffect >> confirmedAt: aTime [
	self error: 'Confirm this reveal with the hand dealt by the game host'
]

{ #category : 'gameplay' }
CGTGRevealCardHandEffect >> confirmedHand: aRank at: aTime [
	^ CGTGCardHandRevealedEvent
		confirmedHand: aRank
		at: aTime
		cause: self
]
