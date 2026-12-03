Class {
	#name : 'CGTGSpecializationGrenadeRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame-SharedDefinitions',
	#package : 'BVC-Gear-ThatGame-SharedDefinitions'
}

{ #category : 'gameplay' }
CGTGSpecializationGrenadeRule >> apply: aStatus to: aTarget duration: seconds [
	^ seconds
		ifNil: [ CGGameplayEffect
				kind: #applyStatus
				target: aTarget
				value: aStatus
				confirms: #statusApplied ]
		ifNotNil: [ CGGameplayEffect
				applyStatus: aStatus
				to: aTarget
				forSeconds: seconds ]
]

{ #category : 'gameplay' }
CGTGSpecializationGrenadeRule >> effectsFor: anEvent in: aBuild origin: aGrenade [
	| definition |
	anEvent source == aGrenade ifFalse: [ ^ #() ].
	definition := aGrenade item.
	anEvent kind == #grenadeImpact
		ifTrue: [ (definition acceptsImpactKind: (anEvent factAt: #targetKind))
				ifFalse: [ ^ #() ].
			^ definition statuses
				collect: [ :status | 
					self
						apply: status
						to: anEvent target
						duration: definition statusDuration ] ].
	(anEvent kind == #grenadeDetonated
		and: [ definition delivery == #secondaryDetonations ])
		ifTrue: [ ^ {CGGameplayEffect
					kind: #resolveSecondaryDetonations
					target: anEvent target
					value: aGrenade
					confirms: #secondaryDetonationsResolved} ].
	^ #()
]
