"
Applies Snowfall after the wearer applies another hostile status.
"
Class {
	#name : 'CGTGFlurryRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'gameplay' }
CGTGFlurryRule >> effectsFor: anEvent in: aBuild origin: anItem [
	| status |
	(anEvent kind == #statusApplied
		and: [ anEvent target notNil and: [ (anEvent factAt: #targetIsEnemy) ~~ false ] ])
		ifFalse: [ ^ #() ].
	status := (anEvent factAt: #status) ifNil: [ ^ #() ].
	status == #snowfall ifTrue: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #applyStatus
			target: anEvent target
			value: #snowfall
			confirms: #statusApplied}
]
