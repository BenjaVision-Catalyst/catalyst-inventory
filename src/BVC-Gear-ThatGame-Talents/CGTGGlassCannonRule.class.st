"
Amplifies outgoing damage and incoming damage while the talent is equipped.
"
Class {
	#name : 'CGTGGlassCannonRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'damageDealt',
		'damageTaken',
		'pve',
		'pvp'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'publishing' }
CGTGGlassCannonRule >> catalogDependencies [
	^ {damageDealt.
		damageTaken}
]

{ #category : 'configuring' }
CGTGGlassCannonRule >> damageDealt: anOutgoingAttribute damageTaken: anIncomingAttribute pve: pveFactors pvp: pvpFactors [
	self requireCatalogDraft.
	damageDealt := anOutgoingAttribute.
	damageTaken := anIncomingAttribute.
	pve := pveFactors asArray copy.
	pvp := pvpFactors asArray copy
]

{ #category : 'gameplay' }
CGTGGlassCannonRule >> effectsFor: anEvent in: aBuild origin: anOrigin [
	^ #()
]

{ #category : 'stat calculation' }
CGTGGlassCannonRule >> statContributionsFor: aContext in: aBuild origin: anOrigin [
	| factors |
	factors := aContext effectiveCombatMode == #pvp
			ifTrue: [ pvp ]
			ifFalse: [ pve ].
	^ {CGStatContribution
			amplifier: factors first
			to: damageDealt
			scope: CGStatScope unrestricted.
		CGStatContribution
			amplifier: factors second
			to: damageTaken
			scope: CGStatScope unrestricted}
]
