"
Confirmed positive grenade damage, attributed by the host to the equipped weapon.
"
Class {
	#name : 'CGGrenadeDamageEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'damage'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGGrenadeDamageEvent class >> confirmed: aDamage to: anEnemy from: aWeapon at: aTime [
	CGAttributeValue validateMagnitude: aDamage.
	(aDamage > 0 and: [ anEnemy notNil and: [ aWeapon notNil ] ])
		ifFalse: [ self
				error: 'Confirmed grenade damage needs positive damage, an enemy target and an attributed weapon' ].
	^ (self
		confirmed: #grenadeDamage
		source: aWeapon
		target: anEnemy
		at: aTime) initializeDamage: aDamage
]

{ #category : 'facts' }
CGGrenadeDamageEvent >> factAt: aName [
	aName == #damage ifTrue: [ ^ damage ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGGrenadeDamageEvent >> initializeDamage: aDamage [
	damage := aDamage.
	^ self
]
