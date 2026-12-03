"
Confirms a wearer’s armor-kit action and its authoritative chance sample.
"
Class {
	#name : 'CGArmorKitUseEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'chanceSample',
		'combatMode'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGArmorKitUseEvent class >> confirmedFor: aWearer kit: aKit chanceSample: aRoll combatMode: aMode at: aTime [
	(aWearer notNil and: [ aKit notNil ])
		ifFalse: [ self error: 'Expected the wearer and used armor kit' ].
	^ (self
		confirmed: #armorKitUsed
		source: aWearer
		target: aKit
		at: aTime) initializeChanceSample: aRoll combatMode: aMode
]

{ #category : 'facts' }
CGArmorKitUseEvent >> factAt: aName [
	aName == #chanceSample ifTrue: [ ^ chanceSample ].
	aName == #combatMode ifTrue: [ ^ combatMode ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGArmorKitUseEvent >> initializeChanceSample: aRoll combatMode: aMode [
	CGAttributeValue validateMagnitude: aRoll.
	(aRoll >= 0 and: [ aRoll < 1 ])
		ifFalse: [ self error: 'Expected a chance sample in [0, 1)' ].
	(#(pve pvp) includes: aMode)
		ifFalse: [ self error: 'Expected PvE or PvP for the kit use' ].
	chanceSample := aRoll.
	combatMode := aMode.
	^ self
]
