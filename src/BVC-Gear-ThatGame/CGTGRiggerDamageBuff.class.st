Class {
	#name : 'CGTGRiggerDamageBuff',
	#superclass : 'CFObject',
	#instVars : [
		'fraction',
		'expiresAt',
		'combatMode'
	],
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'instance creation' }
CGTGRiggerDamageBuff class >> fraction: value expiresAt: aTime combatMode: aMode [
	^ self new
		initializeFraction: value
		expiresAt: aTime
		combatMode: aMode
]

{ #category : 'accessing' }
CGTGRiggerDamageBuff >> fraction [
	^ fraction
]

{ #category : 'initialization' }
CGTGRiggerDamageBuff >> initializeFraction: value expiresAt: aTime combatMode: aMode [
	fraction := value.
	expiresAt := aTime.
	combatMode := aMode.
	^ self
]

{ #category : 'testing' }
CGTGRiggerDamageBuff >> isActiveAt: aTime inMode: aMode [
	^ combatMode == aMode and: [ aTime < expiresAt ]
]
