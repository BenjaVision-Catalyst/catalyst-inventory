"
Tracks Cooler’s independently decaying ally-hit stacks.
"
Class {
	#name : 'CGTGRefreshingRule',
	#superclass : 'CGStatModifierRule',
	#category : 'BVC-Gear-ThatGame-Rifles',
	#package : 'BVC-Gear-ThatGame-Rifles'
}

{ #category : 'testing' }
CGTGRefreshingRule >> acceptsAllyHit: anEvent from: aWeapon [
	^ anEvent kind == #weaponAllyHit
		and: [ anEvent source == aWeapon and: [ anEvent target notNil ] ]
]

{ #category : 'effects' }
CGTGRefreshingRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| expiry |
	(self acceptsAllyHit: anEvent from: aWeapon) ifFalse: [ ^ #() ].
	expiry := (self
			newExpiryAfter: anEvent
			with: (aBuild ruleStateFor: self origin: aWeapon)) ifNil: [ ^ #() ].
	^ {CGTGRefreshingEffect
			grant: self contributions
			to: anEvent target
			expiresAt: expiry}
]

{ #category : 'decay' }
CGTGRefreshingRule >> newExpiryAfter: anEvent with: previousExpiries [
	| time previous interval |
	time := anEvent time.
	interval := CGTGRefreshingEffect stackDecaySeconds.
	previous := previousExpiries
			ifNotNil: [ previousExpiries at: anEvent target ifAbsent: [ nil ] ].
	(previous isNil or: [ time >= previous ]) ifTrue: [ ^ time + interval ].
	(CGTGRefreshingEffect stacksExpiringAt: previous at: time) = 5
		ifTrue: [ ^ nil ].
	^ previous + interval
]

{ #category : 'encounter state' }
CGTGRefreshingRule >> nextStateAfter: anEvent state: previousExpiries origin: aWeapon [
	| updated expiry |
	(self acceptsAllyHit: anEvent from: aWeapon) ifFalse: [ ^ previousExpiries ].
	expiry := (self newExpiryAfter: anEvent with: previousExpiries)
			ifNil: [ ^ previousExpiries ].
	updated := previousExpiries
			ifNil: [ IdentityDictionary new ]
			ifNotNil: [ previousExpiries copy ].
	updated at: anEvent target put: expiry.
	^ updated
]

{ #category : 'stats' }
CGTGRefreshingRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	^ #()
]
