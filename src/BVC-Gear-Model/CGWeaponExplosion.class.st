Class {
	#name : 'CGWeaponExplosion',
	#superclass : 'Object',
	#instVars : [
		'radiusMetres',
		'weaponDamageMultiplier'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGWeaponExplosion class >> radiusMetres: aRadius weaponDamageMultiplier: aFactor [
	^ self new initializeRadius: aRadius multiplier: aFactor
]

{ #category : 'accessing' }
CGWeaponExplosion >> damageForWeaponDamage: anAmount [
	CGAttributeValue validateMagnitude: anAmount.
	anAmount < 0 ifTrue: [ self error: 'Expected nonnegative Weapon Damage' ].
	^ anAmount * weaponDamageMultiplier
]

{ #category : 'initialization' }
CGWeaponExplosion >> initializeRadius: aRadius multiplier: aFactor [
	CGAttributeValue validateMagnitude: aRadius.
	CGAttributeValue validateMagnitude: aFactor.
	(radiusMetres isNil and: [ aRadius > 0 and: [ aFactor > 0 ] ])
		ifFalse: [ self error: 'Expected a positive explosion radius and damage factor' ].
	radiusMetres := aRadius.
	weaponDamageMultiplier := aFactor.
	^ self
]

{ #category : 'accessing' }
CGWeaponExplosion >> radiusMetres [
	^ radiusMetres
]

{ #category : 'accessing' }
CGWeaponExplosion >> weaponDamageMultiplier [
	^ weaponDamageMultiplier
]
