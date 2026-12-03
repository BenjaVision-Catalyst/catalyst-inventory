"
Confirms the damage due to the wearer before a Gear rule defers any part of it.
"
Class {
	#name : 'CGIncomingDamageEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'damage'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGIncomingDamageEvent class >> confirmed: aDamage to: wearer from: attacker at: aTime [
	CGAttributeValue validateMagnitude: aDamage.
	(aDamage > 0 and: [ wearer notNil ])
		ifFalse: [ self error: 'Expected positive damage and its recipient' ].
	^ (self
		confirmed: #incomingDamage
		source: attacker
		target: wearer
		at: aTime) initializeDamage: aDamage
]

{ #category : 'facts' }
CGIncomingDamageEvent >> factAt: aName [
	^ aName == #damage ifTrue: [ damage ]
]

{ #category : 'initialization' }
CGIncomingDamageEvent >> initializeDamage: aDamage [
	damage := aDamage.
	^ self
]
