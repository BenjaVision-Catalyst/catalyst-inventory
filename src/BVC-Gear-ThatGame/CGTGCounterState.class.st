"
Records the next Counter group and the current weapon's bonus window.
"
Class {
	#name : 'CGTGCounterState',
	#superclass : 'CFObject',
	#instVars : [
		'period',
		'activeGroup',
		'nextGroup',
		'weapon',
		'combatMode',
		'expiresAt'
	],
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'instance creation' }
CGTGCounterState class >> during: anEquipmentPeriod nextGroup: followingGroup [
	^ self new initializePeriod: anEquipmentPeriod nextGroup: followingGroup
]

{ #category : 'initialization' }
CGTGCounterState >> activate: aGroup for: aWeapon mode: aMode until: aTime [
	activeGroup := aGroup.
	weapon := aWeapon.
	combatMode := aMode.
	expiresAt := aTime.
	^ self
]

{ #category : 'accessing' }
CGTGCounterState >> activeGroup [
	^ activeGroup
]

{ #category : 'testing' }
CGTGCounterState >> appliesTo: aWeapon at: aTime [
	^ weapon notNil and: [ weapon == aWeapon and: [ aTime < expiresAt ] ]
]

{ #category : 'accessing' }
CGTGCounterState >> combatMode [
	^ combatMode
]

{ #category : 'accessing' }
CGTGCounterState >> expiresAt [
	^ expiresAt
]

{ #category : 'initialization' }
CGTGCounterState >> initializePeriod: anEquipmentPeriod nextGroup: followingGroup [
	period := anEquipmentPeriod.
	nextGroup := followingGroup.
	^ self
]

{ #category : 'accessing' }
CGTGCounterState >> nextGroup [
	^ nextGroup
]

{ #category : 'accessing' }
CGTGCounterState >> period [
	^ period
]
