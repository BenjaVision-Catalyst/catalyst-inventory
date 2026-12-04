"
An item's intrinsic armor breakdown at a confirmed Expertise grade.
"
Class {
	#name : 'CGWearableArmor',
	#superclass : 'CFObject',
	#instVars : [
		'baseArmor',
		'expertiseArmor',
		'coreArmor'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGWearableArmor class >> base: aBase expertise: anExpertiseBonus core: aCoreBonus [
	^ self new
		initializeBase: aBase
		expertise: anExpertiseBonus
		core: aCoreBonus
]

{ #category : 'accessing' }
CGWearableArmor >> baseArmor [
	^ baseArmor
]

{ #category : 'accessing' }
CGWearableArmor >> coreArmor [
	^ coreArmor
]

{ #category : 'accessing' }
CGWearableArmor >> expertiseArmor [
	^ expertiseArmor
]

{ #category : 'accessing' }
CGWearableArmor >> identityArmor [
	^ baseArmor + expertiseArmor
]

{ #category : 'initialization' }
CGWearableArmor >> initializeBase: aBase expertise: anExpertiseBonus core: aCoreBonus [
	baseArmor := aBase.
	expertiseArmor := anExpertiseBonus.
	coreArmor := aCoreBonus.
	^ self
]

{ #category : 'accessing' }
CGWearableArmor >> totalArmor [
	^ self identityArmor + coreArmor
]
