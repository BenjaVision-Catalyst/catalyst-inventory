"
Confirms a gadget landing and the observed inputs for its game effects.
"
Class {
	#name : 'CGGadgetLandedEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'thrown',
		'tier',
		'baseDamage',
		'combatMode'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGGadgetLandedEvent class >> confirmedFor: aGadget thrown: wasThrown tier: aTier referenceDamage: aDamage combatMode: aMode at: aTime [
	(aGadget notNil and: [ aGadget item isGadget ])
		ifFalse: [ self error: 'Expected the landed gadget' ].
	^ (self
		confirmed: #gadgetLanded
		source: aGadget
		target: nil
		at: aTime)
		initializeThrown: wasThrown
		tier: aTier
		referenceDamage: aDamage
		combatMode: aMode
]

{ #category : 'facts' }
CGGadgetLandedEvent >> factAt: aName [
	aName == #thrown ifTrue: [ ^ thrown ].
	aName == #gadgetTier ifTrue: [ ^ tier ].
	aName == #referenceDamage ifTrue: [ ^ baseDamage ].
	aName == #combatMode ifTrue: [ ^ combatMode ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGGadgetLandedEvent >> initializeThrown: wasThrown tier: aTier referenceDamage: aDamage combatMode: aMode [
	(#(true false) includes: wasThrown)
		ifFalse: [ self error: 'Expected a confirmed throw fact' ].
	(aTier isInteger and: [ aTier between: 0 and: 6 ])
		ifFalse: [ self error: 'Expected a confirmed gadget tier from zero to six' ].
	CGAttributeValue validateMagnitude: aDamage.
	aDamage > 0
		ifFalse: [ self error: 'Expected the positive game damage reference' ].
	(#(pve pvp) includes: aMode)
		ifFalse: [ self error: 'Expected PvE or PvP for the landing' ].
	thrown := wasThrown.
	tier := aTier.
	baseDamage := aDamage.
	combatMode := aMode.
	^ self
]
