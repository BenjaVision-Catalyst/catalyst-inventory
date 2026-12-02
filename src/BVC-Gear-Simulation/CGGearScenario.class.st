"
An authored timeline of server inputs. Each run starts from its pinned release with fresh encounter and Inventory state.
"
Class {
	#name : 'CGGearScenario',
	#superclass : 'CFLabelledObject',
	#instVars : [
		'catalogRelease',
		'equipmentSlots',
		'startTime',
		'seed',
		'steps'
	],
	#category : 'BVC-Gear-Simulation',
	#package : 'BVC-Gear-Simulation'
}

{ #category : 'instance creation' }
CGGearScenario class >> release: aRelease slots: someSlots startAt: aTime seed: aSeed [
	^ self new
		initializeRelease: aRelease
		slots: someSlots
		startAt: aTime
		seed: aSeed
]

{ #category : 'scripting' }
CGGearScenario >> at: aTime do: anAction [
	| previous |
	CGGameplayEvent validateTime: aTime.
	previous := steps ifEmpty: [ startTime ] ifNotEmpty: [ steps last key ].
	aTime < previous
		ifTrue: [ self error: 'Add scenario steps in server time order' ].
	steps add: aTime -> anAction
]

{ #category : 'accessing' }
CGGearScenario >> catalogRelease [
	^ catalogRelease
]

{ #category : 'accessing' }
CGGearScenario >> equipmentSlots [
	^ equipmentSlots copy
]

{ #category : 'initialization' }
CGGearScenario >> initializeRelease: aRelease slots: someSlots startAt: aTime seed: aSeed [
	CGGameplayEvent validateTime: aTime.
	aSeed isInteger ifFalse: [ self error: 'A scenario needs an integer seed' ].
	aRelease ifNil: [ self error: 'A scenario needs a published catalog release' ].
	catalogRelease := aRelease.
	equipmentSlots := someSlots asArray copy.
	startTime := aTime.
	seed := aSeed.
	steps := OrderedCollection new.
	^ self
]

{ #category : 'running' }
CGGearScenario >> run [
	^ CGGearSimulation run: self
]

{ #category : 'accessing' }
CGGearScenario >> seed [
	^ seed
]

{ #category : 'accessing' }
CGGearScenario >> startTime [
	^ startTime
]

{ #category : 'accessing' }
CGGearScenario >> steps [
	^ steps collect: #copy
]
