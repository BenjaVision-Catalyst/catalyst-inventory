Class {
	#name : 'CGWeaponExplosionAppliedEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'hitEnemies'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGWeaponExplosionAppliedEvent class >> confirmedFor: anExplosion hitting: someEnemies at: aTime [
	(anExplosion notNil
		and: [ anExplosion confirmationKind == #weaponExplosionApplied ])
		ifFalse: [ self error: 'Expected an issued weapon explosion' ].
	^ (self
		confirmed: #weaponExplosionApplied
		source: anExplosion target
		target: nil
		at: aTime
		cause: anExplosion) initializeHitEnemies: someEnemies
]

{ #category : 'accessing' }
CGWeaponExplosionAppliedEvent >> factAt: aName [
	aName == #hitEnemies ifTrue: [ ^ hitEnemies copy ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGWeaponExplosionAppliedEvent >> initializeHitEnemies: someEnemies [
	(hitEnemies isNil
		and: [ someEnemies isSequenceable
				and: [ (someEnemies includes: nil) not
						and: [ (IdentitySet withAll: someEnemies) size = someEnemies size ] ] ])
		ifFalse: [ self error: 'Expected distinct enemies hit by the confirmed explosion' ].
	hitEnemies := someEnemies asArray copy.
	^ self
]
