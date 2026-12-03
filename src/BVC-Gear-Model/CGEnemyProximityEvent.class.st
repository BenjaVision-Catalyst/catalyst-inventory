"
Confirms the wearer's armor and current ordered distances to eligible enemies.
"
Class {
	#name : 'CGEnemyProximityEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'armor',
		'enemyDistances',
		'combatMode'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGEnemyProximityEvent class >> confirmedWithArmor: anArmorSnapshot enemies: someDistances combatMode: aMode at: aTime [
	anArmorSnapshot class == CGArmorSnapshot
		ifFalse: [ self error: 'Expected the wearer’s confirmed armor' ].
	^ (self
		confirmed: #enemyProximityObserved
		source: anArmorSnapshot wearer
		target: nil
		at: aTime)
		initializeArmor: anArmorSnapshot
		enemies: someDistances
		combatMode: aMode
]

{ #category : 'facts' }
CGEnemyProximityEvent >> factAt: aName [
	aName == #wearerArmor ifTrue: [ ^ armor ].
	aName == #enemyDistances
		ifTrue: [ ^ enemyDistances collect: [ :entry | entry key -> entry value ] ].
	aName == #combatMode ifTrue: [ ^ combatMode ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGEnemyProximityEvent >> initializeArmor: anArmorSnapshot enemies: someDistances combatMode: aMode [
	(#(pve pvp) includes: aMode)
		ifFalse: [ self error: 'Expected PvE or PvP for enemy proximity' ].
	armor := anArmorSnapshot.
	enemyDistances := CGNearbyEnemies validatedDistances: someDistances.
	combatMode := aMode.
	^ self
]
