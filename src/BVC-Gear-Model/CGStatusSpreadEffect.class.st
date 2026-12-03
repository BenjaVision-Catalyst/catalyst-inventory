"
Applies a copied status to an additional target without permitting another spread.
"
Class {
	#name : 'CGStatusSpreadEffect',
	#superclass : 'CGGameplayEffect',
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGStatusSpreadEffect class >> status: aStatus to: anEnemy duration: seconds [
	| effect |
	effect := self
			kind: #applyStatus
			target: anEnemy
			value: aStatus
			confirms: #statusApplied.
	seconds ifNotNil: [ effect initializeDurationSeconds: seconds ].
	^ effect
]

{ #category : 'testing' }
CGStatusSpreadEffect >> isStatusSpread [
	^ true
]
