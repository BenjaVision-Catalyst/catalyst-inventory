"
A confirmed weapon shot with its hit and cover facts.
"
Class {
	#name : 'CGWeaponShotEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'hit',
		'inCover',
		'shotFacts'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGWeaponShotEvent class >> confirmedFrom: aWeapon target: aTarget hit: didHit inCover: wasInCover at: aTime [
	^ (self
		confirmed: #weaponShot
		source: aWeapon
		target: aTarget
		at: aTime) initializeHit: didHit inCover: wasInCover
]

{ #category : 'instance creation' }
CGWeaponShotEvent class >> confirmedFrom: aWeapon target: aTarget hit: didHit inCover: wasInCover at: aTime facts: someFacts [
	^ (self
		confirmed: #weaponShot
		source: aWeapon
		target: aTarget
		at: aTime)
		initializeHit: didHit
		inCover: wasInCover
		facts: someFacts
]

{ #category : 'facts' }
CGWeaponShotEvent >> factAt: aName [
	^ shotFacts ifNotNil: [ :facts | facts at: aName ifAbsent: [ nil ] ]
]

{ #category : 'accessing' }
CGWeaponShotEvent >> hit [
	^ hit
]

{ #category : 'accessing' }
CGWeaponShotEvent >> inCover [
	^ inCover
]

{ #category : 'initialization' }
CGWeaponShotEvent >> initializeHit: didHit inCover: wasInCover [
	^ self
		initializeHit: didHit
		inCover: wasInCover
		facts: #()
]

{ #category : 'initialization' }
CGWeaponShotEvent >> initializeHit: didHit inCover: wasInCover facts: someFacts [
	| validatedFacts |
	hit ifNotNil: [ self error: 'A confirmed shot already has its facts' ].
	((#(true false) includes: didHit) and: [ #(true false) includes: wasInCover ])
		ifFalse: [ self error: 'A confirmed shot needs hit and cover facts' ].
	validatedFacts := Dictionary new.
	someFacts
		do: [ :entry | 
			(validatedFacts includesKey: entry key)
				ifTrue: [ self error: 'Duplicate shot fact' ].
			self validateShotFact: entry key value: entry value.
			validatedFacts at: entry key put: entry value ].
	hit := didHit.
	inCover := wasInCover.
	shotFacts := validatedFacts.
	^ self
]

{ #category : 'weapon events' }
CGWeaponShotEvent >> missedFromCover [
	^ hit == false and: [ inCover == true ]
]

{ #category : 'weapon events' }
CGWeaponShotEvent >> shotHitEnemy [
	^ hit == true
		and: [ self target notNil and: [ (self factAt: #targetIsEnemy) == true ] ]
]

{ #category : 'validation' }
CGWeaponShotEvent >> validateShotFact: aName value: aValue [
	aName == #scopeMagnification
		ifTrue: [ CGAttributeValue validateMagnitude: aValue.
			aValue <= 0
				ifTrue: [ self error: 'A scoped shot needs positive magnification' ].
			^ self ].
	aName == #combatMode
		ifTrue: [ (#(pve pvp) includes: aValue)
				ifFalse: [ self error: 'Expected PvE or PvP for a confirmed shot' ].
			^ self ].
	aName == #pelletsOnTarget
		ifTrue: [ (aValue isInteger and: [ aValue >= 0 ])
				ifFalse: [ self error: 'A pellet count must be a nonnegative integer' ].
			^ self ].
	((#(targetIsEnemy atNight inCombat) includes: aName)
		and: [ #(true false) includes: aValue ])
		ifFalse: [ self error: 'Invalid confirmed shot fact' ]
]
