"
Confirms enemy damage or defeat by an equipped gadget and carries any authoritative chance sample.
"
Class {
	#name : 'CGGadgetHitEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'defeatedTarget',
		'combatMode',
		'chanceSample',
		'wearerArmor'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGGadgetHitEvent class >> confirmedDefeatFrom: aGadget target: anEnemy armor: anArmorSnapshot at: aTime combatMode: aMode chanceSample: aSample [
	^ (self
		confirmedDefeatFrom: aGadget
		target: anEnemy
		at: aTime
		combatMode: aMode
		chanceSample: aSample) initializeWearerArmor: anArmorSnapshot
]

{ #category : 'instance creation' }
CGGadgetHitEvent class >> confirmedDefeatFrom: aGadget target: anEnemy at: aTime combatMode: aMode chanceSample: aSample [
	^ self
		confirmedFrom: aGadget
		target: anEnemy
		at: aTime
		combatMode: aMode
		defeated: true
		chanceSample: aSample
]

{ #category : 'instance creation' }
CGGadgetHitEvent class >> confirmedFrom: aGadget target: anEnemy at: aTime combatMode: aMode [
	^ self
		confirmedFrom: aGadget
		target: anEnemy
		at: aTime
		combatMode: aMode
		defeated: false
		chanceSample: nil
]

{ #category : 'instance creation' }
CGGadgetHitEvent class >> confirmedFrom: aGadget target: anEnemy at: aTime combatMode: aMode defeated: didDefeat chanceSample: aSample [
	(aGadget notNil and: [ aGadget item isGadget and: [ anEnemy notNil ] ])
		ifFalse: [ self error: 'Expected a carried gadget and the damaged enemy' ].
	^ (self
		confirmed: #gadgetDamagedEnemy
		source: aGadget
		target: anEnemy
		at: aTime)
		initializeCombatMode: aMode
		defeated: didDefeat
		chanceSample: aSample
]

{ #category : 'combat facts' }
CGGadgetHitEvent >> defeatedEnemy [
	^ defeatedTarget ifTrue: [ self target ]
]

{ #category : 'combat facts' }
CGGadgetHitEvent >> factAt: aName [
	aName == #combatMode ifTrue: [ ^ combatMode ].
	aName == #chanceSample ifTrue: [ ^ chanceSample ].
	aName == #wearerArmor ifTrue: [ ^ wearerArmor ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGGadgetHitEvent >> initializeCombatMode: aMode defeated: didDefeat chanceSample: aSample [
	(#(pve pvp) includes: aMode)
		ifFalse: [ self error: 'Expected PvE or PvP for a confirmed gadget hit' ].
	aSample
		ifNotNil: [ CGAttributeValue validateMagnitude: aSample.
			(aSample >= 0 and: [ aSample < 1 ])
				ifFalse: [ self error: 'Expected a chance sample in [0, 1)' ] ].
	combatMode := aMode.
	defeatedTarget := didDefeat.
	chanceSample := aSample.
	^ self
]

{ #category : 'initialization' }
CGGadgetHitEvent >> initializeWearerArmor: anArmorSnapshot [
	anArmorSnapshot class == CGArmorSnapshot
		ifFalse: [ self error: 'Expected the wearer’s confirmed armor' ].
	wearerArmor := anArmorSnapshot.
	^ self
]

{ #category : 'gameplay observations' }
CGGadgetHitEvent >> isWearerDefeatIn: aBuild [
	^ self defeatedEnemy notNil and: [ aBuild includesEquippedGadget: self source ]
]
