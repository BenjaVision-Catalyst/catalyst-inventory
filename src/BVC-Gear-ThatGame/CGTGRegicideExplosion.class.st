Class {
	#name : 'CGTGRegicideExplosion',
	#superclass : 'CGGameplayEffect',
	#instVars : [
		'eligibleEnemies'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'instance creation' }
CGTGRegicideExplosion class >> centeredOn: aDefeatedEnemy eligibleEnemies: someEnemies [
	^ (self
		kind: #weaponExplosion
		target: aDefeatedEnemy
		value: (CGWeaponExplosion radiusMetres: 5 weaponDamageMultiplier: 4)
		confirms: #weaponExplosionApplied) initializeEligibleEnemies: someEnemies
]

{ #category : 'confirmation' }
CGTGRegicideExplosion >> effectsForConfirmation: anEvent [
	| reached |
	reached := (anEvent factAt: #hitEnemies)
			ifNil: [ self
					error: 'Regicide needs the actual enemies reached by the confirmed explosion' ].
	(reached allSatisfy: [ :enemy | eligibleEnemies identityIncludes: enemy ])
		ifFalse: [ self error: 'The confirmed blast includes an enemy outside the issued effect' ].
	^ reached
		collect: [ :enemy | 
			CGGameplayEffect
				kind: #applyStatus
				target: enemy
				value: #bleed
				confirms: #statusApplied ]
]

{ #category : 'accessing' }
CGTGRegicideExplosion >> eligibleEnemies [
	^ eligibleEnemies copy
]

{ #category : 'initialization' }
CGTGRegicideExplosion >> initializeEligibleEnemies: someEnemies [
	eligibleEnemies
		ifNotNil: [ self error: 'The Regicide recipients are already initialized' ].
	eligibleEnemies := someEnemies asArray copy.
	^ self
]
