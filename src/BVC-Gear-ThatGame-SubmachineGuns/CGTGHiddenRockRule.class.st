"
Issues Confuse from a confirmed headshot and tracks the talent cooldown.
"
Class {
	#name : 'CGTGHiddenRockRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame-SubmachineGuns',
	#package : 'BVC-Gear-ThatGame-SubmachineGuns'
}

{ #category : 'testing' }
CGTGHiddenRockRule >> activatesFor: anEvent origin: aWeapon readyAt: aTime [
	^ anEvent kind == #weaponHit
		and: [ anEvent source == aWeapon
				and: [ anEvent target notNil
						and: [ (anEvent factAt: #headshot) == true
								and: [ aTime isNil or: [ anEvent time >= aTime ] ] ] ] ]
]

{ #category : 'evaluation' }
CGTGHiddenRockRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	(self
		activatesFor: anEvent
		origin: aWeapon
		readyAt: (aBuild ruleStateFor: self origin: aWeapon)) ifFalse: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #applyStatus
			target: anEvent target
			value: #confuse
			confirms: #statusApplied}
]

{ #category : 'encounter state' }
CGTGHiddenRockRule >> nextStateAfter: anEvent state: previousReadyAt origin: aWeapon [
	^ (self
		activatesFor: anEvent
		origin: aWeapon
		readyAt: previousReadyAt)
		ifTrue: [ anEvent time + 20 ]
		ifFalse: [ previousReadyAt ]
]
