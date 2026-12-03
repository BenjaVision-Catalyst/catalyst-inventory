"
Protects the wearer’s deployed Shield and grants bonus armor to the other allies.
"
Class {
	#name : 'CGTGVanguardRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'pve',
		'pvp'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'testing' }
CGTGVanguardRule >> canActivateOn: anEvent readyAt: readyAt in: aBuild [
	| shield |
	anEvent kind == #gadgetDeployed ifFalse: [ ^ false ].
	(readyAt notNil and: [ anEvent time < readyAt ]) ifTrue: [ ^ false ].
	shield := anEvent source.
	^ (aBuild includesEquippedGadget: shield)
		and: [ shield type isShield and: [ (aBuild isGadgetDeployed: shield) not ] ]
]

{ #category : 'gameplay' }
CGTGVanguardRule >> effectsFor: anEvent in: aBuild origin: aVest [
	| profile shieldEffect armor allies |
	(self
		canActivateOn: anEvent
		readyAt: (aBuild ruleStateFor: self origin: aVest)
		in: aBuild) ifFalse: [ ^ #() ].
	profile := self profileFor: anEvent.
	shieldEffect := (CGGameplayEffect
			kind: #grantShieldInvulnerability
			target: anEvent source
			value: true
			confirms: #shieldInvulnerabilityGranted)
			initializeDurationSeconds: profile first.
	armor := anEvent factAt: #wearerArmor.
	allies := (anEvent factAt: #alliedRecipients) ifNil: [ #() ].
	^ {shieldEffect}
		, (allies
				collect: [ :ally | 
					(CGGameplayEffect
						kind: #grantBonusArmorPoints
						target: ally
						value: armor maximum * profile second
						confirms: #bonusArmorGranted) initializeDurationSeconds: profile third ])
]

{ #category : 'encounter state' }
CGTGVanguardRule >> nextStateAfter: anEvent state: readyAt in: aBuild origin: aVest [
	^ (self
		canActivateOn: anEvent
		readyAt: readyAt
		in: aBuild)
		ifTrue: [ anEvent time + (self profileFor: anEvent) fourth ]
		ifFalse: [ readyAt ]
]

{ #category : 'profiles' }
CGTGVanguardRule >> profileFor: anEvent [
	^ anEvent combatMode == #pvp ifTrue: [ pvp ] ifFalse: [ pve ]
]

{ #category : 'configuring' }
CGTGVanguardRule >> pve: pveProfile pvp: pvpProfile [
	self requireCatalogDraft.
	pve := pveProfile asArray copy.
	pvp := pvpProfile asArray copy
]
