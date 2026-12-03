"
Confirms Shield deployment with the wearer’s armor and the allied recipients present.
"
Class {
	#name : 'CGShieldDeployedEvent',
	#superclass : 'CGGadgetDeployedEvent',
	#instVars : [
		'armor',
		'allies',
		'combatMode'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGShieldDeployedEvent class >> confirmedFor: aShield at: aTime nearby: observations armor: anArmorSnapshot allies: otherPlayers combatMode: aMode [
	(aShield notNil and: [ aShield item isGadget and: [ aShield type isShield ] ])
		ifFalse: [ self error: 'Expected the deployed Shield' ].
	^ (self
		confirmedFor: aShield
		at: aTime
		nearby: observations)
		initializeArmor: anArmorSnapshot
		allies: otherPlayers
		combatMode: aMode
]

{ #category : 'facts' }
CGShieldDeployedEvent >> factAt: aName [
	aName == #wearerArmor ifTrue: [ ^ armor ].
	aName == #alliedRecipients ifTrue: [ ^ allies copy ].
	aName == #combatMode ifTrue: [ ^ combatMode ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGShieldDeployedEvent >> initializeArmor: anArmorSnapshot allies: otherPlayers combatMode: aMode [
	anArmorSnapshot class == CGArmorSnapshot
		ifFalse: [ self error: 'Expected the wearer’s confirmed armor' ].
	(#(pve pvp) includes: aMode)
		ifFalse: [ self error: 'Expected PvE or PvP for the Shield deployment' ].
	(otherPlayers anySatisfy: #isNil)
		ifTrue: [ self error: 'Expected confirmed allied recipients' ].
	armor := anArmorSnapshot.
	allies := (otherPlayers reject: [ :actor | actor == armor wearer ]) asArray.
	(IdentitySet withAll: allies) size = allies size
		ifFalse: [ self error: 'List each ally once' ].
	combatMode := aMode.
	^ self
]
