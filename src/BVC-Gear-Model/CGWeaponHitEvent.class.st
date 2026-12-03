"
A confirmed hit on an enemy, with the known hit and defeat facts.
"
Class {
	#name : 'CGWeaponHitEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'hitFacts'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGWeaponHitEvent class >> confirmedFrom: aWeapon target: aTarget at: aTime facts: someFacts [
	^ self
		confirmedFrom: aWeapon
		target: aTarget
		at: aTime
		facts: someFacts
		cause: nil
]

{ #category : 'instance creation' }
CGWeaponHitEvent class >> confirmedFrom: aWeapon target: aTarget at: aTime facts: someFacts cause: anEffect [
	aTarget ifNil: [ self error: 'A confirmed hit needs a target' ].
	anEffect
		ifNotNil: [ anEffect event
				ifNotNil: [ :trigger | 
					(trigger kind == #weaponShot and: [ trigger target ~~ aTarget ])
						ifTrue: [ self error: 'The confirmed hit needs the triggering shot target' ] ] ].
	^ (self
		confirmed: #weaponHit
		source: aWeapon
		target: aTarget
		at: aTime
		cause: anEffect) initializeFacts: someFacts
]

{ #category : 'facts' }
CGWeaponHitEvent >> factAt: aName [
	^ hitFacts ifNotNil: [ :facts | facts at: aName ifAbsent: [ nil ] ]
]

{ #category : 'initialization' }
CGWeaponHitEvent >> initializeFacts: someFacts [
	hitFacts ifNotNil: [ self error: 'A confirmed hit already has its facts' ].
	hitFacts := Dictionary new.
	someFacts
		do: [ :entry | 
			| name value |
			name := entry key.
			value := entry value.
			(hitFacts includesKey: name) ifTrue: [ self error: 'Duplicate hit fact' ].
			self validateFact: name value: value.
			hitFacts at: name put: value ].
	^ self
]

{ #category : 'validation' }
CGWeaponHitEvent >> validateFact: aName value: aValue [
	aName == #distanceMetres
		ifTrue: [ CGAttributeValue validateMagnitude: aValue.
			aValue < 0 ifTrue: [ self error: 'Target distance must be nonnegative' ].
			^ self ].
	aName == #refillSample
		ifTrue: [ CGAttributeValue validateMagnitude: aValue.
			(aValue >= 0 and: [ aValue < 1 ])
				ifFalse: [ self error: 'A refill sample must be at least zero and less than one' ].
			^ self ].
	((#(critical defeatedTarget targetArmored headshot) includes: aName)
		and: [ #(true false) includes: aValue ])
		ifFalse: [ self error: 'Invalid confirmed hit fact' ]
]
