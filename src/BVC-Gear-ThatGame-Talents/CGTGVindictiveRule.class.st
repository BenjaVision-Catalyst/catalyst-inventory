"
Grants a timed critical-hit buff to the wearer and nearby allies on a qualifying defeat.
"
Class {
	#name : 'CGTGVindictiveRule',
	#superclass : 'CGStatModifierRule',
	#instVars : [
		'range'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'testing' }
CGTGVindictiveRule >> canGrantFor: anEvent origin: aWeapon previousExpiry: anExpiry [
	^ (anEvent isWeaponDefeatFrom: aWeapon)
		and: [ (anEvent factAt: #targetStatusAffected) == true
				and: [ (anEvent factAt: #attacker) notNil
						and: [ anExpiry isNil or: [ anEvent time >= anExpiry ] ] ] ]
]

{ #category : 'evaluation' }
CGTGVindictiveRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| expiresAt attacker effects |
	(self
		canGrantFor: anEvent
		origin: aWeapon
		previousExpiry: (aBuild ruleStateFor: self origin: aWeapon))
		ifFalse: [ ^ #() ].
	expiresAt := anEvent time + 20.
	attacker := anEvent factAt: #attacker.
	effects := OrderedCollection
			with: (CGTimedStatEffect
					grant: self contributions
					to: attacker
					expiresAt: expiresAt).
	(anEvent factAt: #allyDistances)
		ifNotNil: [ :distances | 
			distances
				do: [ :entry | 
					(entry key ~~ attacker and: [ entry value <= range ])
						ifTrue: [ effects
								add: (CGTimedStatEffect
										grant: self contributions
										to: entry key
										expiresAt: expiresAt) ] ] ].
	^ effects
]

{ #category : 'encounter state' }
CGTGVindictiveRule >> nextStateAfter: anEvent state: previousExpiry origin: aWeapon [
	^ (self
		canGrantFor: anEvent
		origin: aWeapon
		previousExpiry: previousExpiry)
		ifTrue: [ anEvent time + 20 ]
		ifFalse: [ previousExpiry ]
]

{ #category : 'configuration' }
CGTGVindictiveRule >> range: aDistance [
	self requireCatalogDraft.
	CGAttributeValue validateMagnitude: aDistance.
	aDistance >= 0 ifFalse: [ self error: 'The ally radius must be nonnegative' ].
	range := aDistance
]

{ #category : 'stats' }
CGTGVindictiveRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	^ #()
]
