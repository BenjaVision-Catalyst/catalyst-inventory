"
Confirms the wearer’s armor depletion and the maximum armor at that moment.
"
Class {
	#name : 'CGArmorDepletedEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'maximumArmor',
		'combatMode',
		'nearbyEnemyDistances'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGArmorDepletedEvent class >> confirmedFor: aWearer maximumArmor: anAmount combatMode: aMode at: aTime [
	aWearer ifNil: [ self error: 'Expected the wearer whose armor was depleted' ].
	CGAttributeValue validateMagnitude: anAmount.
	anAmount > 0
		ifFalse: [ self error: 'Expected a positive maximum armor amount' ].
	(#(pve pvp) includes: aMode)
		ifFalse: [ self error: 'Expected PvE or PvP for armor depletion' ].
	^ (self
		confirmed: #armorDepleted
		source: aWearer
		target: aWearer
		at: aTime) initializeMaximumArmor: anAmount combatMode: aMode
]

{ #category : 'combat facts' }
CGArmorDepletedEvent >> factAt: aName [
	aName == #maximumArmor ifTrue: [ ^ maximumArmor ].
	aName == #combatMode ifTrue: [ ^ combatMode ].
	aName == #nearbyEnemyDistances
		ifTrue: [ ^ (nearbyEnemyDistances ifNil: [ #() ])
				collect: [ :entry | entry key -> entry value ] ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGArmorDepletedEvent >> initializeMaximumArmor: anAmount combatMode: aMode [
	maximumArmor := anAmount.
	combatMode := aMode.
	^ self
]

{ #category : 'configuration' }
CGArmorDepletedEvent >> withNearbyEnemies: someDistances [
	nearbyEnemyDistances
		ifNotNil: [ self error: 'This armor depletion already has nearby enemies' ].
	nearbyEnemyDistances := self snapshotDistances: someDistances.
	^ self
]
