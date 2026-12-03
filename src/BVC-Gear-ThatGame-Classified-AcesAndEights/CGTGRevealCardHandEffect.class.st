Class {
	#name : 'CGTGRevealCardHandEffect',
	#superclass : 'CGGameplayEffect',
	#category : 'BVC-Gear-ThatGame-Classified-AcesAndEights',
	#package : 'BVC-Gear-ThatGame-Classified-AcesAndEights'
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
