"
Selects one shared timed bonus when the build swaps to or from a talent weapon.
"
Class {
	#name : 'CGTGBackAndForthRule',
	#superclass : 'CGStatModifierRule',
	#instVars : [
		'outgoingContributions',
		'durationSeconds'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'catalog' }
CGTGBackAndForthRule >> catalogDependencies [
	^ super catalogDependencies , outgoingContributions
]

{ #category : 'encounter state' }
CGTGBackAndForthRule >> encounterStateKey [
	^ CGTGBackAndForthRule
]

{ #category : 'encounter state' }
CGTGBackAndForthRule >> encounterStateOwnerIn: aBuild origin: anOrigin [
	^ aBuild
]

{ #category : 'encounter state' }
CGTGBackAndForthRule >> nextStateAfter: anEvent state: previousWindow in: aBuild origin: aWeapon [
	| swap selected bonuses |
	swap := anEvent weaponSwap ifNil: [ ^ previousWindow ].
	(aBuild includesWeaponsInSwap: swap) ifFalse: [ ^ previousWindow ].
	selected := swap
			talentSourceMatching: [ :weapon | (self swapRulesOn: weapon) notEmpty ].
	selected == aWeapon ifFalse: [ ^ previousWindow ].
	(self swapRulesOn: aWeapon) size = 1
		ifFalse: [ self error: 'The selected weapon needs a single matching swap talent' ].
	bonuses := selected == swap target
			ifTrue: [ self contributions ]
			ifFalse: [ outgoingContributions ].
	^ CGTGBackAndForthWindow
		rule: self
		origin: aWeapon
		contributions: bonuses
		expiresAt: swap time + durationSeconds
]

{ #category : 'configuring' }
CGTGBackAndForthRule >> outgoingContributions: someContributions durationSeconds: seconds [
	self requireCatalogDraft.
	CGAttributeValue validateMagnitude: seconds.
	seconds > 0 ifFalse: [ self error: 'The swap bonus duration must be positive' ].
	outgoingContributions := someContributions asArray copy.
	durationSeconds := seconds
]

{ #category : 'stats' }
CGTGBackAndForthRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	| window |
	(aBuild includesEquippedWeapon: aContext sourceItem) ifFalse: [ ^ #() ].
	window := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	(window
		isActiveAt: aBuild confirmedServerTime
		for: self
		origin: aWeapon) ifFalse: [ ^ #() ].
	^ window contributions
]

{ #category : 'testing' }
CGTGBackAndForthRule >> swapRulesOn: aWeapon [
	^ (aWeapon talents flatCollect: #gameplayRules)
		select: [ :rule | rule encounterStateKey == self encounterStateKey ]
]

{ #category : 'testing' }
CGTGBackAndForthRule >> triggersOnWeaponSwap [
	^ true
]
