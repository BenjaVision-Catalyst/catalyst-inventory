"
Repairs part of the wearer’s maximum armor on confirmed depletion.
"
Class {
	#name : 'CGTGUnbreakableRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'pve',
		'pvp'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'testing' }
CGTGUnbreakableRule >> canActivateOn: anEvent state: readyAt [
	^ anEvent kind == #armorDepleted
		and: [ (anEvent factAt: #maximumArmor) notNil
				and: [ readyAt isNil or: [ anEvent time >= readyAt ] ] ]
]

{ #category : 'gameplay' }
CGTGUnbreakableRule >> effectsFor: anEvent in: aBuild origin: aVest [
	| points |
	(self canActivateOn: anEvent state: (aBuild ruleStateFor: self origin: aVest))
		ifFalse: [ ^ #() ].
	points := (anEvent factAt: #maximumArmor) * (self profileFor: anEvent) first.
	^ {CGGameplayEffect
			kind: #repairArmor
			target: anEvent target
			value: points
			confirms: #armorRepaired}
]

{ #category : 'encounter state' }
CGTGUnbreakableRule >> nextStateAfter: anEvent state: readyAt origin: aVest [
	^ (self canActivateOn: anEvent state: readyAt)
		ifTrue: [ anEvent time + (self profileFor: anEvent) second ]
		ifFalse: [ readyAt ]
]

{ #category : 'profiles' }
CGTGUnbreakableRule >> profileFor: anEvent [
	^ anEvent combatMode == #pvp ifTrue: [ pvp ] ifFalse: [ pve ]
]

{ #category : 'configuring' }
CGTGUnbreakableRule >> pve: pveProfile pvp: pvpProfile [
	self requireCatalogDraft.
	pve := pveProfile asArray copy.
	pvp := pvpProfile asArray copy
]
