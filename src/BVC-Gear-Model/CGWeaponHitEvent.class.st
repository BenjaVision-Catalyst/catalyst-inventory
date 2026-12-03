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
	| value |
	value := hitFacts ifNotNil: [ :facts | facts at: aName ifAbsent: [ nil ] ].
	^ (aName == #allyDistances and: [ value notNil ])
		ifTrue: [ self snapshotAllyDistances: value ]
		ifFalse: [ value ]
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
			hitFacts
				at: name
				put: (name == #allyDistances
						ifTrue: [ self snapshotAllyDistances: value ]
						ifFalse: [ value ]) ].
	^ self
]

{ #category : 'private - facts' }
CGWeaponHitEvent >> snapshotAllyDistances: someDistances [
	^ someDistances asArray collect: [ :entry | entry key -> entry value ]
]

{ #category : 'validation' }
CGWeaponHitEvent >> validateAllyDistances: someDistances [
	| seen |
	someDistances isSequenceable
		ifFalse: [ self error: 'Expected an ordered list of ally distances' ].
	seen := IdentitySet new.
	someDistances
		do: [ :entry | 
			| ally distance |
			ally := entry key.
			distance := entry value.
			(ally isNil or: [ seen includes: ally ])
				ifTrue: [ self error: 'Expected one distance per ally' ].
			CGAttributeValue validateMagnitude: distance.
			distance < 0 ifTrue: [ self error: 'Expected a nonnegative ally distance' ].
			seen add: ally ]
]

{ #category : 'validation' }
CGWeaponHitEvent >> validateFact: aName value: aValue [
	aName == #hitZone
		ifTrue: [ (#(head body leg) includes: aValue)
				ifFalse: [ self error: 'Expected a head, body or leg hit zone' ].
			^ self ].
	aName == #damage
		ifTrue: [ CGAttributeValue validateMagnitude: aValue.
			aValue < 0 ifTrue: [ self error: 'Damage must be nonnegative' ].
			^ self ].
	aName == #distanceMetres
		ifTrue: [ CGAttributeValue validateMagnitude: aValue.
			aValue < 0 ifTrue: [ self error: 'Target distance must be nonnegative' ].
			^ self ].
	aName == #refillSample
		ifTrue: [ CGAttributeValue validateMagnitude: aValue.
			(aValue >= 0 and: [ aValue < 1 ])
				ifFalse: [ self error: 'A refill sample must be at least zero and less than one' ].
			^ self ].
	aName == #gadgetTierBeforeDefeat
		ifTrue: [ (aValue isInteger and: [ aValue between: 0 and: 6 ])
				ifFalse: [ self error: 'Expected a gadget tier from zero through six' ].
			^ self ].
	aName == #attacker
		ifTrue: [ aValue ifNil: [ self error: 'Expected the attacking actor' ].
			^ self ].
	aName == #allyDistances ifTrue: [ ^ self validateAllyDistances: aValue ].
	((#(critical defeatedTarget targetArmored headshot targetStatusAffected)
		includes: aName) and: [ #(true false) includes: aValue ])
		ifFalse: [ self error: 'Invalid confirmed hit fact' ]
]
