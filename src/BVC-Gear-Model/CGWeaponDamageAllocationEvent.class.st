"
Confirms the calculated weapon damage and candidate targets before settlement.
"
Class {
	#name : 'CGWeaponDamageAllocationEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'damage',
		'damageLayer',
		'nearbyEnemies'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGWeaponDamageAllocationEvent class >> confirmedFrom: aWeapon target: anEnemy damage: points layer: aLayer nearbyEnemies: distances at: aTime [
	(aWeapon notNil and: [ aWeapon item isWeapon and: [ anEnemy notNil ] ])
		ifFalse: [ self error: 'Expected a carried weapon and its enemy target' ].
	^ (self
		confirmed: #weaponDamageAllocation
		source: aWeapon
		target: anEnemy
		at: aTime)
		initializeDamage: points
		layer: aLayer
		nearbyEnemies: distances
]

{ #category : 'facts' }
CGWeaponDamageAllocationEvent >> factAt: aName [
	aName == #damage ifTrue: [ ^ damage ].
	aName == #damageLayer ifTrue: [ ^ damageLayer ].
	aName == #nearbyEnemies
		ifTrue: [ ^ nearbyEnemies collect: [ :entry | entry key -> entry value ] ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGWeaponDamageAllocationEvent >> initializeDamage: points layer: aLayer nearbyEnemies: distances [
	CGAttributeValue validateMagnitude: points.
	points < 0
		ifTrue: [ self error: 'Expected nonnegative calculated weapon damage' ].
	(#(armor armorPlate health) includes: aLayer)
		ifFalse: [ self error: 'Expected the confirmed damage layer' ].
	damage := points.
	damageLayer := aLayer.
	nearbyEnemies := CGNearbyEnemies validatedDistances: distances.
	^ self
]
