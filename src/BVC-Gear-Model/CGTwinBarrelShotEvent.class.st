Class {
	#name : 'CGTwinBarrelShotEvent',
	#superclass : 'CGWeaponShotEvent',
	#instVars : [
		'shoulder',
		'barrelTargets',
		'wearer',
		'weaponDamage'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGTwinBarrelShotEvent class >> confirmedFrom: aWeapon barrelTargets: someTargets at: aTime facts: someFacts [
	| facts enemies target |
	(aWeapon notNil
		and: [ aWeapon item isWeapon
				and: [ aWeapon item roundsPerTrigger = 2
						and: [ someTargets isSequenceable and: [ someTargets size = 2 ] ] ] ])
		ifFalse: [ self error: 'Expected a weapon and two observed barrel targets' ].
	facts := Dictionary new.
	someFacts
		do: [ :entry | 
			((#(shoulder wearer weaponDamage inCover) includes: entry key)
				and: [ (facts includesKey: entry key) not ])
				ifFalse: [ self error: 'Invalid or duplicate twin-barrel shot fact' ].
			facts at: entry key put: entry value ].
	enemies := IdentitySet withAll: (someTargets reject: #isNil).
	target := enemies size = 1 ifTrue: [ enemies anyOne ].
	^ (self
		confirmedFrom: aWeapon
		target: target
		hit: enemies notEmpty
		inCover: (facts at: #inCover ifAbsent: [ false ])
		at: aTime
		facts: {#targetIsEnemy -> target notNil})
		initializeBarrelTargets: someTargets
		shoulder: (facts at: #shoulder ifAbsent: [ nil ])
		wearer: (facts at: #wearer ifAbsent: [ nil ])
		weaponDamage: (facts at: #weaponDamage ifAbsent: [ nil ])
]

{ #category : 'accessing' }
CGTwinBarrelShotEvent >> factAt: aName [
	aName == #barrelTargets ifTrue: [ ^ barrelTargets copy ].
	aName == #shoulder ifTrue: [ ^ shoulder ].
	aName == #wearer ifTrue: [ ^ wearer ].
	aName == #weaponDamage ifTrue: [ ^ weaponDamage ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGTwinBarrelShotEvent >> initializeBarrelTargets: someTargets shoulder: aShoulder wearer: aWearer weaponDamage: damage [
	CGAttributeValue validateMagnitude: damage.
	(barrelTargets isNil
		and: [ (#(left right) includes: aShoulder)
				and: [ aWearer notNil and: [ damage >= 0 ] ] ])
		ifFalse: [ self error: 'Expected shoulder, wearer, and nonnegative Weapon Damage' ].
	barrelTargets := someTargets asArray copy.
	shoulder := aShoulder.
	wearer := aWearer.
	weaponDamage := damage.
	^ self
]
