"
Grants handling on a confirmed swap and shares a lockout across Unwavering weapons in the build.
"
Class {
	#name : 'CGTGUnwaveringRule',
	#superclass : 'CGStatModifierRule',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'encounter state' }
CGTGUnwaveringRule >> encounterStateKey [
	^ CGTGUnwaveringRule
]

{ #category : 'encounter state' }
CGTGUnwaveringRule >> encounterStateOwnerIn: aBuild origin: aWeapon [
	^ aBuild
]

{ #category : 'testing' }
CGTGUnwaveringRule >> hasUnwaveringOn: aWeapon [
	^ (aWeapon talents flatCollect: #gameplayRules)
		anySatisfy: [ :rule | rule encounterStateKey == self encounterStateKey ]
]

{ #category : 'encounter state' }
CGTGUnwaveringRule >> nextStateAfter: anEvent state: previousState in: aBuild origin: aWeapon [
	anEvent weaponSwap
		ifNotNil: [ :swap | 
			^ self
				stateAfterSwap: swap
				in: aBuild
				origin: aWeapon
				previousState: previousState ].
	((anEvent isWeaponDefeatFrom: aWeapon)
		and: [ previousState notNil
				and: [ previousState isActiveFor: aWeapon at: anEvent time ] ])
		ifTrue: [ ^ CGTGUnwaveringState activeFor: aWeapon until: anEvent time + 5 ].
	^ previousState
]

{ #category : 'stats' }
CGTGUnwaveringRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	| state |
	aContext sourceItem == aWeapon ifFalse: [ ^ #() ].
	state := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	(state isActiveFor: aWeapon at: aBuild confirmedServerTime) ifFalse: [ ^ #() ].
	^ self contributions
]

{ #category : 'encounter state' }
CGTGUnwaveringRule >> stateAfterSwap: aSwap in: aBuild origin: aWeapon previousState: previousState [
	(aBuild includesWeaponsInSwap: aSwap) ifFalse: [ ^ previousState ].
	aSwap source == aWeapon
		ifTrue: [ ^ CGTGUnwaveringState lockedUntil: aSwap time + 5 ].
	aSwap target == aWeapon ifFalse: [ ^ previousState ].
	(self hasUnwaveringOn: aSwap source) ifTrue: [ ^ previousState ].
	(previousState isNil or: [ previousState canActivateAt: aSwap time ])
		ifTrue: [ ^ CGTGUnwaveringState activeFor: aWeapon until: aSwap time + 5 ].
	^ previousState
]

{ #category : 'testing' }
CGTGUnwaveringRule >> triggersOnWeaponSwap [
	^ true
]
