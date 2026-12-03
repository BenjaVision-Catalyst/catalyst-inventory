"
Confirms an actual repair, its recipient relation and the repairer’s gadget tier.
"
Class {
	#name : 'CGActorRepairedEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'amount',
		'allied',
		'gadgetTier',
		'combatMode'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGActorRepairedEvent class >> confirmedFrom: repairer to: recipient amount: repairedPoints allied: areAllies tier: tier combatMode: aMode at: aTime [
	^ self
		confirmedFrom: repairer
		to: recipient
		amount: repairedPoints
		allied: areAllies
		tier: tier
		combatMode: aMode
		at: aTime
		cause: nil
]

{ #category : 'instance creation' }
CGActorRepairedEvent class >> confirmedFrom: repairer to: recipient amount: repairedPoints allied: areAllies tier: tier combatMode: aMode at: aTime cause: anEffect [
	(repairer notNil and: [ recipient notNil ])
		ifFalse: [ self error: 'Expected the repairer and repaired actor' ].
	^ (self
		confirmed: #armorRepaired
		source: repairer
		target: recipient
		at: aTime
		cause: anEffect)
		initializeAmount: repairedPoints
		allied: areAllies
		tier: tier
		combatMode: aMode
]

{ #category : 'confirmation' }
CGActorRepairedEvent >> confirmationTarget [
	^ self target
]

{ #category : 'facts' }
CGActorRepairedEvent >> factAt: aName [
	aName == #repairAmount ifTrue: [ ^ amount ].
	aName == #allied ifTrue: [ ^ allied ].
	aName == #gadgetTier ifTrue: [ ^ gadgetTier ].
	aName == #combatMode ifTrue: [ ^ combatMode ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGActorRepairedEvent >> initializeAmount: repairedPoints allied: areAllies tier: tier combatMode: aMode [
	CGAttributeValue validateMagnitude: repairedPoints.
	repairedPoints > 0
		ifFalse: [ self error: 'Expected a positive confirmed repair' ].
	(#(true false) includes: areAllies)
		ifFalse: [ self error: 'Expected a confirmed alliance fact' ].
	(tier isInteger and: [ tier between: 0 and: 6 ])
		ifFalse: [ self error: 'Expected a confirmed gadget tier from zero to six' ].
	(#(pve pvp) includes: aMode)
		ifFalse: [ self error: 'Expected PvE or PvP for the repair' ].
	amount := repairedPoints.
	allied := areAllies.
	gadgetTier := tier.
	combatMode := aMode.
	^ self
]
