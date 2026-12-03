Class {
	#name : 'CGTGMosquitoHitEvent',
	#superclass : 'CGWeaponHitEvent',
	#instVars : [
		'agent',
		'pendingStacks'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'instance creation' }
CGTGMosquitoHitEvent class >> confirmedFrom: aWeapon agent: anAgent target: anEnemy at: aTime facts: someFacts pendingStacks: aCount [
	^ (self
		confirmedFrom: aWeapon
		target: anEnemy
		at: aTime
		facts: someFacts) initializeAgent: anAgent pendingStacks: aCount
]

{ #category : 'accessing' }
CGTGMosquitoHitEvent >> factAt: aName [
	aName == #mosquitoAgent ifTrue: [ ^ agent ].
	aName == #mosquitoPendingStacks ifTrue: [ ^ pendingStacks ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGTGMosquitoHitEvent >> initializeAgent: anAgent pendingStacks: aCount [
	(agent isNil
		and: [ anAgent notNil and: [ aCount isInteger and: [ aCount between: 0 and: 4 ] ] ])
		ifFalse: [ self
				error: 'Expected a confirmed player and up to four pending Mosquito stacks' ].
	agent := anAgent.
	pendingStacks := aCount.
	^ self
]
