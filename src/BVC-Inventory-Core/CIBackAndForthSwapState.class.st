Class {
	#name : 'CIBackAndForthSwapState',
	#superclass : 'Object',
	#instVars : [
		'profilesByWeapon',
		'activeBonuses',
		'buffUntil',
		'lastTime'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'private' }
CIBackAndForthSwapState >> advanceTo: seconds [
	(seconds isNumber
		and: [ seconds >= 0 and: [ lastTime isNil or: [ seconds >= lastTime ] ] ])
		ifFalse: [ self error: 'Weapon swap time must advance monotonically' ].
	lastTime := seconds
]

{ #category : 'combat' }
CIBackAndForthSwapState >> damageBonusesAt: seconds [
	self advanceTo: seconds.
	(buffUntil notNil and: [ seconds < buffUntil ])
		ifTrue: [ ^ activeBonuses copy ].
	^ {#weaponDamage -> 0.
		#rateOfFire -> 0.
		#skillDamage -> 0} asDictionary
]

{ #category : 'initialization' }
CIBackAndForthSwapState >> initialize [
	super initialize.
	profilesByWeapon := Dictionary new
]

{ #category : 'combat' }
CIBackAndForthSwapState >> recordWeaponSwapFrom: previous to: next applyingTalentFrom: itemId at: seconds [
	| profile incoming |
	self advanceTo: seconds.
	(previous ~= next and: [ itemId = previous or: [ itemId = next ] ])
		ifFalse: [ self error: 'Talent must belong to a weapon in this swap' ].
	profile := profilesByWeapon
			at: itemId
			ifAbsent: [ self error: 'Weapon has no Back and Forth talent' ].
	incoming := itemId = next.
	activeBonuses := {#weaponDamage
				-> (profile
						at: (incoming ifTrue: [ #swapToWeaponDamage ] ifFalse: [ #swapFromWeaponDamage ])).
			#rateOfFire
				-> (profile
						at: (incoming ifTrue: [ #swapToRateOfFire ] ifFalse: [ #swapFromRateOfFire ])).
			#skillDamage -> 0} asDictionary.
	buffUntil := seconds + (profile at: #durationSeconds).
	^ activeBonuses copy
]

{ #category : 'combat' }
CIBackAndForthSwapState >> recordWeaponSwapFrom: previous to: next at: seconds [
	| outgoing incoming |
	self advanceTo: seconds.
	previous = next ifTrue: [ ^ nil ].
	outgoing := profilesByWeapon includesKey: previous.
	incoming := profilesByWeapon includesKey: next.
	(outgoing and: [ incoming ]) ifTrue: [ ^ #selectionRequired ].
	(outgoing or: [ incoming ]) ifFalse: [ ^ nil ].
	^ self
		recordWeaponSwapFrom: previous
		to: next
		applyingTalentFrom: (incoming ifTrue: [ next ] ifFalse: [ previous ])
		at: seconds
]

{ #category : 'initialization' }
CIBackAndForthSwapState >> registerWeapon: itemId parameters: profile [
	profilesByWeapon at: itemId copy put: profile copy
]
