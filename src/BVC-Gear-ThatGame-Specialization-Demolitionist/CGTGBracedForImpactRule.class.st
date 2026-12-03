Class {
	#name : 'CGTGBracedForImpactRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame-Specialization-Demolitionist',
	#package : 'BVC-Gear-ThatGame-Specialization-Demolitionist'
}

{ #category : 'gameplay' }
CGTGBracedForImpactRule >> canBlock: anEvent after: nextReadyAt [
	^ anEvent kind == #incomingExplosion
		and: [ nextReadyAt isNil or: [ anEvent time >= nextReadyAt ] ]
]

{ #category : 'gameplay' }
CGTGBracedForImpactRule >> effectsFor: anEvent in: aBuild origin: aPerk [
	(self canBlock: anEvent after: (aBuild ruleStateFor: self origin: aPerk))
		ifFalse: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #ignoreIncomingDamage
			target: anEvent target
			value: (anEvent factAt: #damage)
			confirms: #incomingDamageIgnored}
]

{ #category : 'gameplay' }
CGTGBracedForImpactRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aPerk [
	(self canBlock: anEvent after: previous) ifTrue: [ ^ anEvent time + 60 ].
	^ previous
]
