"
Starts an equipped gear bonus when a gadget belonging to this build defeats a hostile.
"
Class {
	#name : 'CGTGGadgetDefeatGearBonusRule',
	#superclass : 'CGTGTimedGearBonusRule',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'testing' }
CGTGGadgetDefeatGearBonusRule >> activatesOn: anEvent in: aBuild [
	^ anEvent kind == #gadgetDamagedEnemy and: [ anEvent isWearerDefeatIn: aBuild ]
]
