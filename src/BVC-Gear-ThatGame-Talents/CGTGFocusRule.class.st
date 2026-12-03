"
Builds Total Weapon Damage over uninterrupted high-magnification aim.
"
Class {
	#name : 'CGTGFocusRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage',
		'group',
		'pveRate',
		'pvpRate',
		'cap'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'publishing' }
CGTGFocusRule >> catalogDependencies [
	^ {weaponDamage.
		group}
]

{ #category : 'gameplay' }
CGTGFocusRule >> effectsFor: anEvent in: aBuild origin: aVest [
	^ #()
]

{ #category : 'encounter state' }
CGTGFocusRule >> nextStateAfter: anEvent state: previousState in: aBuild origin: aVest [
	| source magnification swap |
	source := anEvent source.
	swap := anEvent weaponSwap.
	(previousState notNil
		and: [ source == previousState key
				and: [ anEvent kind == #weaponUnscoped
						or: [ swap notNil and: [ aBuild includesWeaponsInSwap: swap ] ] ] ])
		ifTrue: [ ^ nil ].
	(anEvent kind == #weaponScoped and: [ aBuild includesEquippedWeapon: source ])
		ifFalse: [ ^ previousState ].
	magnification := anEvent factAt: #scopeMagnification.
	(magnification isNil or: [ magnification < 8 ]) ifTrue: [ ^ nil ].
	^ (previousState notNil and: [ previousState key == source ])
		ifTrue: [ previousState ]
		ifFalse: [ source -> anEvent time ]
]

{ #category : 'stat calculation' }
CGTGFocusRule >> statContributionsFor: aContext in: aBuild origin: aVest [
	| state seconds rate |
	state := aBuild ruleStateFor: self origin: aVest.
	(state notNil
		and: [ aContext sourceItem == state key
				and: [ aBuild includesEquippedWeapon: state key ] ]) ifFalse: [ ^ #() ].
	seconds := (aBuild confirmedServerTime - state value) floor.
	seconds <= 0 ifTrue: [ ^ #() ].
	rate := aContext effectiveCombatMode == #pvp
			ifTrue: [ pvpRate ]
			ifFalse: [ pveRate ].
	^ {CGStatContribution
			groupBonus: (seconds * rate min: cap)
			to: weaponDamage
			group: group
			scope: CGStatScope unrestricted}
]

{ #category : 'configuring' }
CGTGFocusRule >> weaponDamage: anAttribute group: aGroup pveRate: pvePerSecond pvpRate: pvpPerSecond cap: aCap [
	self requireCatalogDraft.
	weaponDamage := anAttribute.
	group := aGroup.
	pveRate := pvePerSecond.
	pvpRate := pvpPerSecond.
	cap := aCap
]
