"
Tracks separate expiry times for critical-hit damage stacks.
"
Class {
	#name : 'CGTGObliterateRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage',
		'group',
		'pveCap',
		'pvpCap'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'encounter state' }
CGTGObliterateRule >> activeExpiriesIn: aState mode: aMode at: aTime [
	| expiries |
	expiries := aState
			ifNil: [ #() ]
			ifNotNil: [ :profiles | profiles at: aMode ifAbsent: [ #() ] ].
	^ expiries select: [ :expiry | aTime < expiry ]
]

{ #category : 'publishing' }
CGTGObliterateRule >> catalogDependencies [
	^ {weaponDamage.
		group}
]

{ #category : 'gameplay' }
CGTGObliterateRule >> effectsFor: anEvent in: aBuild origin: anOrigin [
	^ #()
]

{ #category : 'testing' }
CGTGObliterateRule >> isEquippedWeaponCriticalHit: anEvent in: aBuild [
	^ anEvent hitEnemy
		and: [ (anEvent factAt: #critical) == true
				and: [ (aBuild equippedItems identityIncludes: anEvent source)
						and: [ anEvent source item isWeapon ] ] ]
]

{ #category : 'encounter state' }
CGTGObliterateRule >> nextStateAfter: anEvent state: previousState in: aBuild origin: aVest [
	| mode cap active nextState |
	(self isEquippedWeaponCriticalHit: anEvent in: aBuild)
		ifFalse: [ ^ previousState ].
	mode := anEvent combatMode.
	cap := mode == #pvp ifTrue: [ pvpCap ] ifFalse: [ pveCap ].
	active := self
			activeExpiriesIn: previousState
			mode: mode
			at: anEvent time.
	active size >= cap ifTrue: [ ^ previousState ].
	nextState := previousState
			ifNil: [ Dictionary new ]
			ifNotNil: [ previousState copy ].
	nextState at: mode put: (active copyWith: anEvent time + 10).
	^ nextState
]

{ #category : 'stat calculation' }
CGTGObliterateRule >> statContributionsFor: aContext in: aBuild origin: aVest [
	| active |
	active := self
			activeExpiriesIn: (aBuild ruleStateFor: self origin: aVest)
			mode: aContext effectiveCombatMode
			at: aBuild confirmedServerTime.
	active ifEmpty: [ ^ #() ].
	^ {CGStatContribution
			groupBonus: active size * 0.01
			to: weaponDamage
			group: group
			scope: CGStatScope unrestricted}
]

{ #category : 'configuring' }
CGTGObliterateRule >> weaponDamage: anAttribute group: aGroup pveCap: aPvELimit pvpCap: aPvPLimit [
	self requireCatalogDraft.
	weaponDamage := anAttribute.
	group := aGroup.
	pveCap := aPvELimit.
	pvpCap := aPvPLimit
]
