Class {
	#name : 'CGDamageOverTimeEffect',
	#superclass : 'CGGameplayEffect',
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGDamageOverTimeEffect class >> on: aTarget totalDamage: damage overSeconds: seconds [
	CGAttributeValue validateMagnitude: damage.
	damage < 0 ifTrue: [ self error: 'Damage must be nonnegative' ].
	^ (self
		kind: #applyDamageOverTime
		target: aTarget
		value: damage
		confirms: #damageOverTimeApplied) initializeDurationSeconds: seconds
]

{ #category : 'accessing' }
CGDamageOverTimeEffect >> totalDamage [
	^ self value
]
