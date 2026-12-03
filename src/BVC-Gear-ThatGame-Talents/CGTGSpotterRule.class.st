"
Amplifies damage from weapons and gadgets against a pulsed target.
"
Class {
	#name : 'CGTGSpotterRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage',
		'gadgetDamage',
		'pve',
		'pvp'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'publishing' }
CGTGSpotterRule >> catalogDependencies [
	^ {weaponDamage.
		gadgetDamage}
]

{ #category : 'gameplay' }
CGTGSpotterRule >> effectsFor: anEvent in: aBuild origin: anOrigin [
	^ #()
]

{ #category : 'stat calculation' }
CGTGSpotterRule >> statContributionsFor: aContext in: aBuild origin: anOrigin [
	| factor |
	(aContext targetHasStatus: #pulse) ifFalse: [ ^ #() ].
	factor := aContext effectiveCombatMode == #pvp ifTrue: [ pvp ] ifFalse: [ pve ].
	^ {CGStatContribution
			amplifier: factor
			to: weaponDamage
			scope: CGStatScope unrestricted.
		CGStatContribution
			amplifier: factor
			to: gadgetDamage
			scope: CGStatScope unrestricted}
]

{ #category : 'configuring' }
CGTGSpotterRule >> weaponDamage: aWeaponAttribute gadgetDamage: aGadgetAttribute pve: aPvEFactor pvp: aPvPFactor [
	self requireCatalogDraft.
	weaponDamage := aWeaponAttribute.
	gadgetDamage := aGadgetAttribute.
	pve := aPvEFactor.
	pvp := aPvPFactor
]
