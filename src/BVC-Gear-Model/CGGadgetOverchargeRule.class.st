Class {
	#name : 'CGGadgetOverchargeRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'calculating' }
CGGadgetOverchargeRule >> damageMultiplierForPulsedTarget: isPulsed ownerOrAlly: isEligible [
	^ 1
]

{ #category : 'calculating' }
CGGadgetOverchargeRule >> damageTakenMultiplier [
	^ 1
]

{ #category : 'gameplay' }
CGGadgetOverchargeRule >> effectsFor: anEvent in: aBuild origin: anOrigin [
	^ #()
]
