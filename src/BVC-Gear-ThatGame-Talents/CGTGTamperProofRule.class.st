"
Applies Shock when a hostile approaches an armed gadget whose cooldown is ready.
"
Class {
	#name : 'CGTGTamperProofRule',
	#superclass : 'CGTGGadgetDeploymentRule',
	#instVars : [
		'pveCooldown',
		'pvpCooldown'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'testing' }
CGTGTamperProofRule >> armedOn: anEvent recorded: entries in: aBuild [
	| gadget timer radius |
	anEvent kind == #gadgetApproached ifFalse: [ ^ false ].
	gadget := anEvent source.
	(aBuild isGadgetDeployed: gadget) ifFalse: [ ^ false ].
	timer := entries at: gadget ifAbsent: [ ^ false ].
	(timer key == (aBuild equipmentPeriodFor: gadget)
		and: [ anEvent time >= timer value ]) ifFalse: [ ^ false ].
	radius := anEvent combatMode == #pvp ifTrue: [ 4 ] ifFalse: [ 3 ].
	^ (anEvent factAt: #distanceMetres) <= radius
]

{ #category : 'gameplay' }
CGTGTamperProofRule >> effectsFor: anEvent in: aBuild origin: aVest [
	| period entries |
	anEvent kind == #gadgetApproached ifFalse: [ ^ #() ].
	period := (aBuild equipmentPeriodFor: aVest) ifNil: [ ^ #() ].
	entries := self
			entriesIn: (aBuild ruleStateFor: self origin: aVest)
			during: period.
	(self
		armedOn: anEvent
		recorded: entries
		in: aBuild) ifFalse: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #applyStatus
			target: anEvent target
			value: #shock
			confirms: #statusApplied}
]

{ #category : 'encounter state' }
CGTGTamperProofRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aVest [
	| period entries gadget delay |
	(#(gadgetDeployed gadgetDeploymentEnded gadgetBroken gadgetApproached)
		includes: anEvent kind) ifFalse: [ ^ previous ].
	period := (aBuild equipmentPeriodFor: aVest) ifNil: [ ^ nil ].
	gadget := anEvent source.
	entries := (self entriesIn: previous during: period) copy.
	(#(gadgetDeploymentEnded gadgetBroken) includes: anEvent kind)
		ifTrue: [ entries removeKey: gadget ifAbsent: [  ] ].
	(anEvent kind == #gadgetDeployed
		and: [ (self includesGadget: gadget in: aBuild)
				and: [ (aBuild isGadgetDeployed: gadget) not ] ])
		ifTrue: [ entries
				at: gadget
				put: (aBuild equipmentPeriodFor: gadget) -> (anEvent time + 2) ].
	(self
		armedOn: anEvent
		recorded: entries
		in: aBuild)
		ifTrue: [ delay := anEvent combatMode == #pvp
					ifTrue: [ pvpCooldown ]
					ifFalse: [ pveCooldown ].
			entries
				at: gadget
				put: (aBuild equipmentPeriodFor: gadget) -> (anEvent time + delay) ].
	^ self stateWith: entries during: period
]

{ #category : 'configuring' }
CGTGTamperProofRule >> pveCooldown: pveSeconds pvpCooldown: pvpSeconds [
	self requireCatalogDraft.
	pveCooldown := pveSeconds.
	pvpCooldown := pvpSeconds
]
