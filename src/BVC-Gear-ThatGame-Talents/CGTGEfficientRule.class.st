"
Modifies armor-kit use after the vest has been continuously equipped long enough.
"
Class {
	#name : 'CGTGEfficientRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'pve',
		'pvp'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'gameplay' }
CGTGEfficientRule >> effectsFor: anEvent in: aBuild origin: aVest [
	| profile period started sample |
	anEvent kind == #armorKitUsed ifFalse: [ ^ #() ].
	period := (aBuild equipmentPeriodFor: aVest) ifNil: [ ^ #() ].
	started := period startedAt ifNil: [ ^ #() ].
	profile := anEvent combatMode == #pvp ifTrue: [ pvp ] ifFalse: [ pve ].
	anEvent time < (started + profile first) ifTrue: [ ^ #() ].
	sample := (anEvent factAt: #chanceSample) ifNil: [ ^ #() ].
	^ {CGArmorKitUseModifier
			for: anEvent target
			retainsKit: sample < profile second
			specializationFactor: profile third}
]

{ #category : 'configuring' }
CGTGEfficientRule >> pve: pveProfile pvp: pvpProfile [
	self requireCatalogDraft.
	pve := pveProfile asArray copy.
	pvp := pvpProfile asArray copy
]
