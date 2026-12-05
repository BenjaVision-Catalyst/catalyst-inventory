"
The normalized Accuracy and Stability of a weapon before or after Gear stat resolution.
"
Class {
	#name : 'CGWeaponHandling',
	#superclass : 'CFObject',
	#instVars : [
		'accuracy',
		'stability'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGWeaponHandling class >> accuracy: anAccuracy stability: aStability [
	^ self new initializeAccuracy: anAccuracy stability: aStability
]

{ #category : 'limits' }
CGWeaponHandling class >> maximum [
	^ 1
]

{ #category : 'validation' }
CGWeaponHandling class >> validateRating: aNumber [
	CGAttributeValue validateMagnitude: aNumber.
	(aNumber between: 0 and: self maximum)
		ifFalse: [ self error: 'Expected a normalized handling rating from zero to one' ]
]

{ #category : 'accessing' }
CGWeaponHandling >> accuracy [
	^ accuracy
]

{ #category : 'initialization' }
CGWeaponHandling >> initializeAccuracy: anAccuracy stability: aStability [
	self class validateRating: anAccuracy.
	self class validateRating: aStability.
	accuracy := anAccuracy.
	stability := aStability.
	^ self
]

{ #category : 'accessing' }
CGWeaponHandling >> stability [
	^ stability
]
