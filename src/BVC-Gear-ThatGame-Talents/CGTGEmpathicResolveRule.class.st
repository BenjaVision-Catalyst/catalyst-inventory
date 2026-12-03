"
Grants a timed damage bonus after the wearer repairs an ally or themself.
"
Class {
	#name : 'CGTGEmpathicResolveRule',
	#superclass : 'CGTGTeamDamageRule',
	#instVars : [
		'pve',
		'pvp'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'gameplay' }
CGTGEmpathicResolveRule >> effectsFor: anEvent in: aBuild origin: aVest [
	| tier mode profile limits bonus |
	(anEvent kind == #armorRepaired
		and: [ (anEvent factAt: #repairAmount) notNil
				and: [ anEvent source == anEvent target or: [ (anEvent factAt: #allied) == true ] ] ])
		ifFalse: [ ^ #() ].
	tier := anEvent factAt: #gadgetTier.
	mode := anEvent combatMode.
	profile := mode == #pvp ifTrue: [ pvp ] ifFalse: [ pve ].
	limits := anEvent source == anEvent target
			ifTrue: [ profile second ]
			ifFalse: [ profile third ].
	bonus := limits first + ((limits second - limits first) * tier / 6).
	^ {CGReplacingTimedStatEffect
			grant: (self damageContributions: bonus combatMode: mode)
			to: anEvent target
			expiresAt: anEvent time + profile first
			replacing: aVest}
]

{ #category : 'configuring' }
CGTGEmpathicResolveRule >> pve: pveProfile pvp: pvpProfile [
	self requireCatalogDraft.
	pve := pveProfile asArray copy.
	pvp := pvpProfile asArray copy
]
