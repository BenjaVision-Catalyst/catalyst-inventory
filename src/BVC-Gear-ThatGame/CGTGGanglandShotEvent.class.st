Class {
	#name : 'CGTGGanglandShotEvent',
	#superclass : 'CGWeaponShotEvent',
	#instVars : [
		'agent',
		'markedBy'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'instance creation' }
CGTGGanglandShotEvent class >> confirmedFrom: aWeapon agent: anAgent target: anEnemy inCover: inCover markedBy: someAgents at: aTime [
	(anAgent isNil or: [ anEnemy isNil ])
		ifTrue: [ self error: 'Expected an agent and a hostile hit target' ].
	^ (self
		confirmedFrom: aWeapon
		target: anEnemy
		hit: true
		inCover: inCover
		at: aTime
		facts: {#targetIsEnemy -> true}) initializeAgent: anAgent markedBy: someAgents
]

{ #category : 'accessing' }
CGTGGanglandShotEvent >> factAt: aName [
	aName == #ganglandAgent ifTrue: [ ^ agent ].
	aName == #ganglandMarkedBy ifTrue: [ ^ markedBy copy ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGTGGanglandShotEvent >> initializeAgent: anAgent markedBy: someAgents [
	(agent isNil
		and: [ (IdentitySet withAll: someAgents) size = someAgents size
				and: [ someAgents size <= 4 ] ])
		ifFalse: [ self error: 'Expected distinct agents for the observed marks' ].
	agent := anAgent.
	markedBy := someAgents asArray copy.
	^ self
]
