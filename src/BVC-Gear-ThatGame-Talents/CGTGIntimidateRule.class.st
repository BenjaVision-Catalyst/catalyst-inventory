"
Accrues close-range damage stacks while the wearer has bonus armor.
"
Class {
	#name : 'CGTGIntimidateRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage',
		'pveCap',
		'pvpCap'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'publishing' }
CGTGIntimidateRule >> catalogDependencies [
	^ {weaponDamage}
]

{ #category : 'gameplay' }
CGTGIntimidateRule >> effectsFor: anEvent in: aBuild origin: aVest [
	^ #()
]

{ #category : 'encounter state' }
CGTGIntimidateRule >> nextStateAfter: anEvent state: startedAt origin: aVest [
	| amount |
	anEvent kind == #bonusArmorChanged ifFalse: [ ^ startedAt ].
	amount := anEvent factAt: #bonusArmor.
	(amount notNil and: [ amount > 0 ]) ifFalse: [ ^ nil ].
	^ startedAt ifNil: [ anEvent time ]
]

{ #category : 'stat calculation' }
CGTGIntimidateRule >> statContributionsFor: aContext in: aBuild origin: aVest [
	| facts distance startedAt stacks cap factor |
	facts := aContext weaponContext ifNil: [ ^ #() ].
	distance := facts distanceMetres.
	(distance isNil or: [ distance > 10 ]) ifTrue: [ ^ #() ].
	startedAt := (aBuild ruleStateFor: self origin: aVest) ifNil: [ ^ #() ].
	aContext effectiveCombatMode == #pvp
		ifTrue: [ cap := pvpCap.
			factor := 1.02 ]
		ifFalse: [ cap := pveCap.
			factor := 1.04 ].
	stacks := (aBuild confirmedServerTime - startedAt) floor * 3 min: cap.
	stacks <= 0 ifTrue: [ ^ #() ].
	^ {CGStatContribution
			amplifier: (factor raisedTo: stacks)
			to: weaponDamage
			scope: CGStatScope unrestricted}
]

{ #category : 'configuring' }
CGTGIntimidateRule >> weaponDamage: anAttribute pveCap: aPvECap pvpCap: aPvPCap [
	self requireCatalogDraft.
	weaponDamage := anAttribute.
	pveCap := aPvECap.
	pvpCap := aPvPCap
]
