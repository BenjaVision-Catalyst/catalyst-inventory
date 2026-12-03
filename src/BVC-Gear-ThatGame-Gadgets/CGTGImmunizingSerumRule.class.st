Class {
	#name : 'CGTGImmunizingSerumRule',
	#superclass : 'CGGadgetOverchargeRule',
	#category : 'BVC-Gear-ThatGame-Gadgets',
	#package : 'BVC-Gear-ThatGame-Gadgets'
}

{ #category : 'gameplay' }
CGTGImmunizingSerumRule >> effectsFor: anEvent in: aBuild origin: aGadget [
	(anEvent kind == #gadgetAllyContact
		and: [ anEvent source == aGadget
				and: [ (anEvent factAt: #gadgetTier) == #overcharge
						and: [ aBuild isGadgetDeployed: aGadget ] ] ]) ifFalse: [ ^ #() ].
	^ {CGGameplayEffect
			applyStatus: #statusEffectImmunity
			to: anEvent target
			forSeconds: 10}
]
