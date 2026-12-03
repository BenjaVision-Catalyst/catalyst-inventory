Class {
	#name : 'CGTGBusyLittleBeeState',
	#superclass : 'Object',
	#instVars : [
		'pendingTargets',
		'amplifiedWeapon',
		'amplifiedStacks',
		'expiresAt'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'instance creation' }
CGTGBusyLittleBeeState class >> empty [
	^ self new
		initializePending: #()
		weapon: nil
		stacks: 0
		expiresAt: nil
]

{ #category : 'transitions' }
CGTGBusyLittleBeeState >> activatingFor: aWeapon at: aTime [
	^ self class new
		initializePending: #()
		weapon: aWeapon
		stacks: pendingTargets size
		expiresAt: aTime + 10
]

{ #category : 'accessing' }
CGTGBusyLittleBeeState >> amplifiedWeapon [
	^ amplifiedWeapon
]

{ #category : 'accessing' }
CGTGBusyLittleBeeState >> amplifierFor: anItem at: aTime [
	^ (anItem == amplifiedWeapon
		and: [ expiresAt notNil and: [ aTime < expiresAt ] ])
		ifTrue: [ 1 + (amplifiedStacks / 5) ]
		ifFalse: [ 1 ]
]

{ #category : 'accessing' }
CGTGBusyLittleBeeState >> asRuleState [
	^ (pendingTargets isEmpty and: [ amplifiedWeapon isNil ]) ifFalse: [ self ]
]

{ #category : 'transitions' }
CGTGBusyLittleBeeState >> clearingAmplifier [
	^ self class new
		initializePending: pendingTargets
		weapon: nil
		stacks: 0
		expiresAt: nil
]

{ #category : 'accessing' }
CGTGBusyLittleBeeState >> expiresAt [
	^ expiresAt
]

{ #category : 'initialization' }
CGTGBusyLittleBeeState >> initializePending: targets weapon: aWeapon stacks: aCount expiresAt: aTime [
	pendingTargets
		ifNotNil: [ self error: 'Busy Little Bee state already initialized' ].
	pendingTargets := targets.
	amplifiedWeapon := aWeapon.
	amplifiedStacks := aCount.
	expiresAt := aTime.
	^ self
]

{ #category : 'transitions' }
CGTGBusyLittleBeeState >> marking: anEnemy [
	(pendingTargets size = 10 or: [ pendingTargets identityIncludes: anEnemy ])
		ifTrue: [ ^ self ].
	^ self class new
		initializePending: (pendingTargets copyWith: anEnemy)
		weapon: amplifiedWeapon
		stacks: amplifiedStacks
		expiresAt: expiresAt
]

{ #category : 'accessing' }
CGTGBusyLittleBeeState >> pendingCount [
	^ pendingTargets size
]
