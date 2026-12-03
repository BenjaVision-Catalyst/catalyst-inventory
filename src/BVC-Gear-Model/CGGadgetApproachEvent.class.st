"
Confirms that a hostile actor has approached an equipped gadget.
"
Class {
	#name : 'CGGadgetApproachEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'distance',
		'combatMode'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGGadgetApproachEvent class >> confirmedAt: aTime gadget: aGadget enemy: anEnemy distanceMetres: aDistance combatMode: aMode [
	(aGadget notNil and: [ aGadget item isGadget and: [ anEnemy notNil ] ])
		ifFalse: [ self error: 'Expected the deployed gadget and approaching enemy' ].
	^ (self
		confirmed: #gadgetApproached
		source: aGadget
		target: anEnemy
		at: aTime) initializeDistance: aDistance combatMode: aMode
]

{ #category : 'facts' }
CGGadgetApproachEvent >> factAt: aName [
	aName == #distanceMetres ifTrue: [ ^ distance ].
	aName == #combatMode ifTrue: [ ^ combatMode ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGGadgetApproachEvent >> initializeDistance: aDistance combatMode: aMode [
	CGAttributeValue validateMagnitude: aDistance.
	aDistance >= 0 ifFalse: [ self error: 'Expected a nonnegative game distance' ].
	(#(pve pvp) includes: aMode)
		ifFalse: [ self error: 'Expected PvE or PvP for the approach' ].
	distance := aDistance.
	combatMode := aMode.
	^ self
]
