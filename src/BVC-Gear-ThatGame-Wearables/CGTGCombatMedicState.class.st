Class {
	#name : 'CGTGCombatMedicState',
	#superclass : 'CFObject',
	#instVars : [
		'period',
		'attempts',
		'tierUntil'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'instance creation' }
CGTGCombatMedicState class >> forPeriod: anEquipmentPeriod [
	^ self new
		initializePeriod: anEquipmentPeriod
		attempts: IdentitySet new
		tierUntil: nil
]

{ #category : 'updating' }
CGTGCombatMedicState >> ending: anAttempt tierUntil: aTime [
	^ self class new
		initializePeriod: period
		attempts: (attempts copy
				remove: anAttempt ifAbsent: [  ];
				yourself)
		tierUntil: aTime
]

{ #category : 'testing' }
CGTGCombatMedicState >> includes: anAttempt [
	^ attempts includes: anAttempt
]

{ #category : 'initialization' }
CGTGCombatMedicState >> initializePeriod: anEquipmentPeriod attempts: someAttempts tierUntil: aTime [
	period := anEquipmentPeriod.
	attempts := someAttempts.
	tierUntil := aTime.
	^ self
]

{ #category : 'accessing' }
CGTGCombatMedicState >> period [
	^ period
]

{ #category : 'updating' }
CGTGCombatMedicState >> starting: anAttempt [
	^ self class new
		initializePeriod: period
		attempts: (attempts copy
				add: anAttempt;
				yourself)
		tierUntil: tierUntil
]

{ #category : 'accessing' }
CGTGCombatMedicState >> tierUntil [
	^ tierUntil
]
