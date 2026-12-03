"
Repairs low wearer armor after an eligible headshot from cover.
"
Class {
	#name : 'CGTGEntrenchRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'pve',
		'pvp'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'gameplay' }
CGTGEntrenchRule >> effectsFor: anEvent in: aBuild origin: aVest [
	| armor |
	armor := (self
			eligibleArmorOn: anEvent
			readyAt: (aBuild ruleStateFor: self origin: aVest)
			in: aBuild) ifNil: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #repairArmor
			target: armor wearer
			value: armor maximum * (self profileFor: anEvent) second
			confirms: #armorRepaired}
]

{ #category : 'gameplay' }
CGTGEntrenchRule >> eligibleArmorOn: anEvent readyAt: readyAt in: aBuild [
	| armor |
	(anEvent hitEnemy
		and: [ anEvent wasHeadshot
				and: [ (anEvent factAt: #inCover) == true
						and: [ aBuild includesEquippedWeapon: anEvent source ] ] ])
		ifFalse: [ ^ nil ].
	(readyAt notNil and: [ anEvent time < readyAt ]) ifTrue: [ ^ nil ].
	armor := (anEvent factAt: #wearerArmor) ifNil: [ ^ nil ].
	^ armor fractionRemaining < (self profileFor: anEvent) first ifTrue: [ armor ]
]

{ #category : 'encounter state' }
CGTGEntrenchRule >> nextStateAfter: anEvent state: readyAt in: aBuild origin: aVest [
	^ (self
		eligibleArmorOn: anEvent
		readyAt: readyAt
		in: aBuild)
		ifNil: [ readyAt ]
		ifNotNil: [ anEvent time + (self profileFor: anEvent) third ]
]

{ #category : 'profiles' }
CGTGEntrenchRule >> profileFor: anEvent [
	^ anEvent combatMode == #pvp ifTrue: [ pvp ] ifFalse: [ pve ]
]

{ #category : 'configuring' }
CGTGEntrenchRule >> pve: aPvEProfile pvp: aPvPProfile [
	self requireCatalogDraft.
	pve := aPvEProfile asArray copy.
	pvp := aPvPProfile asArray copy
]
