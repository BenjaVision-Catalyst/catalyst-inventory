Class {
	#name : 'CGTGResourcefulRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'gameplay' }
CGTGResourcefulRule >> effectsFor: anEvent in: aBuild origin: anOrigin [
	^ #()
]

{ #category : 'gameplay' }
CGTGResourcefulRule >> substitutesPieceFor: aSet in: aBuild origin: anOrigin [
	^ true
]
