"
Confirms a game actor’s grenade aim and input state.
"
Class {
	#name : 'CGGrenadeAimEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'armor',
		'aiming',
		'input'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGGrenadeAimEvent class >> confirmedWithArmor: anArmorSnapshot aiming: isAiming input: anInput at: aTime [
	anArmorSnapshot class == CGArmorSnapshot
		ifFalse: [ self error: 'Expected the wearer’s confirmed armor' ].
	^ (self
		confirmed: #grenadeAimChanged
		source: anArmorSnapshot wearer
		target: anArmorSnapshot wearer
		at: aTime)
		initializeArmor: anArmorSnapshot
		aiming: isAiming
		input: anInput
]

{ #category : 'facts' }
CGGrenadeAimEvent >> factAt: aName [
	aName == #wearerArmor ifTrue: [ ^ armor ].
	aName == #aimingGrenade ifTrue: [ ^ aiming ].
	aName == #grenadeInput ifTrue: [ ^ input ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGGrenadeAimEvent >> initializeArmor: anArmorSnapshot aiming: isAiming input: anInput [
	(#(true false) includes: isAiming)
		ifFalse: [ self error: 'Expected a confirmed aim state' ].
	(#(none tapFire holdFire) includes: anInput)
		ifFalse: [ self error: 'Expected the observed game input' ].
	armor := anArmorSnapshot.
	aiming := isAiming.
	input := anInput.
	^ self
]
