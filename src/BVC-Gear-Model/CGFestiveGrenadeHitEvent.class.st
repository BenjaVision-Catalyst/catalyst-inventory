"
Confirms the primary enemy hit, nearby enemies and the host's explosion damage reference.
"
Class {
	#name : 'CGFestiveGrenadeHitEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'combatMode',
		'nearbyEnemies',
		'explosionReferenceDamage'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGFestiveGrenadeHitEvent class >> confirmedFrom: aWearer hit: anEnemy nearby: candidates explosionReferenceDamage: aDamage combatMode: aMode at: aTime [
	(aWearer notNil and: [ anEnemy notNil ])
		ifFalse: [ self error: 'Expected the grenade owner and primary enemy' ].
	^ (self
		confirmed: #festiveGrenadeHit
		source: aWearer
		target: anEnemy
		at: aTime)
		initializeNearby: candidates
		referenceDamage: aDamage
		combatMode: aMode
]

{ #category : 'facts' }
CGFestiveGrenadeHitEvent >> factAt: aName [
	aName == #nearbyEnemies
		ifTrue: [ ^ nearbyEnemies collect: [ :entry | entry key -> entry value ] ].
	aName == #explosionReferenceDamage ifTrue: [ ^ explosionReferenceDamage ].
	aName == #combatMode ifTrue: [ ^ combatMode ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGFestiveGrenadeHitEvent >> initializeNearby: candidates referenceDamage: aDamage combatMode: aMode [
	CGAttributeValue validateMagnitude: aDamage.
	(aDamage > 0 and: [ #(pve pvp) includes: aMode ])
		ifFalse: [ self error: 'Expected positive explosion reference damage and combat mode' ].
	nearbyEnemies := CGNearbyEnemies validatedDistances: candidates.
	explosionReferenceDamage := aDamage.
	combatMode := aMode.
	^ self
]
