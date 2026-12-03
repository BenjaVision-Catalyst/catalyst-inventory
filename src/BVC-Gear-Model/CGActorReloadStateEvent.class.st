"
Confirms one actor’s reload state and relation to the gear wearer.
"
Class {
	#name : 'CGActorReloadStateEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'reloading',
		'wearerArmor',
		'allied',
		'combatMode'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGActorReloadStateEvent class >> confirmedFor: anActor reloading: isReloading wearerArmor: anArmorSnapshot allied: isAlly combatMode: aMode at: aTime [
	anActor ifNil: [ self error: 'Expected the observed reloading actor' ].
	^ (self
		confirmed: #actorReloadChanged
		source: anActor
		target: anActor
		at: aTime)
		initializeReloading: isReloading
		wearerArmor: anArmorSnapshot
		allied: isAlly
		combatMode: aMode
]

{ #category : 'facts' }
CGActorReloadStateEvent >> factAt: aName [
	aName == #reloading ifTrue: [ ^ reloading ].
	aName == #wearerArmor ifTrue: [ ^ wearerArmor ].
	aName == #allied ifTrue: [ ^ allied ].
	aName == #combatMode ifTrue: [ ^ combatMode ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGActorReloadStateEvent >> initializeReloading: isReloading wearerArmor: anArmorSnapshot allied: isAlly combatMode: aMode [
	((#(true false) includes: isReloading) and: [ #(true false) includes: isAlly ])
		ifFalse: [ self error: 'Expected confirmed reload and alliance facts' ].
	anArmorSnapshot class == CGArmorSnapshot
		ifFalse: [ self error: 'Expected the wearer’s confirmed armor' ].
	(#(pve pvp) includes: aMode)
		ifFalse: [ self error: 'Expected PvE or PvP for the reload' ].
	reloading := isReloading.
	wearerArmor := anArmorSnapshot.
	allied := isAlly.
	combatMode := aMode.
	^ self
]
