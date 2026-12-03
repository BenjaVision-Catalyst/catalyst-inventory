"
Sets the armor stack limit, adds newly earned armor and refreshes the shared expiry.
"
Class {
	#name : 'CGStackedBonusArmorEffect',
	#superclass : 'CGGameplayEffect',
	#instVars : [
		'addedArmorPoints',
		'stackCount'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGStackedBonusArmorEffect class >> on: anActor capacity: maximumPoints adding: newPoints stacks: count forSeconds: duration [
	^ (self
		kind: #refreshStackedBonusArmor
		target: anActor
		value: maximumPoints
		confirms: #bonusArmorGranted)
		initializeAddedArmor: newPoints
		stacks: count
		duration: duration
]

{ #category : 'instance creation' }
CGStackedBonusArmorEffect class >> removeFrom: anActor [
	^ (self
		kind: #removeStackedBonusArmor
		target: anActor
		value: 0) initializeRemovedArmor
]

{ #category : 'accessing' }
CGStackedBonusArmorEffect >> addedArmorPoints [
	^ addedArmorPoints
]

{ #category : 'accessing' }
CGStackedBonusArmorEffect >> armorCapacity [
	^ self value
]

{ #category : 'initialization' }
CGStackedBonusArmorEffect >> initializeAddedArmor: newPoints stacks: count duration: duration [
	addedArmorPoints := newPoints.
	stackCount := count.
	^ self initializeDurationSeconds: duration
]

{ #category : 'initialization' }
CGStackedBonusArmorEffect >> initializeRemovedArmor [
	addedArmorPoints := 0.
	stackCount := 0.
	^ self
]

{ #category : 'accessing' }
CGStackedBonusArmorEffect >> stackCount [
	^ stackCount
]
