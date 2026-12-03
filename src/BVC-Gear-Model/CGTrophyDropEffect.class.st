Class {
	#name : 'CGTrophyDropEffect',
	#superclass : 'CGGameplayEffect',
	#instVars : [
		'collector',
		'equipmentPeriod'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGTrophyDropEffect class >> fromDefeated: anEnemy for: aCollector equipmentPeriod: aPeriod [
	^ (self
		kind: #dropTrophy
		target: anEnemy
		value: aCollector
		confirms: #trophyCollected)
		initializeCollector: aCollector
		equipmentPeriod: aPeriod
]

{ #category : 'confirmation' }
CGTrophyDropEffect >> collectedBy: aCollector at: time [
	self event
		ifNil: [ self error: 'Expected a trophy issued from a confirmed defeat' ].
	^ CGTrophyCollectedEvent
		confirmedBy: aCollector
		trophy: self
		combatMode: self event combatMode
		at: time
]

{ #category : 'accessing' }
CGTrophyDropEffect >> collector [
	^ collector
]

{ #category : 'confirmation' }
CGTrophyDropEffect >> confirmedAt: time [
	^ self collectedBy: collector at: time
]

{ #category : 'accessing' }
CGTrophyDropEffect >> equipmentPeriod [
	^ equipmentPeriod
]

{ #category : 'initialization' }
CGTrophyDropEffect >> initializeCollector: aCollector equipmentPeriod: aPeriod [
	collector := aCollector.
	equipmentPeriod := aPeriod.
	^ self
]
