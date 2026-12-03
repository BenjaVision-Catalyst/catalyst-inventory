"
Splits one weapon hit across the original and secondary enemy without changing the total.
"
Class {
	#name : 'CGWeaponDamageRedirectEffect',
	#superclass : 'CGGameplayEffect',
	#instVars : [
		'originalTarget',
		'originalDamage'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGWeaponDamageRedirectEffect class >> from: firstTarget to: otherTarget originalDamage: points redirecting: redirected [
	CGAttributeValue validateMagnitude: points.
	CGAttributeValue validateMagnitude: redirected.
	(firstTarget notNil
		and: [ otherTarget notNil
				and: [ firstTarget ~~ otherTarget
						and: [ redirected > 0 and: [ redirected <= points ] ] ] ])
		ifFalse: [ self error: 'Expected distinct targets and a valid redirected damage amount' ].
	^ (self
		kind: #redirectWeaponDamage
		target: otherTarget
		value: redirected
		confirms: #weaponDamageRedirected)
		initializeOriginalTarget: firstTarget
		damage: points
]

{ #category : 'accessing' }
CGWeaponDamageRedirectEffect >> damageToOriginalTarget [
	^ originalDamage - self value
]

{ #category : 'accessing' }
CGWeaponDamageRedirectEffect >> damageToOtherTarget [
	^ self value
]

{ #category : 'initialization' }
CGWeaponDamageRedirectEffect >> initializeOriginalTarget: anEnemy damage: points [
	originalTarget := anEnemy.
	originalDamage := points.
	^ self
]

{ #category : 'accessing' }
CGWeaponDamageRedirectEffect >> originalDamage [
	^ originalDamage
]

{ #category : 'accessing' }
CGWeaponDamageRedirectEffect >> originalTarget [
	^ originalTarget
]
