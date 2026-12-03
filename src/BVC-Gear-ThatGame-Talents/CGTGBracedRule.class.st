"
Adds weapon handling while the wearer is in cover.
"
Class {
	#name : 'CGTGBracedRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponHandling',
		'pve',
		'pvp'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'publishing' }
CGTGBracedRule >> catalogDependencies [
	^ {weaponHandling}
]

{ #category : 'gameplay' }
CGTGBracedRule >> effectsFor: anEvent in: aBuild origin: anOrigin [
	^ #()
]

{ #category : 'stat calculation' }
CGTGBracedRule >> statContributionsFor: aContext in: aBuild origin: anOrigin [
	| bonus |
	aContext inCover ifFalse: [ ^ #() ].
	bonus := aContext effectiveCombatMode == #pvp ifTrue: [ pvp ] ifFalse: [ pve ].
	^ {CGStatContribution
			flat: bonus
			to: weaponHandling
			scope: CGStatScope unrestricted}
]

{ #category : 'configuring' }
CGTGBracedRule >> weaponHandling: anAttribute pve: aPvEBonus pvp: aPvPBonus [
	self requireCatalogDraft.
	weaponHandling := anAttribute.
	pve := aPvEBonus.
	pvp := aPvPBonus
]
