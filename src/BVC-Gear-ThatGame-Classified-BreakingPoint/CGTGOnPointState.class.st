Class {
	#name : 'CGTGOnPointState',
	#superclass : 'CFObject',
	#instVars : [
		'weapon',
		'stacks',
		'activeUntil',
		'combatMode'
	],
	#category : 'BVC-Gear-ThatGame-Classified-BreakingPoint',
	#package : 'BVC-Gear-ThatGame-Classified-BreakingPoint'
}

{ #category : 'instance creation' }
CGTGOnPointState class >> weapon: aWeapon stacks: aCount activeUntil: aDeadline mode: aMode [
	^ self new
		initializeWeapon: aWeapon
		stacks: aCount
		activeUntil: aDeadline
		mode: aMode
]

{ #category : 'accessing' }
CGTGOnPointState >> combatMode [
	^ combatMode
]

{ #category : 'testing' }
CGTGOnPointState >> expiresBy: aTime [
	^ self hasBonus and: [ aTime >= activeUntil ]
]

{ #category : 'testing' }
CGTGOnPointState >> hasBonus [
	^ activeUntil notNil
]

{ #category : 'initialization' }
CGTGOnPointState >> initializeWeapon: aWeapon stacks: aCount activeUntil: aDeadline mode: aMode [
	weapon := aWeapon.
	stacks := aCount.
	activeUntil := aDeadline.
	combatMode := aMode
]

{ #category : 'accessing' }
CGTGOnPointState >> stacks [
	^ stacks
]

{ #category : 'accessing' }
CGTGOnPointState >> weapon [
	^ weapon
]
