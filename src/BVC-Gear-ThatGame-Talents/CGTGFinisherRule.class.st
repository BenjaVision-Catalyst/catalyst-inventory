"
Trades a recent defeat for a timed critical-hit bonus when the talent weapon is swapped away.
"
Class {
	#name : 'CGTGFinisherRule',
	#superclass : 'CGStatModifierRule',
	#instVars : [
		'killWindowSeconds',
		'durationSeconds'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'configuring' }
CGTGFinisherRule >> killWindowSeconds: aWindow durationSeconds: aDuration [
	self requireCatalogDraft.
	CGAttributeValue validateMagnitude: aWindow.
	CGAttributeValue validateMagnitude: aDuration.
	(aWindow > 0 and: [ aDuration > 0 ])
		ifFalse: [ self error: 'Finisher needs positive durations' ].
	killWindowSeconds := aWindow.
	durationSeconds := aDuration
]

{ #category : 'encounter state' }
CGTGFinisherRule >> nextStateAfter: anEvent state: previousState in: aBuild origin: aWeapon [
	| swap expiry |
	expiry := previousState ifNotNil: [ :presentValue | presentValue expiresAt ].
	(anEvent isWeaponDefeatFrom: aWeapon)
		ifTrue: [ ^ CGTGFinisherState defeatedAt: anEvent time expiresAt: expiry ].
	swap := anEvent weaponSwap ifNil: [ ^ previousState ].
	(swap source == aWeapon
		and: [ previousState notNil and: [ previousState defeatedAt notNil ] ])
		ifFalse: [ ^ previousState ].
	(aBuild includesWeaponsInSwap: swap) ifFalse: [ ^ previousState ].
	swap time - previousState defeatedAt >= killWindowSeconds
		ifTrue: [ ^ previousState ].
	(previousState isActiveAt: swap time)
		ifFalse: [ expiry := swap time + durationSeconds ].
	^ CGTGFinisherState defeatedAt: nil expiresAt: expiry
]

{ #category : 'stats' }
CGTGFinisherRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	| state |
	(aBuild includesEquippedWeapon: aContext sourceItem) ifFalse: [ ^ #() ].
	state := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	(state isActiveAt: aBuild confirmedServerTime) ifFalse: [ ^ #() ].
	^ self contributions
]

{ #category : 'testing' }
CGTGFinisherRule >> triggersOnWeaponSwap [
	^ true
]
