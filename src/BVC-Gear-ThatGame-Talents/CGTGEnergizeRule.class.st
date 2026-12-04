"
Temporarily adds Gadget Tier or triggers Overcharge after an eligible armor-kit use.
"
Class {
	#name : 'CGTGEnergizeRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'gadgetTier',
		'cooldown'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'testing' }
CGTGEnergizeRule >> canActivateOn: anEvent state: previous [
	| tier |
	anEvent kind == #armorKitUsed ifFalse: [ ^ false ].
	tier := anEvent factAt: #gadgetTier.
	(tier isNil or: [ tier == #overcharge ]) ifTrue: [ ^ false ].
	^ previous isNil or: [ anEvent time >= previous key ]
]

{ #category : 'publishing' }
CGTGEnergizeRule >> catalogDependencies [
	^ {gadgetTier}
]

{ #category : 'gameplay' }
CGTGEnergizeRule >> effectsFor: anEvent in: aBuild origin: anItem [
	(self canActivateOn: anEvent state: (aBuild ruleStateFor: self origin: anItem))
		ifFalse: [ ^ #() ].
	^ {(anEvent factAt: #gadgetTier) = 6
			ifTrue: [ (CGGameplayEffect
					kind: #overchargeGadgets
					target: anEvent source
					value: 15) initializeDurationSeconds: 15 ]
			ifFalse: [ (CGGameplayEffect
					kind: #gadgetTierBonusActivated
					target: anEvent source
					value: 1) initializeDurationSeconds: 15 ]}
]

{ #category : 'configuring' }
CGTGEnergizeRule >> gadgetTier: anAttribute cooldown: seconds [
	self requireCatalogDraft.
	gadgetTier := anAttribute.
	cooldown := seconds
]

{ #category : 'encounter state' }
CGTGEnergizeRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anItem [
	| period bonus |
	(self canActivateOn: anEvent state: previous) ifFalse: [ ^ previous ].
	period := (aBuild equipmentPeriodFor: anItem) ifNil: [ ^ previous ].
	bonus := (anEvent factAt: #gadgetTier) < 6
			ifTrue: [ period -> (anEvent time + 15) ].
	^ anEvent time + cooldown -> bonus
]

{ #category : 'stat calculation' }
CGTGEnergizeRule >> statContributionsFor: aContext in: aBuild origin: anItem [
	| bonus |
	bonus := (aBuild ruleStateFor: self origin: anItem)
			ifNotNil: [ :presentValue | presentValue value ].
	(bonus notNil
		and: [ bonus key == (aBuild equipmentPeriodFor: anItem)
				and: [ aBuild confirmedServerTime < bonus value ] ]) ifFalse: [ ^ #() ].
	^ {CGStatContribution
			flat: 1
			to: gadgetTier
			scope: CGStatScope unrestricted}
]
