Class {
	#name : 'CGTGTransferenceOverclockRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'hiveType',
		'gadgetHaste'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'gameplay' }
CGTGTransferenceOverclockRule >> effectsFor: anEvent in: aBuild origin: aGlove [
	| mode effects |
	anEvent kind == #gadgetDetonated ifFalse: [ ^ #() ].
	(anEvent source type == hiveType
		and: [ aBuild includesEquippedGadget: anEvent source ]) ifFalse: [ ^ #() ].
	mode := aBuild combatModeForEvent: anEvent.
	effects := (self
			overclockEffectsFor: anEvent target
			in: aBuild
			at: anEvent time
			mode: mode) asOrderedCollection.
	((anEvent factAt: #gadgetTier) = 6
		and: [ mode == #pve or: [ anEvent factAt: #premadeParty ] ])
		ifTrue: [ (anEvent factAt: #allies)
				do: [ :ally | effects add: (CGTGAlliedOverclockEffect offeredTo: ally mode: mode) ] ].
	^ effects
]

{ #category : 'initialization' }
CGTGTransferenceOverclockRule >> gadgetHaste: anAttribute [
	gadgetHaste := anAttribute
]

{ #category : 'initialization' }
CGTGTransferenceOverclockRule >> hiveType: aType [
	hiveType := aType
]

{ #category : 'gameplay' }
CGTGTransferenceOverclockRule >> overclockEffectsFor: aRecipient in: aBuild at: aTime mode: aMode [
	| effects overcharge |
	effects := (aBuild coolingGadgetsAt: aTime)
			collect: [ :gadget | 
				(CGGameplayEffect
					resetGadgetCooldownOf: gadget
					token: (aBuild currentGadgetCooldownFor: gadget) resetToken)
					combatMode: aMode;
					yourself ].
	aMode == #pvp ifTrue: [ ^ effects ].
	overcharge := CGGameplayEffect
			kind: #overchargeGadgets
			target: aRecipient
			value: 15.
	overcharge initializeDurationSeconds: 15.
	overcharge combatMode: aMode.
	^ effects asArray copyWith: overcharge
]

{ #category : 'gameplay' }
CGTGTransferenceOverclockRule >> statContributionsFor: aContext in: aBuild origin: aGlove [
	| tier |
	aContext sourceType == hiveType ifFalse: [ ^ #() ].
	(aBuild includesEquippedGadget: aContext sourceItem) ifFalse: [ ^ #() ].
	tier := aContext gadgetTier ifNil: [ ^ #() ].
	^ {CGStatContribution
			flat: 0.15 * tier
			to: gadgetHaste
			scope: (CGStatScope sourceType: hiveType)}
]
