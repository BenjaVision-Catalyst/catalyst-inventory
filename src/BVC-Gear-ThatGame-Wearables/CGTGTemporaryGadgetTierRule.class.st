Class {
	#name : 'CGTGTemporaryGadgetTierRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'gadgetTier'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'validation' }
CGTGTemporaryGadgetTierRule >> catalogDependencies [
	^ {gadgetTier}
]

{ #category : 'initialization' }
CGTGTemporaryGadgetTierRule >> gadgetTier: anAttribute [
	gadgetTier := anAttribute
]

{ #category : 'stats' }
CGTGTemporaryGadgetTierRule >> tierBonusIn: aBuild until: expiresAt [
	| time |
	time := aBuild confirmedServerTime.
	(time isNil or: [ expiresAt isNil or: [ time >= expiresAt ] ])
		ifTrue: [ ^ #() ].
	^ {CGStatContribution
			flat: 1
			to: gadgetTier
			scope: CGStatScope unrestricted}
]

{ #category : 'gameplay' }
CGTGTemporaryGadgetTierRule >> tierEffectsFor: anEvent to: aWearer tierSeconds: tierSeconds overchargeSeconds: overchargeSeconds [
	(anEvent factAt: #gadgetTier) < 6
		ifTrue: [ ^ {(CGGameplayEffect
					kind: #gadgetTierBonusActivated
					target: aWearer
					value: 1) initializeDurationSeconds: tierSeconds} ].
	anEvent combatMode == #pvp ifTrue: [ ^ #() ].
	^ {(CGGameplayEffect
			kind: #overchargeGadgets
			target: aWearer
			value: overchargeSeconds) initializeDurationSeconds: overchargeSeconds}
]
