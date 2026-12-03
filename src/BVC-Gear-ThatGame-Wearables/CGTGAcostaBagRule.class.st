Class {
	#name : 'CGTGAcostaBagRule',
	#superclass : 'CGTGTemporaryGadgetTierRule',
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'private' }
CGTGAcostaBagRule >> canActivateOn: anEvent after: previous [
	^ anEvent kind == #grenadeThrown
		and: [ (anEvent factAt: #gadgetTier) notNil
				and: [ previous isNil or: [ anEvent time >= previous key ] ] ]
]

{ #category : 'gameplay' }
CGTGAcostaBagRule >> effectsFor: anEvent in: aBuild origin: aBag [
	(self canActivateOn: anEvent after: (aBuild ruleStateFor: self origin: aBag))
		ifFalse: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #refundGrenade
			target: anEvent source
			value: anEvent target
			confirms: #grenadeRefunded}
		, (self
				tierEffectsFor: anEvent
				to: anEvent source
				tierSeconds: (self tierSecondsFor: anEvent)
				overchargeSeconds: 15)
]

{ #category : 'gameplay' }
CGTGAcostaBagRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aBag [
	| active period |
	(self canActivateOn: anEvent after: previous) ifFalse: [ ^ previous ].
	period := (aBuild equipmentPeriodFor: aBag) ifNil: [ ^ previous ].
	active := (anEvent factAt: #gadgetTier) < 6
			ifTrue: [ period -> (anEvent time + (self tierSecondsFor: anEvent)) ].
	^ anEvent time + 60 -> active
]

{ #category : 'stats' }
CGTGAcostaBagRule >> statContributionsFor: aContext in: aBuild origin: aBag [
	| active |
	active := ((aBuild ruleStateFor: self origin: aBag) ifNil: [ ^ #() ]) value.
	(active notNil and: [ active key == (aBuild equipmentPeriodFor: aBag) ])
		ifFalse: [ ^ #() ].
	^ self tierBonusIn: aBuild until: active value
]

{ #category : 'private' }
CGTGAcostaBagRule >> tierSecondsFor: anEvent [
	^ anEvent combatMode == #pvp ifTrue: [ 10 ] ifFalse: [ 15 ]
]
