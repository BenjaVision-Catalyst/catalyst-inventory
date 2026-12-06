Class {
	#name : 'CGTGResourcefulRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'gameplay' }
CGTGResourcefulRule >> effectsFor: anEvent in: aBuild origin: anOrigin [
	^ #()
]

{ #category : 'testing' }
CGTGResourcefulRule >> substitutesForEveryClassifiedSet [
	^ true
]

{ #category : 'gameplay' }
CGTGResourcefulRule >> substitutesPieceFor: aSet in: aBuild origin: anOrigin [
	^ true
]
