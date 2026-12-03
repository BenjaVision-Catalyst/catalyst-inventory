Class {
	#name : 'CGHealingCloudEffect',
	#superclass : 'CGGameplayEffect',
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGHealingCloudEffect class >> on: aWearer armorFraction: fraction forSeconds: seconds [
	CGAttributeValue validateMagnitude: fraction.
	(fraction between: 0 and: 1)
		ifFalse: [ self error: 'Expected a fraction of maximum armor' ].
	^ (self
		kind: #deployHealingCloud
		target: aWearer
		value: fraction
		confirms: #healingCloudDeployed) initializeDurationSeconds: seconds
]

{ #category : 'accessing' }
CGHealingCloudEffect >> armorFraction [
	^ self value
]
