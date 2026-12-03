"
The wearer and confirmed current and maximum armor at one action.
"
Class {
	#name : 'CGArmorSnapshot',
	#superclass : 'CFObject',
	#instVars : [
		'wearer',
		'current',
		'maximum'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGArmorSnapshot class >> of: aWearer current: currentPoints maximum: maximumPoints [
	^ self new
		initializeWearer: aWearer
		current: currentPoints
		maximum: maximumPoints
]

{ #category : 'accessing' }
CGArmorSnapshot >> current [
	^ current
]

{ #category : 'accessing' }
CGArmorSnapshot >> fractionRemaining [
	^ current / maximum
]

{ #category : 'initialization' }
CGArmorSnapshot >> initializeWearer: aWearer current: currentPoints maximum: maximumPoints [
	aWearer ifNil: [ self error: 'Expected the wearer' ].
	CGAttributeValue validateMagnitude: currentPoints.
	CGAttributeValue validateMagnitude: maximumPoints.
	(maximumPoints > 0 and: [ currentPoints between: 0 and: maximumPoints ])
		ifFalse: [ self error: 'Expected current armor within a positive maximum' ].
	wearer := aWearer.
	current := currentPoints.
	maximum := maximumPoints.
	^ self
]

{ #category : 'accessing' }
CGArmorSnapshot >> maximum [
	^ maximum
]

{ #category : 'accessing' }
CGArmorSnapshot >> wearer [
	^ wearer
]
