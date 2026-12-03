Class {
	#name : 'CGWeaponTargetSectionsEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'sections',
		'sample'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGWeaponTargetSectionsEvent class >> confirmedFor: aWeapon enemy: anEnemy sections: someSections sample: aSample at: aTime [
	(aWeapon notNil and: [ aWeapon item isWeapon and: [ anEnemy notNil ] ])
		ifFalse: [ self error: 'Expected a carried weapon and observed enemy' ].
	^ (self
		confirmed: #weaponTargetSections
		source: aWeapon
		target: anEnemy
		at: aTime) initializeSections: someSections sample: aSample
]

{ #category : 'accessing' }
CGWeaponTargetSectionsEvent >> factAt: aName [
	aName == #bodySections ifTrue: [ ^ sections copy ].
	aName == #targetSample ifTrue: [ ^ sample ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGWeaponTargetSectionsEvent >> initializeSections: someSections sample: aSample [
	(sections isNil
		and: [ someSections isSequenceable
				and: [ (someSections includes: nil) not
						and: [ (IdentitySet withAll: someSections) size = someSections size ] ] ])
		ifFalse: [ self error: 'Expected ordered, distinct body sections' ].
	CGWeaponTargetScanEvent validateTargetSample: aSample.
	sections := someSections asArray copy.
	sample := aSample.
	^ self
]
