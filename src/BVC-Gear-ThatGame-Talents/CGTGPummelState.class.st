"
The current defeat streak and damage bonus expiry for one carried weapon.
"
Class {
	#name : 'CGTGPummelState',
	#superclass : 'Object',
	#instVars : [
		'streak',
		'damageBonusUntil'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'instance creation' }
CGTGPummelState class >> streak: aCount damageBonusUntil: aTime [
	^ self new initializeStreak: aCount damageBonusUntil: aTime
]

{ #category : 'accessing' }
CGTGPummelState >> damageBonusUntil [
	^ damageBonusUntil
]

{ #category : 'initialization' }
CGTGPummelState >> initializeStreak: aCount damageBonusUntil: aTime [
	streak := aCount.
	damageBonusUntil := aTime.
	^ self
]

{ #category : 'testing' }
CGTGPummelState >> isDamageBonusActiveAt: aTime [
	^ damageBonusUntil notNil and: [ aTime < damageBonusUntil ]
]

{ #category : 'accessing' }
CGTGPummelState >> streak [
	^ streak
]
