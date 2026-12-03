"
Adjusts Agitator’s threat and tracks the bonus earned by holstering it.
"
Class {
	#name : 'CGTGPerturbRule',
	#superclass : 'CGStatModifierRule',
	#instVars : [
		'threat',
		'holsteredThreat'
	],
	#category : 'BVC-Gear-ThatGame-AssaultRifles',
	#package : 'BVC-Gear-ThatGame-AssaultRifles'
}

{ #category : 'catalog' }
CGTGPerturbRule >> catalogDependencies [
	^ super catalogDependencies
		, {threat.
				holsteredThreat}
]

{ #category : 'encounter state' }
CGTGPerturbRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aWeapon [
	| swap |
	swap := anEvent weaponSwap ifNil: [ ^ previous ].
	(aBuild includesWeaponsInSwap: swap) ifFalse: [ ^ previous ].
	swap source == aWeapon ifTrue: [ ^ CGTGPerturbState holsteredAt: swap time ].
	swap target == aWeapon ifFalse: [ ^ previous ].
	(previous notNil and: [ previous isPrimedAt: swap time ])
		ifTrue: [ ^ CGTGPerturbState bonusesUntil: swap time + 20 ].
	^ nil
]

{ #category : 'stats' }
CGTGPerturbRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	| source state |
	source := aContext sourceItem.
	(aBuild includesEquippedWeapon: source) ifFalse: [ ^ #() ].
	source == aWeapon
		ifFalse: [ ^ (aBuild activeHandheldItems identityIncludes: aWeapon)
				ifTrue: [ #() ]
				ifFalse: [ {holsteredThreat} ] ].
	state := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	^ (state hasBonusesAt: aBuild confirmedServerTime)
		ifTrue: [ self contributions ]
		ifFalse: [ #() ]
]

{ #category : 'configuration' }
CGTGPerturbRule >> threat: anAttribute [
	self requireCatalogDraft.
	threat := anAttribute.
	holsteredThreat := CGStatContribution
			amplifier: 0.50
			to: anAttribute
			scope: CGStatScope unrestricted
]
