"
Confirms the wearer's armor and current ordered distances to eligible enemies.
"
Class {
	#name : 'CGEnemyProximityEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'armor',
		'enemyDistances',
		'combatMode',
		'inCombat'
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

{ #category : 'instance creation' }
CGEnemyProximityEvent class >> confirmedWithArmor: anArmorSnapshot enemies: distances inCombat: fighting combatMode: aMode at: aTime [
	^ (self
		confirmedWithArmor: anArmorSnapshot
		enemies: distances
		combatMode: aMode
		at: aTime) initializeCombatState: fighting
]

{ #category : 'facts' }
CGEnemyProximityEvent >> factAt: aName [
	aName == #wearerArmor ifTrue: [ ^ armor ].
	aName == #enemyDistances
		ifTrue: [ ^ enemyDistances collect: [ :entry | entry key -> entry value ] ].
	aName == #combatMode ifTrue: [ ^ combatMode ].
	aName == #inCombat ifTrue: [ ^ inCombat ].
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

{ #category : 'initialization' }
CGEnemyProximityEvent >> initializeCombatState: fighting [
	(#(true false) includes: fighting)
		ifFalse: [ self error: 'Expected the confirmed combat state' ].
	inCombat := fighting.
	^ self
]
