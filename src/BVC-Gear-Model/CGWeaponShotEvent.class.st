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

{ #category : 'gameplay' }
CGWeaponShotEvent >> encounterEffectsIn: aBuild [
	| ammo |
	ammo := self factAt: #hollowPointAmmo.
	(ammo notNil
		and: [ self shotHitEnemy
				and: [ (aBuild includesEquippedWeapon: self source)
						and: [ ammo permitsCombatMode: (aBuild combatModeForEvent: self) ] ] ])
		ifFalse: [ ^ #() ].
	^ ammo damageEffectsFor: self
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
	self validatePelletCounts: validatedFacts.
	hit := didHit.
	inCover := wasInCover.
	shotFacts := validatedFacts.
	^ self
]

{ #category : 'weapon events' }
CGWeaponShotEvent >> missedFromCover [
	^ hit == false and: [ inCover == true ]
]

{ #category : 'testing' }
CGWeaponShotEvent >> missedShot [
	^ hit == false
]

{ #category : 'shot observations' }
CGWeaponShotEvent >> pelletHitFraction [
	| fired hits |
	fired := (self factAt: #pelletsFired) ifNil: [ ^ nil ].
	hits := (self factAt: #pelletsOnTarget) ifNil: [ ^ nil ].
	^ hits / fired
]

{ #category : 'weapon events' }
CGWeaponShotEvent >> shotHitEnemy [
	^ hit == true
		and: [ self target notNil and: [ (self factAt: #targetIsEnemy) == true ] ]
]

{ #category : 'validation' }
CGWeaponShotEvent >> validatePelletCounts: someFacts [
	| fired hits |
	fired := someFacts at: #pelletsFired ifAbsent: [ ^ self ].
	hits := someFacts at: #pelletsOnTarget ifAbsent: [ ^ self ].
	hits > fired
		ifTrue: [ self error: 'More confirmed pellets hit than were fired' ]
]

{ #category : 'validation' }
CGWeaponShotEvent >> validateShotFact: aName value: aValue [
	(aName == #hollowPointAmmo and: [ aValue class == CGHollowPointAmmo ])
		ifTrue: [ ^ self ].
	aName == #scopeMagnification
		ifTrue: [ CGAttributeValue validateMagnitude: aValue.
			aValue <= 0
				ifTrue: [ self error: 'A scoped shot needs positive magnification' ].
			^ self ].
	(#(headhunterBonus weaponDamage headshotDamage) includes: aName)
		ifTrue: [ CGAttributeValue validateMagnitude: aValue.
			aValue < 0 ifTrue: [ self error: 'Expected nonnegative shot damage data' ].
			^ self ].
	aName == #hostilesInCombat
		ifTrue: [ ((aValue respondsTo: #roleOf:) and: [ aValue respondsTo: #roles ])
				ifFalse: [ self error: 'Expected a confirmed hostile roster' ].
			^ self ].
	aName == #chargedDamageFraction
		ifTrue: [ CGAttributeValue validateMagnitude: aValue.
			(aValue between: 0 and: 1)
				ifFalse: [ self error: 'Expected charged damage fraction between zero and one' ].
			^ self ].
	aName == #triggerEdge
		ifTrue: [ (#(pull release) includes: aValue)
				ifFalse: [ self error: 'Expected a confirmed trigger pull or release' ].
			^ self ].
	aName == #bodySection
		ifTrue: [ aValue ifNil: [ self error: 'Expected the observed body section' ].
			^ self ].
	aName == #combatMode
		ifTrue: [ (#(pve pvp) includes: aValue)
				ifFalse: [ self error: 'Expected PvE or PvP for a confirmed shot' ].
			^ self ].
	(#(pelletsFired venomStacks) includes: aName)
		ifTrue: [ (aValue isInteger and: [ aValue > 0 ])
				ifFalse: [ self error: 'Expected a positive whole shot count' ].
			^ self ].
	aName == #pelletsOnTarget
		ifTrue: [ (aValue isInteger and: [ aValue >= 0 ])
				ifFalse: [ self error: 'A pellet count must be a nonnegative integer' ].
			^ self ].
	((#(targetIsEnemy atNight inCombat targetingWearer headshot weakpoint)
		includes: aName) and: [ #(true false) includes: aValue ])
		ifFalse: [ self error: 'Invalid confirmed shot fact' ]
]
