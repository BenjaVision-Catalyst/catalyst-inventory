Class {
	#name : 'CGSignatureAmmoPointsEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'points'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGSignatureAmmoPointsEvent class >> confirmed: aCount for: anActor at: aTime cause: anEffect [
	(anEffect notNil
		and: [ anEffect confirmationKind == #signatureAmmoPointsGranted
				and: [ anActor == anEffect target
						and: [ aCount isInteger and: [ aCount between: 0 and: anEffect value ] ] ] ])
		ifFalse: [ self
				error: 'Expected confirmed points for the matching signature ammunition grant' ].
	^ (self
		confirmed: #signatureAmmoPointsGranted
		source: anActor
		target: anActor
		at: aTime
		cause: anEffect) initializePoints: aCount
]

{ #category : 'initialization' }
CGSignatureAmmoPointsEvent >> initializePoints: aCount [
	points := aCount.
	^ self
]

{ #category : 'testing' }
CGSignatureAmmoPointsEvent >> isSignatureAmmoPoints [
	^ true
]

{ #category : 'accessing' }
CGSignatureAmmoPointsEvent >> points [
	^ points
]

{ #category : 'gameplay' }
CGSignatureAmmoPointsEvent >> settleSignatureAmmoIn: aBuild [
	^ aBuild creditConfirmedSignatureAmmoPoints: self
]
