"
Immutable game damage retention curve with absolute or optimal-range-relative distances.
"
Class {
	#name : 'CGDamageFalloffCurve',
	#superclass : 'CFObject',
	#instVars : [
		'distanceScale',
		'knots'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGDamageFalloffCurve class >> fullDamage [
	^ self metres: #(#(0 1) #(100 1))
]

{ #category : 'instance creation' }
CGDamageFalloffCurve class >> metres: someKnots [
	^ self new initializeScale: #metres knots: someKnots
]

{ #category : 'instance creation' }
CGDamageFalloffCurve class >> relative: someKnots [
	^ self new initializeScale: #optimalRange knots: someKnots
]

{ #category : 'initialization' }
CGDamageFalloffCurve >> initializeScale: aScale knots: someKnots [
	| previousDistance previousFraction |
	knots ifNotNil: [ self error: 'A falloff curve is already initialized' ].
	(someKnots size between: 2 and: 16)
		ifFalse: [ self error: 'Expected 2 to 16 falloff points' ].
	previousDistance := -1.
	previousFraction := 1.
	someKnots
		do: [ :point |
			| distance fraction |
			point size = 2
				ifFalse: [ self error: 'A point needs a distance and retained damage fraction' ].
			distance := point first.
			fraction := point second.
			CGAttributeValue validateMagnitude: distance.
			CGAttributeValue validateMagnitude: fraction.
			(distance >= 0
				and: [ distance > previousDistance and: [ fraction between: 0 and: previousFraction ] ])
				ifFalse: [ self
						error: 'Falloff requires increasing distances and nonincreasing fractions between zero and one' ].
			previousDistance := distance.
			previousFraction := fraction ].
	(someKnots first first = 0 and: [ someKnots first second = 1 ])
		ifFalse: [ self error: 'Falloff must start at zero distance and full damage' ].
	distanceScale := aScale.
	knots := someKnots asArray collect: [ :point | point asArray copy ].
	^ self
]

{ #category : 'testing' }
CGDamageFalloffCurve >> isRelative [
	^ distanceScale == #optimalRange
]

{ #category : 'evaluating' }
CGDamageFalloffCurve >> multiplierAtMetres: aDistance [
	| previous |
	self isRelative
		ifTrue: [ self error: 'Resolve the curve against an optimal range first' ].
	CGAttributeValue validateMagnitude: aDistance.
	aDistance < 0 ifTrue: [ self error: 'Expected nonnegative hit distance' ].
	previous := knots first.
	2
		to: knots size
		do: [ :index |
			| next progress |
			next := knots at: index.
			aDistance <= next first
				ifTrue: [ progress := (aDistance - previous first) / (next first - previous first).
					^ previous second + ((next second - previous second) * progress) ].
			previous := next ].
	^ previous second
]

{ #category : 'accessing' }
CGDamageFalloffCurve >> points [
	^ knots collect: #copy
]

{ #category : 'evaluating' }
CGDamageFalloffCurve >> resolvedForOptimalRange: aRange [
	self isRelative ifFalse: [ ^ self ].
	aRange ifNil: [ ^ nil ].
	CGAttributeValue validateMagnitude: aRange.
	aRange <= 0 ifTrue: [ ^ nil ].
	^ self class
		metres: (knots
				collect: [ :point |
					{point first * aRange.
						point second} ])
]
