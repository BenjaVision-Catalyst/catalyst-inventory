"
Applies Burn to the nearest observed enemy while in combat.
"
Class {
	#name : 'CGTGDragonsGlareRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'gameplay' }
CGTGDragonsGlareRule >> effectsFor: anEvent in: aBuild origin: anItem [
	| enemy |
	enemy := (self
			enemyOn: anEvent
			readyAt: (aBuild ruleStateFor: self origin: anItem)) ifNil: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #applyStatus
			target: enemy
			value: #burn
			confirms: #statusApplied}
]

{ #category : 'targeting' }
CGTGDragonsGlareRule >> enemyOn: anEvent readyAt: aTime [
	| distances |
	(anEvent kind == #enemyProximityObserved
		and: [ (anEvent factAt: #inCombat) == true ]) ifFalse: [ ^ nil ].
	(aTime notNil and: [ anEvent time < aTime ]) ifTrue: [ ^ nil ].
	distances := (anEvent factAt: #enemyDistances)
			select: [ :candidate | candidate value <= 20 ].
	^ (distances
		inject: nil
		into: [ :closest :candidate | 
			(closest isNil or: [ candidate value < closest value ])
				ifTrue: [ candidate ]
				ifFalse: [ closest ] ]) ifNotNil: #key
]

{ #category : 'encounter state' }
CGTGDragonsGlareRule >> nextStateAfter: anEvent state: prior in: aBuild origin: anItem [
	^ (self enemyOn: anEvent readyAt: prior)
		ifNil: [ prior ]
		ifNotNil: [ anEvent time + 35 ]
]
