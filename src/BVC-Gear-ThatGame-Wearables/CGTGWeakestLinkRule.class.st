Class {
	#name : 'CGTGWeakestLinkRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'gameplay' }
CGTGWeakestLinkRule >> effectsFor: anEvent in: aBuild origin: aGlove [
	^ #()
]

{ #category : 'gameplay' }
CGTGWeakestLinkRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aGlove [
	anEvent kind == #combatRosterObserved ifFalse: [ ^ previous ].
	^ (aBuild equipmentPeriodFor: aGlove) -> (anEvent factAt: #combatEnemies)
]

{ #category : 'private' }
CGTGWeakestLinkRule >> priorityTierOf: anEnemy [
	| role |
	role := anEnemy role.
	(#(hunter rogue leader tank shield heavyWeapons rpg medic controller warhound marauder)
		includes: role) ifTrue: [ ^ 1 ].
	(#(support engineer bodyguard immobilizer bomber miniTank droneOperator)
		includes: role) ifTrue: [ ^ 2 ].
	^ 3
]

{ #category : 'gameplay' }
CGTGWeakestLinkRule >> statContributionsFor: aContext in: aBuild origin: aGlove [
	| state weapon pvp enemies target priority |
	weapon := aContext weaponContext ifNil: [ ^ #() ].
	(aBuild includesEquippedWeapon: weapon sourceItem) ifFalse: [ ^ #() ].
	state := (aBuild ruleStateFor: self origin: aGlove) ifNil: [ ^ #() ].
	state key == (aBuild equipmentPeriodFor: aGlove) ifFalse: [ ^ #() ].
	pvp := aContext effectiveCombatMode == #pvp.
	enemies := pvp
			ifTrue: [ state value reject: #isPlayerAgent ]
			ifFalse: [ state value ].
	target := enemies
			detect: [ :enemy | enemy actor == weapon target ]
			ifNone: [ ^ #() ].
	priority := self priorityTierOf: target.
	(enemies anySatisfy: [ :enemy | (self priorityTierOf: enemy) > priority ])
		ifTrue: [ ^ #() ].
	^ {CGStatContribution
			amplifier: (pvp ifTrue: [ 1.18 ] ifFalse: [ 1.30 ])
			to: weaponDamage
			scope: CGStatScope unrestricted}
]

{ #category : 'initialization' }
CGTGWeakestLinkRule >> weaponDamage: anAttribute [
	weaponDamage := anAttribute
]
